<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

class CheckoutController extends Controller
{
    /**
     * Tạo đơn hàng từ giỏ hàng
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'shipping_name' => 'required|string|max:255',
            'shipping_phone' => 'required|string|max:20',
            'shipping_address' => 'required|string|max:500',
            'shipping_province_id' => 'required|integer',
            'shipping_province_name' => 'required|string',
            'shipping_district_id' => 'required|integer',
            'shipping_district_name' => 'required|string',
            'shipping_ward_id' => 'required|integer',
            'shipping_ward_name' => 'required|string',
            'payment_method' => 'required|in:cod,bank_transfer,momo',
            'notes' => 'nullable|string|max:1000',
            'selected_items' => 'nullable|array',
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

            if (!$cart || $cart->items->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Giỏ hàng trống'
                ], 400);
            }

            // Lọc sản phẩm được chọn
            $cartItems = $cart->items;
            if ($request->has('selected_items') && !empty($request->selected_items)) {
                $cartItems = $cartItems->whereIn('id', $request->selected_items);
            }

            if ($cartItems->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Không có sản phẩm nào được chọn'
                ], 400);
            }

            // Kiểm tra tồn kho
            foreach ($cartItems as $item) {
                if ($item->product->quantity < $item->quantity) {
                    return response()->json([
                        'success' => false,
                        'message' => "Sản phẩm {$item->product->name} không đủ tồn kho"
                    ], 400);
                }
            }

            DB::beginTransaction();

            try {
                // Tạo mã đơn hàng
                $orderNumber = 'ORD-' . date('Ymd') . '-' . strtoupper(Str::random(8));

                // Tính tổng tiền
                $subtotal = 0;
                foreach ($cartItems as $item) {
                    $subtotal += $item->quantity * $item->product->price;
                }

                $shippingFee = 30000; // Phí ship cố định
                $totalAmount = $subtotal + $shippingFee;

                // Tạo đơn hàng
                $order = Order::create([
                    'user_id' => $user->id,
                    'order_number' => $orderNumber,
                    'order_code' => '', // Sẽ được cập nhật sau khi gọi GHN API
                    'subtotal' => $subtotal,
                    'shipping_fee' => $shippingFee,
                    'total_amount' => $totalAmount,
                    'payment_method' => $request->payment_method,
                    // Cột payment_status không có giá trị 'waiting_payment' -> dùng 'pending' cho cả COD và MoMo
                    'payment_status' => 'pending',
                    'shipping_name' => $request->shipping_name,
                    'shipping_phone' => $request->shipping_phone,
                    'shipping_address' => $request->shipping_address,
                    'shipping_province_id' => $request->shipping_province_id,
                    'shipping_province_name' => $request->shipping_province_name,
                    'shipping_district_id' => $request->shipping_district_id,
                    'shipping_district_name' => $request->shipping_district_name,
                    'shipping_ward_id' => $request->shipping_ward_id,
                    'shipping_ward_name' => $request->shipping_ward_name,
                    'notes' => $request->notes,
                    // Trạng thái đơn: để 'pending' ban đầu, sẽ chuyển sau khi thanh toán thành công/được xử lý
                    'status' => 'pending'
                ]);

                // Tạo chi tiết đơn hàng và trừ tồn kho
                foreach ($cartItems as $item) {
                    OrderItem::create([
                        'order_id' => $order->id,
                        'product_id' => $item->product->id,
                        'product_name' => $item->product->name,
                        'product_price' => $item->product->price,
                        'quantity' => $item->quantity,
                        'subtotal' => $item->quantity * $item->product->price,
                    ]);

                    // Trừ tồn kho
                    $item->product->reduceStock(
                        $item->quantity,
                        "Xuất hàng cho đơn hàng #{$order->order_number}",
                        $order->id,
                        $user->id
                    );
                }

                // Xóa các sản phẩm đã đặt hàng khỏi giỏ hàng
                $orderProductIds = $cartItems->pluck('product_id')->toArray();
                CartItem::where('cart_id', $cart->id)
                    ->whereIn('product_id', $orderProductIds)
                    ->delete();

                DB::commit();

                return response()->json([
                    'success' => true,
                    'data' => [
                        'order' => $order->load(['items.product']),
                        'payment_url' => $request->payment_method === 'momo' ? 
                            route('payment.momo', $order->id) : null
                    ],
                    'message' => 'Tạo đơn hàng thành công'
                ], 201);

            } catch (\Exception $e) {
                DB::rollback();
                throw $e;
            }

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi tạo đơn hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy thông tin đơn hàng thành công
     */
    public function success(Request $request, $orderId)
    {
        try {
            $user = $request->user();
            $order = Order::with(['items.product'])
                ->where('user_id', $user->id)
                ->findOrFail($orderId);

            return response()->json([
                'success' => true,
                'data' => $order,
                'message' => 'Lấy thông tin đơn hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đơn hàng',
                'error' => $e->getMessage()
            ], 404);
        }
    }
}
