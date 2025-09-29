<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class CartController extends Controller
{
    /**
     * Lấy giỏ hàng của user
     */
    public function index(Request $request)
    {
        try {
            $user = $request->user();
            $cart = Cart::with(['items.product.category'])
                ->where('user_id', $user->id)
                ->first();

            if (!$cart) {
                $cart = Cart::create(['user_id' => $user->id]);
                $cart->load(['items.product.category']);
            }

            // Tính tổng tiền
            $total = 0;
            foreach ($cart->items as $item) {
                $total += $item->quantity * $item->product->price;
            }

            return response()->json([
                'success' => true,
                'data' => [
                    'cart' => $cart,
                    'total_amount' => $total,
                    'items_count' => $cart->items->count()
                ],
                'message' => 'Lấy giỏ hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy giỏ hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Thêm sản phẩm vào giỏ hàng
     */
    public function add(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer|min:1|max:10',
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
            $product = Product::findOrFail($request->product_id);

            // Kiểm tra tồn kho
            if ($product->quantity < $request->quantity) {
                return response()->json([
                    'success' => false,
                    'message' => 'Số lượng sản phẩm không đủ trong kho'
                ], 400);
            }

            // Lấy hoặc tạo giỏ hàng
            $cart = Cart::firstOrCreate(['user_id' => $user->id]);

            // Kiểm tra sản phẩm đã có trong giỏ hàng chưa
            $cartItem = CartItem::where('cart_id', $cart->id)
                ->where('product_id', $product->id)
                ->first();

            if ($cartItem) {
                // Cập nhật số lượng
                $newQuantity = $cartItem->quantity + $request->quantity;
                if ($newQuantity > $product->quantity) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Số lượng sản phẩm vượt quá tồn kho'
                    ], 400);
                }
                $cartItem->update(['quantity' => $newQuantity]);
            } else {
                // Thêm mới
                CartItem::create([
                    'cart_id' => $cart->id,
                    'product_id' => $product->id,
                    'quantity' => $request->quantity,
                ]);
            }

            $cart->load(['items.product.category']);

            return response()->json([
                'success' => true,
                'data' => $cart,
                'message' => 'Thêm sản phẩm vào giỏ hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Cập nhật số lượng sản phẩm trong giỏ hàng
     */
    public function update(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer|min:0|max:10',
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
            $cart = Cart::where('user_id', $user->id)->first();

            if (!$cart) {
                return response()->json([
                    'success' => false,
                    'message' => 'Giỏ hàng không tồn tại'
                ], 404);
            }

            $cartItem = CartItem::where('cart_id', $cart->id)
                ->where('product_id', $request->product_id)
                ->first();

            if (!$cartItem) {
                return response()->json([
                    'success' => false,
                    'message' => 'Sản phẩm không có trong giỏ hàng'
                ], 404);
            }

            if ($request->quantity == 0) {
                // Xóa sản phẩm khỏi giỏ hàng
                $cartItem->delete();
            } else {
                // Kiểm tra tồn kho
                $product = Product::findOrFail($request->product_id);
                if ($product->quantity < $request->quantity) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Số lượng sản phẩm không đủ trong kho'
                    ], 400);
                }
                $cartItem->update(['quantity' => $request->quantity]);
            }

            $cart->load(['items.product.category']);

            return response()->json([
                'success' => true,
                'data' => $cart,
                'message' => 'Cập nhật giỏ hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi cập nhật giỏ hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Xóa sản phẩm khỏi giỏ hàng
     */
    public function remove(Request $request, $productId)
    {
        try {
            $user = $request->user();
            $cart = Cart::where('user_id', $user->id)->first();

            if (!$cart) {
                return response()->json([
                    'success' => false,
                    'message' => 'Giỏ hàng không tồn tại'
                ], 404);
            }

            $cartItem = CartItem::where('cart_id', $cart->id)
                ->where('product_id', $productId)
                ->first();

            if (!$cartItem) {
                return response()->json([
                    'success' => false,
                    'message' => 'Sản phẩm không có trong giỏ hàng'
                ], 404);
            }

            $cartItem->delete();
            $cart->load(['items.product.category']);

            return response()->json([
                'success' => true,
                'data' => $cart,
                'message' => 'Xóa sản phẩm khỏi giỏ hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi xóa sản phẩm khỏi giỏ hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Xóa toàn bộ giỏ hàng
     */
    public function clear(Request $request)
    {
        try {
            $user = $request->user();
            $cart = Cart::where('user_id', $user->id)->first();

            if (!$cart) {
                return response()->json([
                    'success' => false,
                    'message' => 'Giỏ hàng không tồn tại'
                ], 404);
            }

            $cart->items()->delete();

            return response()->json([
                'success' => true,
                'message' => 'Xóa toàn bộ giỏ hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi xóa giỏ hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Chọn sản phẩm để checkout
     */
    public function selectItems(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'selected_items' => 'required|array',
            'selected_items.*' => 'integer|exists:cart_items,id'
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
            $cart = Cart::with(['items.product'])
                ->where('user_id', $user->id)
                ->first();

            if (!$cart) {
                return response()->json([
                    'success' => false,
                    'message' => 'Giỏ hàng không tồn tại'
                ], 404);
            }

            // Lấy các sản phẩm được chọn
            $selectedItems = $cart->items->whereIn('id', $request->selected_items);

            if ($selectedItems->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Không có sản phẩm nào được chọn'
                ], 400);
            }

            // Tính tổng tiền cho các sản phẩm được chọn
            $totalAmount = 0;
            foreach ($selectedItems as $item) {
                $totalAmount += $item->quantity * $item->product->price;
            }

            return response()->json([
                'success' => true,
                'data' => [
                    'selected_items' => $selectedItems,
                    'total_amount' => $totalAmount,
                    'items_count' => $selectedItems->count()
                ],
                'message' => 'Chọn sản phẩm thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi chọn sản phẩm',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
