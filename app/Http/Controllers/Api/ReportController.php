<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Http\Request;

class ReportController extends Controller
{
    // Tổng hợp báo cáo theo khoảng thời gian (Admin)
    public function summary(Request $request)
    {
        // Chỉ admin mới được quyền xem báo cáo
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        // Đầu vào: date_from, date_to (dd/mm/yyyy), group_by: day|month
        $request->validate([
            'date_from' => 'nullable|string',
            'date_to' => 'nullable|string',
            'group_by' => 'nullable|in:day,month'
        ]);

        // Chuyển định dạng dd/mm/yyyy -> Carbon
        $dateFrom = $request->filled('date_from')
            ? Carbon::createFromFormat('d/m/Y', $request->date_from)->startOfDay()
            : Carbon::now()->subDays(29)->startOfDay();
        $dateTo = $request->filled('date_to')
            ? Carbon::createFromFormat('d/m/Y', $request->date_to)->endOfDay()
            : Carbon::now()->endOfDay();
        $groupBy = $request->get('group_by', 'day');

        // Bộ lọc thời gian
        $ordersQuery = Order::whereBetween('created_at', [$dateFrom, $dateTo]);

        // Doanh thu chỉ tính đơn "completed" hoặc "delivered"
        $revenue = (clone $ordersQuery)
            ->whereIn('status', ['completed', 'delivered'])
            ->sum('total_amount');

        // Tổng đơn theo trạng thái
        $statusCounts = [
            'pending' => (clone $ordersQuery)->where('status', 'pending')->count(),
            'processing' => (clone $ordersQuery)->where('status', 'processing')->count(),
            'shipped' => (clone $ordersQuery)->where('status', 'shipped')->count(),
            'delivered' => (clone $ordersQuery)->where('status', 'delivered')->count(),
            'cancelled' => (clone $ordersQuery)->where('status', 'cancelled')->count(),
        ];

        // Doanh thu theo ngày/tháng
        $format = $groupBy === 'month' ? '%Y-%m' : '%Y-%m-%d';
        $revenueByPeriod = Order::selectRaw("DATE_FORMAT(created_at, '{$format}') as period, SUM(total_amount) as revenue")
            ->whereBetween('created_at', [$dateFrom, $dateTo])
            ->whereIn('status', ['completed', 'delivered'])
            ->groupBy('period')
            ->orderBy('period')
            ->get();

        // Top sản phẩm bán chạy (theo số lượng)
        $topProducts = OrderItem::selectRaw('product_id, SUM(quantity) as total_qty')
            ->whereHas('order', function ($q) use ($dateFrom, $dateTo) {
                $q->whereBetween('created_at', [$dateFrom, $dateTo])
                  ->whereIn('status', ['completed', 'delivered']);
            })
            ->groupBy('product_id')
            ->orderByDesc('total_qty')
            ->limit(5)
            ->with('product:id,name,price')
            ->get();

        // Top khách hàng theo chi tiêu
        $topCustomers = Order::selectRaw('user_id, SUM(total_amount) as spent')
            ->whereBetween('created_at', [$dateFrom, $dateTo])
            ->whereIn('status', ['completed', 'delivered'])
            ->groupBy('user_id')
            ->orderByDesc('spent')
            ->limit(5)
            ->with(['user:id,name,email'])
            ->get();

        return response()->json([
            'success' => true,
            'data' => [
                'range' => [
                    'from' => $dateFrom->toDateString(),
                    'to' => $dateTo->toDateString(),
                ],
                'summary' => [
                    'revenue' => (float) $revenue,
                    'orders_total' => (clone $ordersQuery)->count(),
                    'status_counts' => $statusCounts,
                ],
                'revenue_by_period' => $revenueByPeriod,
                'top_products' => $topProducts,
                'top_customers' => $topCustomers,
            ],
            'message' => 'Lấy báo cáo tổng hợp thành công'
        ]);
    }
}


