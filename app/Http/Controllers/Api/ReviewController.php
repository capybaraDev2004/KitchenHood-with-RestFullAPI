<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Review;
use App\Models\Product;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class ReviewController extends Controller
{
    /**
     * Lấy danh sách đánh giá của sản phẩm
     */
    public function index(Request $request, $productId)
    {
        try {
            $product = Product::where('is_active', true)->findOrFail($productId);

            $query = Review::with(['user'])
                ->where('product_id', $productId);

            // Filter theo rating
            if ($request->has('rating')) {
                $query->where('rating', $request->rating);
            }

            // Sort
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->get('per_page', 10);
            $reviews = $query->paginate($perPage);

            // Thống kê rating
            $ratingStats = Review::where('product_id', $productId)
                ->selectRaw('rating, COUNT(*) as count')
                ->groupBy('rating')
                ->orderBy('rating', 'desc')
                ->get();

            $averageRating = Review::where('product_id', $productId)->avg('rating');

            return response()->json([
                'success' => true,
                'data' => [
                    'reviews' => $reviews,
                    'rating_stats' => $ratingStats,
                    'average_rating' => round($averageRating, 1),
                    'total_reviews' => Review::where('product_id', $productId)->count()
                ],
                'message' => 'Lấy danh sách đánh giá thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách đánh giá',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Tạo đánh giá mới
     */
    public function store(Request $request, $productId)
    {
        $validator = Validator::make($request->all(), [
            'rating' => 'required|integer|min:1|max:5',
            'comment' => 'nullable|string|max:1000',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $user = $request->user();
            $product = Product::where('is_active', true)->findOrFail($productId);

            // Kiểm tra user đã mua sản phẩm này chưa
            // Chấp nhận cả đơn đã giao thành công trên web (delivered) và hoàn tất (completed)
            $hasPurchased = Order::where('user_id', $user->id)
                ->whereIn('status', ['delivered', 'completed'])
                ->whereHas('items', function ($query) use ($productId) {
                    $query->where('product_id', $productId);
                })
                ->exists();

            if (!$hasPurchased) {
                return response()->json([
                    'success' => false,
                    'message' => 'Bạn cần mua sản phẩm này trước khi đánh giá'
                ], 400);
            }

            // Kiểm tra đã đánh giá chưa
            $existingReview = Review::where('user_id', $user->id)
                ->where('product_id', $productId)
                ->first();

            if ($existingReview) {
                return response()->json([
                    'success' => false,
                    'message' => 'Bạn đã đánh giá sản phẩm này rồi'
                ], 400);
            }

            $review = Review::create([
                'user_id' => $user->id,
                'product_id' => $productId,
                'rating' => $request->rating,
                'comment' => $request->comment,
                'is_approved' => true
            ]);

            $review->load(['user']);

            return response()->json([
                'success' => true,
                'data' => $review,
                'message' => 'Tạo đánh giá thành công'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi tạo đánh giá',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Cập nhật đánh giá
     */
    public function update(Request $request, $reviewId)
    {
        $validator = Validator::make($request->all(), [
            'rating' => 'sometimes|required|integer|min:1|max:5',
            'comment' => 'nullable|string|max:1000',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $user = $request->user();
            // Nếu là admin thì được quyền xóa mọi đánh giá
            if (method_exists($user, 'isAdmin') && $user->isAdmin()) {
                $review = Review::findOrFail($reviewId);
            } else {
                // Người dùng thường chỉ xóa được đánh giá của chính họ
                $review = Review::where('user_id', $user->id)
                    ->findOrFail($reviewId);
            }

            $review->update($request->only(['rating', 'comment']));
            $review->load(['user']);

            return response()->json([
                'success' => true,
                'data' => $review,
                'message' => 'Cập nhật đánh giá thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi cập nhật đánh giá',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Xóa đánh giá
     */
    public function destroy(Request $request, $reviewId)
    {
        try {
            $user = $request->user();
            $review = Review::where('user_id', $user->id)
                ->findOrFail($reviewId);

            $review->delete();

            return response()->json([
                'success' => true,
                'message' => 'Xóa đánh giá thành công'
            ]);

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            // Không tìm thấy đánh giá hoặc không thuộc quyền sở hữu của user hiện tại
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đánh giá hoặc bạn không có quyền xóa'
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi xóa đánh giá',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
