<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ProductController extends Controller
{
    /**
     * Lấy danh sách sản phẩm với phân trang và filter
     */
    public function index(Request $request)
    {
        try {
            $query = Product::with(['category', 'reviews'])
                ->where('is_active', true);

            // Filter theo category
            if ($request->has('category_id')) {
                $query->where('category_id', $request->category_id);
            }

            // Filter theo giá
            if ($request->has('min_price')) {
                $query->where('price', '>=', $request->min_price);
            }
            if ($request->has('max_price')) {
                $query->where('price', '<=', $request->max_price);
            }

            // Search theo tên
            if ($request->has('search')) {
                $query->where('name', 'like', '%' . $request->search . '%');
            }

            // Sort
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->get('per_page', 12);
            $products = $query->paginate($perPage);

            // Thêm thông tin rating trung bình
            $products->getCollection()->transform(function ($product) {
                $product->average_rating = $product->reviews->avg('rating') ?? 0;
                $product->reviews_count = $product->reviews->count();
                return $product;
            });

            return response()->json([
                'success' => true,
                'data' => $products,
                'message' => 'Lấy danh sách sản phẩm thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách sản phẩm',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy chi tiết sản phẩm
     */
    public function show($id)
    {
        try {
            $product = Product::with(['category', 'reviews.user'])
                ->where('is_active', true)
                ->findOrFail($id);

            // Thêm thông tin rating
            $product->average_rating = $product->reviews->avg('rating') ?? 0;
            $product->reviews_count = $product->reviews->count();

            // Sản phẩm liên quan
            $relatedProducts = Product::with(['category'])
                ->where('category_id', $product->category_id)
                ->where('id', '!=', $product->id)
                ->where('is_active', true)
                ->limit(4)
                ->get();

            return response()->json([
                'success' => true,
                'data' => [
                    'product' => $product,
                    'related_products' => $relatedProducts
                ],
                'message' => 'Lấy chi tiết sản phẩm thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy sản phẩm',
                'error' => $e->getMessage()
            ], 404);
        }
    }

    /**
     * Tìm kiếm sản phẩm
     */
    public function search($keyword)
    {
        try {
            $products = Product::with(['category'])
                ->where('is_active', true)
                ->where(function ($query) use ($keyword) {
                    $query->where('name', 'like', '%' . $keyword . '%')
                          ->orWhere('description', 'like', '%' . $keyword . '%');
                })
                ->paginate(12);

            return response()->json([
                'success' => true,
                'data' => $products,
                'message' => 'Tìm kiếm sản phẩm thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi tìm kiếm',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy sản phẩm bán chạy
     */
    public function bestSellers()
    {
        try {
            $products = Product::with(['category'])
                ->where('is_active', true)
                ->whereHas('orderItems')
                ->withCount('orderItems')
                ->orderBy('order_items_count', 'desc')
                ->limit(8)
                ->get();

            return response()->json([
                'success' => true,
                'data' => $products,
                'message' => 'Lấy sản phẩm bán chạy thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy sản phẩm bán chạy',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy sản phẩm theo danh mục
     */
    public function category(Request $request, $id)
    {
        try {
            $category = Category::findOrFail($id);

            $query = Product::with(['category', 'reviews'])
                ->where('category_id', $id)
                ->where('is_active', true);

            // Filter theo giá
            if ($request->has('min_price')) {
                $query->where('price', '>=', $request->min_price);
            }
            if ($request->has('max_price')) {
                $query->where('price', '<=', $request->max_price);
            }

            // Search theo tên
            if ($request->has('search')) {
                $query->where('name', 'like', '%' . $request->search . '%');
            }

            // Sort
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->get('per_page', 12);
            $products = $query->paginate($perPage);

            // Thêm thông tin rating trung bình
            $products->getCollection()->transform(function ($product) {
                $product->average_rating = $product->reviews->avg('rating') ?? 0;
                $product->reviews_count = $product->reviews->count();
                return $product;
            });

            return response()->json([
                'success' => true,
                'data' => [
                    'category' => $category,
                    'products' => $products
                ],
                'message' => 'Lấy sản phẩm theo danh mục thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy sản phẩm theo danh mục',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy sản phẩm mới nhất
     */
    public function latest()
    {
        try {
            $products = Product::with(['category'])
                ->where('is_active', true)
                ->orderBy('created_at', 'desc')
                ->limit(8)
                ->get();

            return response()->json([
                'success' => true,
                'data' => $products,
                'message' => 'Lấy sản phẩm mới nhất thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy sản phẩm mới nhất',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
