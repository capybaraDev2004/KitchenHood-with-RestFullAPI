<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Favorite;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class FavoriteController extends Controller
{
    /**
     * Lấy danh sách sản phẩm yêu thích
     */
    public function index(Request $request)
    {
        try {
            $user = $request->user();
            
            $query = Favorite::with(['product.category'])
                ->where('user_id', $user->id);

            // Pagination
            $perPage = $request->get('per_page', 12);
            $favorites = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'data' => $favorites,
                'message' => 'Lấy danh sách sản phẩm yêu thích thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách sản phẩm yêu thích',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Thêm sản phẩm vào danh sách yêu thích
     */
    public function store(Request $request, $productId)
    {
        try {
            $user = $request->user();
            $product = Product::where('is_active', true)->findOrFail($productId);

            // Kiểm tra đã có trong danh sách yêu thích chưa
            $existingFavorite = Favorite::where('user_id', $user->id)
                ->where('product_id', $productId)
                ->first();

            if ($existingFavorite) {
                return response()->json([
                    'success' => false,
                    'message' => 'Sản phẩm đã có trong danh sách yêu thích'
                ], 400);
            }

            $favorite = Favorite::create([
                'user_id' => $user->id,
                'product_id' => $productId
            ]);

            $favorite->load(['product.category']);

            return response()->json([
                'success' => true,
                'data' => $favorite,
                'message' => 'Thêm sản phẩm vào danh sách yêu thích thành công'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi thêm sản phẩm vào danh sách yêu thích',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Xóa sản phẩm khỏi danh sách yêu thích
     */
    public function destroy(Request $request, $productId)
    {
        try {
            $user = $request->user();
            $favorite = Favorite::where('user_id', $user->id)
                ->where('product_id', $productId)
                ->first();

            if (!$favorite) {
                return response()->json([
                    'success' => false,
                    'message' => 'Sản phẩm không có trong danh sách yêu thích'
                ], 404);
            }

            $favorite->delete();

            return response()->json([
                'success' => true,
                'message' => 'Xóa sản phẩm khỏi danh sách yêu thích thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi xóa sản phẩm khỏi danh sách yêu thích',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Kiểm tra sản phẩm có trong danh sách yêu thích không
     */
    public function check(Request $request, $productId)
    {
        try {
            $user = $request->user();
            $isFavorite = Favorite::where('user_id', $user->id)
                ->where('product_id', $productId)
                ->exists();

            return response()->json([
                'success' => true,
                'data' => [
                    'is_favorite' => $isFavorite
                ],
                'message' => 'Kiểm tra trạng thái yêu thích thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi kiểm tra trạng thái yêu thích',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
