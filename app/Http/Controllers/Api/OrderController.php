<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Database\Eloquent\ModelNotFoundException;

class OrderController extends Controller
{
    /**
     * Lấy danh sách đơn hàng của user
     */
    public function index(Request $request)
    {
        try {
            $user = $request->user();
            
            $query = Order::with(['items.product'])
                ->where('user_id', $user->id);

            // Filter theo trạng thái
            if ($request->has('status')) {
                $query->where('status', $request->status);
            }

            // Filter theo phương thức thanh toán
            if ($request->has('payment_method')) {
                $query->where('payment_method', $request->payment_method);
            }

            // Sort
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->get('per_page', 10);
            $orders = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'data' => $orders,
                'message' => 'Lấy danh sách đơn hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách đơn hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy chi tiết đơn hàng
     */
    public function show(Request $request, $id)
    {
        try {
            $user = $request->user();
            $order = Order::with(['items.product', 'orderHistories'])
                ->where('user_id', $user->id)
                ->findOrFail($id);

            return response()->json([
                'success' => true,
                'data' => $order,
                'message' => 'Lấy chi tiết đơn hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đơn hàng',
                'error' => $e->getMessage()
            ], 404);
        }
    }

    /**
     * Lấy trạng thái đơn hàng
     */
    public function status(Request $request, $id)
    {
        try {
            $user = $request->user();
            $order = Order::select(['id', 'status', 'payment_status', 'updated_at'])
                ->where('user_id', $user->id)
                ->findOrFail($id);

            return response()->json([
                'success' => true,
                'data' => [
                    'order_id' => $order->id,
                    'status' => $order->status,
                    'payment_status' => $order->payment_status,
                    'updated_at' => $order->updated_at,
                ],
                'message' => 'Lấy trạng thái đơn hàng thành công'
            ]);
        } catch (ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đơn hàng',
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy trạng thái đơn hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Hủy đơn hàng
     */
    public function cancel(Request $request, $id)
    {
        try {
            $user = $request->user();
            $order = Order::where('user_id', $user->id)
                ->findOrFail($id);

            // Kiểm tra trạng thái đơn hàng
            // Cho phép hủy khi đơn hàng còn ở các trạng thái chưa xử lý xong
            // pending: đơn mới đặt; waiting_payment: chờ thanh toán; processing: đang xử lý
            if (!in_array($order->status, ['pending', 'processing', 'waiting_payment'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'Không thể hủy đơn hàng ở trạng thái này'
                ], 400);
            }

            // Cập nhật trạng thái
            $order->update([
                'status' => 'cancelled'
            ]);

            // Ghi lịch sử đơn hàng
            $order->orderHistories()->create([
                'status' => 'cancelled',
                'note' => 'Khách hàng hủy đơn hàng',
                'created_by' => $user->name
            ]);

            return response()->json([
                'success' => true,
                'data' => $order->fresh(['items.product']),
                'message' => 'Hủy đơn hàng thành công'
            ]);

        } catch (ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy đơn hàng hoặc bạn không có quyền hủy đơn hàng này'
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi hủy đơn hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy thống kê đơn hàng của user
     */
    public function statistics(Request $request)
    {
        try {
            $user = $request->user();
            
            $stats = [
                'total_orders' => Order::where('user_id', $user->id)->count(),
                'pending_orders' => Order::where('user_id', $user->id)
                    ->whereIn('status', ['processing', 'waiting_payment'])->count(),
                'completed_orders' => Order::where('user_id', $user->id)
                    ->where('status', 'completed')->count(),
                'cancelled_orders' => Order::where('user_id', $user->id)
                    ->where('status', 'cancelled')->count(),
                'total_spent' => Order::where('user_id', $user->id)
                    ->where('status', 'completed')
                    ->sum('total_amount')
            ];

            return response()->json([
                'success' => true,
                'data' => $stats,
                'message' => 'Lấy thống kê đơn hàng thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy thống kê đơn hàng',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
