<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Log;
use GuzzleHttp\Client;
use Exception;
use Laravel\Socialite\Two\AbstractProvider;
use Throwable;

class SocialAuthController extends Controller
{
    // GOOGLE
    public function redirectToGoogle()
    {
        return app(\Laravel\Socialite\Contracts\Factory::class)
            ->driver('google')
            ->redirect();
    }

    public function handleGoogleCallback()
    {
        try {
            $googleUser = app(\Laravel\Socialite\Contracts\Factory::class)
                ->driver('google')
                ->user();
        } catch (Throwable $e) {
            return redirect()->route('login')->with('warning', 'Đăng nhập Google thất bại. Vui lòng thử lại.');
        }

        $user = User::where('email', $googleUser->getEmail())->first();

        if (!$user) {
            $user = User::create([
                'name' => $googleUser->getName() ?: ($googleUser->user['given_name'] ?? 'Người dùng'),
                'email' => $googleUser->getEmail(),
                // Băm mật khẩu ngẫu nhiên để an toàn hơn dù không dùng tới
                'password' => bcrypt(Str::random(32)),
                'role' => 'customer',
            ]);
        } else {
            if ($googleUser->getName()) {
                $user->name = $googleUser->getName();
            }
        }

        // Google: mặc định xác minh luôn
        $user->email_verified_at = now();
        $user->save();

        Auth::login($user, true);

        return $user->isAdmin()
            ? redirect()->route('admin.dashboard')
            : redirect()->intended(route('home'));
    }

    // FACEBOOK
    public function redirectToFacebook()
    {
        /** @var AbstractProvider $provider */
        $provider = app(\Laravel\Socialite\Contracts\Factory::class)->driver('facebook');
        if ($provider instanceof AbstractProvider) {
            // Xác định redirect URL ưu tiên từ .env (PUBLIC_URL/FACEBOOK_REDIRECT_URI); fallback theo request host
            $envPublicUrl = env('PUBLIC_URL');
            $redirectFromConfig = config('services.facebook.redirect');
            $base = $envPublicUrl ?: ($redirectFromConfig ? null : request()->getSchemeAndHttpHost());
            $resolvedRedirect = $redirectFromConfig ?: (rtrim($base, '/') . '/auth/facebook/callback');

            $provider = $provider
                ->redirectUrl($resolvedRedirect)
                ->scopes(['public_profile']); // chỉ xin public_profile
        }
        return $provider->redirect();
    }

    public function handleFacebookCallback()
    {
        // Chuẩn bị HTTP client cho Socialite, fix lỗi SSL cURL 60 ở môi trường local
        $httpOptions = [];
        if (app()->environment('local')) {
            $httpOptions['verify'] = false;
        }

        /** @var AbstractProvider $provider */
        $provider = app(\Laravel\Socialite\Contracts\Factory::class)->driver('facebook');
        if ($provider instanceof AbstractProvider) {
            $envPublicUrl = env('PUBLIC_URL');
            $redirectFromConfig = config('services.facebook.redirect');
            $base = $envPublicUrl ?: ($redirectFromConfig ? null : request()->getSchemeAndHttpHost());
            $resolvedRedirect = $redirectFromConfig ?: (rtrim($base, '/') . '/auth/facebook/callback');
            // đảm bảo dùng đúng redirect URL như đã whitelisted
            $provider = $provider->redirectUrl($resolvedRedirect);
        }
        if (!empty($httpOptions)) {
            $provider->setHttpClient(new Client($httpOptions));
        }

        try {
            $fbUser = $provider->user();
        } catch (Throwable $e) {
            // Log lỗi để debug
            Log::error('Facebook OAuth error: ' . $e->getMessage(), [
                'error' => $e->getMessage(),
            ]);

            try {
                // Thử với stateless mode
                /** @var AbstractProvider $providerStateless */
                $providerStateless = app(\Laravel\Socialite\Contracts\Factory::class)->driver('facebook');
                if ($providerStateless instanceof AbstractProvider) {
                    $envPublicUrl = env('PUBLIC_URL');
                    $redirectFromConfig = config('services.facebook.redirect');
                    $base = $envPublicUrl ?: ($redirectFromConfig ? null : request()->getSchemeAndHttpHost());
                    $resolvedRedirect = $redirectFromConfig ?: (rtrim($base, '/') . '/auth/facebook/callback');
                    $providerStateless = $providerStateless
                        ->redirectUrl($resolvedRedirect)
                        ->stateless();
                }
                if (!empty($httpOptions)) {
                    $providerStateless->setHttpClient(new Client($httpOptions));
                }
                $fbUser = $providerStateless->user();
            } catch (Throwable $e2) {
                Log::error('Facebook OAuth stateless error: ' . $e2->getMessage());
                return redirect()->route('login')->with('warning', 'Đăng nhập Facebook thất bại. Vui lòng thử lại.');
            }
        }

        $facebookId = $fbUser->getId();

        // Facebook có thể không trả về email nếu scope không được cấu hình đúng
        $email = null;
        try {
            $email = $fbUser->getEmail();
        } catch (Exception $e) {
            Log::info('Facebook email not available', ['error' => $e->getMessage()]);
        }

        // Log thông tin Facebook user để debug (ẩn bớt thông tin nhạy cảm)
        Log::info('Facebook login attempt', [
            'has_email' => (bool) $email,
            'name' => $fbUser->getName(),
        ]);

        // Tìm user theo Facebook ID trước, sau đó mới tìm theo email
        $user = User::where('facebook_id', $facebookId)->first();
        if (!$user && $email) {
            $user = User::where('email', $email)->first();
        }

        if (!$user) {
            // Tạo user mới với email giả định duy nhất nếu không có email thật
            $generatedEmail = $email ?: sprintf('%s@facebook.local', $facebookId ?: Str::uuid());
            $user = User::create([
                'name' => $fbUser->getName() ?: 'Người dùng Facebook',
                'email' => $generatedEmail,
                'password' => bcrypt(Str::random(32)), // Băm password để an toàn
                'role' => 'customer',
                'facebook_id' => $facebookId,
                'email_verified_at' => $email ? now() : null,
            ]);

            Log::info('Created new Facebook user', [
                'user_id' => $user->id,
                'facebook_id' => $facebookId,
                'has_real_email' => $email ? true : false,
            ]);
        } else {
            // Cập nhật thông tin user hiện có
            if ($fbUser->getName()) {
                $user->name = $fbUser->getName();
            }

            // Nếu user chưa có Facebook ID, cập nhật nó
            if (!$user->facebook_id) {
                $user->facebook_id = $facebookId;
            }

            // Nếu có email thật từ Facebook và user đang dùng email giả định -> cập nhật và verify
            if ($email && str_ends_with($user->email, '@facebook.local')) {
                $user->email = $email;
                $user->email_verified_at = now();
            }

            $user->save();

            Log::info('Updated existing user with Facebook login', [
                'user_id' => $user->id,
                'facebook_id' => $facebookId,
                'email_updated' => $email ? true : false,
            ]);
        }

        Auth::login($user, true);

        return $user->isAdmin()
            ? redirect()->route('admin.dashboard')
            : redirect()->intended(route('home'));
    }
}