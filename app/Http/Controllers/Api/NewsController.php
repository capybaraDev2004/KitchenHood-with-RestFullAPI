<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\News;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Auth;

class NewsController extends Controller
{
    /**
     * Lấy danh sách tin tức
     */
    public function index(Request $request)
    {
        try {
            // Bảng news không có cột is_active, dùng is_published để lọc tin đã xuất bản
            $query = News::where('is_published', true);

            // Filter theo category
            if ($request->has('category')) {
                $query->where('category', $request->category);
            }

            // Search theo tiêu đề
            if ($request->has('search')) {
                $query->where('title', 'like', '%' . $request->search . '%');
            }

            // Sort
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // Pagination
            $perPage = $request->get('per_page', 10);
            $news = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'data' => $news,
                'message' => 'Lấy danh sách tin tức thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách tin tức',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Lấy chi tiết tin tức
     */
    public function show($id)
    {
        try {
            // Lấy chi tiết tin đã xuất bản
            $news = News::where('is_published', true)
                ->findOrFail($id);

            // Tin tức liên quan
            $relatedNews = News::where('is_published', true)
                ->where('id', '!=', $news->id)
                ->where('category', $news->category)
                ->limit(4)
                ->get();

            return response()->json([
                'success' => true,
                'data' => [
                    'news' => $news,
                    'related_news' => $relatedNews
                ],
                'message' => 'Lấy chi tiết tin tức thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy tin tức',
                'error' => $e->getMessage()
            ], 404);
        }
    }

    /**
     * Lấy tin tức mới nhất
     */
    public function latest()
    {
        try {
            $news = News::where('is_published', true)
                ->orderBy('created_at', 'desc')
                ->limit(5)
                ->get();

            return response()->json([
                'success' => true,
                'data' => $news,
                'message' => 'Lấy tin tức mới nhất thành công'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy tin tức mới nhất',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Tạo tin tức (Admin)
     */
    public function store(Request $request)
    {
        // Chỉ admin mới được phép tạo tin
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        $validator = \Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'excerpt' => 'required|string',
            'content' => 'required|string',
            'image' => 'nullable|string',
            'category' => 'required|string|max:100',
            'author' => 'nullable|string|max:100',
            'is_featured' => 'sometimes|boolean',
            'is_published' => 'sometimes|boolean',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            // Tạo tin tức
            // Đơn giản hóa: nếu không truyền author thì gán mặc định "Admin"
            $authorName = $request->input('author', 'Admin');
            $news = News::create([
                'title' => $request->input('title'),
                'excerpt' => $request->input('excerpt'),
                'content' => $request->input('content'),
                'image' => $request->input('image'),
                'category' => $request->input('category'),
                // Nếu không truyền author thì lấy tên user hiện tại, fallback "Admin"
                'author' => $authorName,
                'is_featured' => (bool) $request->input('is_featured', false),
                'is_published' => (bool) $request->input('is_published', true),
            ]);

            return response()->json([
                'success' => true,
                'data' => $news,
                'message' => 'Tạo tin tức thành công'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi tạo tin tức',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Cập nhật tin tức (Admin)
     */
    public function update(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        $validator = \Validator::make($request->all(), [
            'title' => 'sometimes|required|string|max:255',
            'excerpt' => 'sometimes|required|string',
            'content' => 'sometimes|required|string',
            'image' => 'nullable|string',
            'category' => 'sometimes|required|string|max:100',
            'author' => 'nullable|string|max:100',
            'is_featured' => 'sometimes|boolean',
            'is_published' => 'sometimes|boolean',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $news = News::findOrFail($id);
            $news->update($request->only([
                'title', 'excerpt', 'content', 'image', 'category', 'author', 'is_featured', 'is_published'
            ]));

            return response()->json([
                'success' => true,
                'data' => $news,
                'message' => 'Cập nhật tin tức thành công'
            ]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy tin tức'
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi cập nhật tin tức',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Xóa tin tức (Admin)
     */
    public function destroy(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        try {
            $news = News::findOrFail($id);
            $news->delete();

            return response()->json([
                'success' => true,
                'message' => 'Xóa tin tức thành công'
            ]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Không tìm thấy tin tức'
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi xóa tin tức',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
