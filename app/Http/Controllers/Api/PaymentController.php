<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class PaymentController extends Controller
{
    /**
     * Tạo thanh toán MoMo cho đơn hàng
     */
    public function momo(Request $request, $orderId)
    {
        try {
            $user = $request->user();
            // Cho phép admin thanh toán cho bất kỳ đơn hàng nào; khách chỉ thanh toán đơn của mình
            if (method_exists($user, 'isAdmin') && $user->isAdmin()) {
                $order = Order::findOrFail($orderId);
            } else {
                $order = Order::where('user_id', $user->id)->findOrFail($orderId);
            }

            // Kiểm tra trạng thái đơn hàng: cho phép khi chưa thanh toán
            if (!in_array($order->payment_status, ['pending', 'waiting_payment'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'Đơn hàng không ở trạng thái chờ thanh toán'
                ], 400);
            }

            // Tạo request MoMo
            $requestId = time() . rand(1000, 9999);
            $orderId = $requestId . '_' . $order->id;
            $amount = $order->total_amount;
            $orderInfo = $order->order_number;
            $redirectUrl = route('payment.momo.callback');
            $ipnUrl = route('payment.momo.ipn');

            // Lấy cấu hình MoMo, fallback về sandbox nếu thiếu
            $partnerCode = config('services.momo.partner_code', 'MOMOBKUN20180529');
            $accessKey = config('services.momo.access_key', 'klm05TvNBzhg7h7j');
            $secretKey = config('services.momo.secret_key', 'at67qH6mk8w5Y1nAyMoYKMWACiEi2bsa');
            $endpointBase = config('services.momo.endpoint', 'https://test-payment.momo.vn');
            $endpoint = rtrim($endpointBase, '/') . '/v2/gateway/api/create';

            $data = [
                'partnerCode' => $partnerCode,
                'partnerName' => 'Test',
                'storeId' => 'MomoTestStore',
                'requestId' => $requestId,
                'amount' => $amount,
                'orderId' => $orderId,
                'orderInfo' => $orderInfo,
                'redirectUrl' => $redirectUrl,
                'ipnUrl' => $ipnUrl,
                'lang' => 'vi',
                'extraData' => '',
                'requestType' => 'payWithATM',
                'signature' => $this->momoSign($requestId, $amount, $orderId, $orderInfo, $redirectUrl, $ipnUrl, $accessKey, $partnerCode, $secretKey)
            ];

            $response = $this->momoPostJsonWithGuzzle($endpoint, $data);

            if ($response['resultCode'] == 0) {
                return response()->json([
                    'success' => true,
                    'data' => [
                        'pay_url' => $response['payUrl'],
                        'order_id' => $orderId,
                        'amount' => $amount
                    ],
                    'message' => 'Tạo thanh toán MoMo thành công'
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => 'Tạo thanh toán MoMo thất bại: ' . $response['message']
                ], 400);
            }

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đơn hàng hoặc bạn không có quyền truy cập đơn này'
            ], 404);
        } catch (\Exception $e) {
            Log::error('API PaymentController::momo - Error', [
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi tạo thanh toán MoMo',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Callback từ MoMo
     */
    public function callback(Request $request)
    {
        Log::info('API PaymentController::callback - MoMo callback received', [
            'request_data' => $request->all()
        ]);

        $resultCode = $request->input('resultCode');
        $message = $request->input('message', '');
        $orderId = $request->input('orderId', '');
        $amount = $request->input('amount', 0);

        // Decode message từ URL encoding
        $message = urldecode($message);

        if ($resultCode === '0' || $resultCode === 0) {
            // Thanh toán thành công
            if ($orderId) {
                $parts = explode('_', $orderId);
                $realOrderId = end($parts);
                $order = Order::find($realOrderId);

                if ($order) {
                    $order->update([
                        'status' => 'processing',
                        'payment_status' => 'paid'
                    ]);
                }
            }

            return response()->json([
                'success' => true,
                'message' => 'Thanh toán thành công',
                'data' => [
                    'result_code' => $resultCode,
                    'message' => $message,
                    'order_id' => $orderId,
                    'amount' => $amount
                ]
            ]);
        } else {
            // Thanh toán thất bại
            return response()->json([
                'success' => false,
                'message' => 'Thanh toán thất bại',
                'data' => [
                    'result_code' => $resultCode,
                    'message' => $message,
                    'order_id' => $orderId,
                    'amount' => $amount
                ]
            ], 400);
        }
    }

    /**
     * IPN từ MoMo
     */
    public function ipn(Request $request)
    {
        Log::info('API PaymentController::ipn - MoMo IPN received', [
            'request_data' => $request->all()
        ]);

        // Xử lý IPN logic tương tự như web controller
        return response()->json(['success' => true]);
    }

    /**
     * Tạo chữ ký MoMo
     */
    private function momoSign($requestId, $amount, $orderId, $orderInfo, $redirectUrl, $ipnUrl, $accessKey, $partnerCode, $secretKey)
    {
        $rawHash = "accessKey=" . $accessKey .
            "&amount=" . $amount .
            "&extraData=" .
            "&ipnUrl=" . $ipnUrl .
            "&orderId=" . $orderId .
            "&orderInfo=" . $orderInfo .
            "&partnerCode=" . $partnerCode .
            "&redirectUrl=" . $redirectUrl .
            "&requestId=" . $requestId .
            "&requestType=payWithATM";

        return hash_hmac('sha256', $rawHash, $secretKey);
    }

    /**
     * Gửi request đến MoMo API
     */
    private function momoPostJsonWithGuzzle($endpoint, $data)
    {
        $client = new \GuzzleHttp\Client();
        $response = $client->post($endpoint, [
            'json' => $data,
            'headers' => [
                'Content-Type' => 'application/json',
            ],
        ]);

        return json_decode($response->getBody(), true);
    }
}
