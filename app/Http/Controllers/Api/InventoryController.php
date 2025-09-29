<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\InventoryTransaction;
use Illuminate\Http\Request;

class InventoryController extends Controller
{
    // Xem tồn kho (Admin)
    public function index(Request $request)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $products = Product::select('id','name','quantity')->orderBy('quantity','asc')->get();
        return response()->json(['success' => true, 'data' => $products]);
    }

    // Nhập thêm sản phẩm (Admin)
    public function addStock(Request $request, $productId)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $request->validate(['quantity' => 'required|integer|min:1', 'notes' => 'nullable|string|max:500']);
        $product = Product::findOrFail($productId);
        $product->addStock($request->input('quantity'), $request->input('notes'), $request->user()->id);
        return response()->json(['success' => true, 'data' => $product->only(['id','name','quantity']), 'message' => 'Nhập hàng thành công']);
    }

    // Lịch sử giao dịch tồn kho (Admin)
    public function history(Request $request)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $query = InventoryTransaction::with(['product','user','order'])->latest();
        if ($request->filled('product_id')) { $query->where('product_id', $request->product_id); }
        if ($request->filled('type')) { $query->where('type', $request->type); }
        $transactions = $query->paginate($request->get('per_page', 20));
        return response()->json(['success' => true, 'data' => $transactions]);
    }
}
