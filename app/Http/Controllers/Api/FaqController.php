<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Faq;
use Illuminate\Http\Request;

class FaqController extends Controller
{
    /**
     * Danh sách FAQ công khai
     */
    public function index()
    {
        try {
            $faqs = Faq::where('is_visible', true)
                ->orderBy('sort_order')
                ->get();

            return response()->json([
                'success' => true,
                'data' => $faqs,
                'message' => 'Lấy danh sách FAQ thành công'
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Có lỗi xảy ra khi lấy danh sách FAQ',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Tạo FAQ (Admin)
     */
    public function store(Request $request)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        $validated = \Validator::make($request->all(), [
            'question' => 'required|string|max:255',
            'answer' => 'required|string',
            'sort_order' => 'required|integer',
            'is_visible' => 'sometimes|boolean',
        ]);

        if ($validated->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validated->errors()
            ], 422);
        }

        $faq = Faq::create([
            'question' => $request->input('question'),
            'answer' => $request->input('answer'),
            'sort_order' => (int) $request->input('sort_order'),
            'is_visible' => (bool) $request->input('is_visible', true),
        ]);

        return response()->json([
            'success' => true,
            'data' => $faq,
            'message' => 'Tạo FAQ thành công'
        ], 201);
    }

    /**
     * Cập nhật FAQ (Admin)
     */
    public function update(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        $faq = Faq::findOrFail($id);

        $validated = \Validator::make($request->all(), [
            'question' => 'sometimes|required|string|max:255',
            'answer' => 'sometimes|required|string',
            'sort_order' => 'sometimes|required|integer',
            'is_visible' => 'sometimes|boolean',
        ]);

        if ($validated->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Dữ liệu không hợp lệ',
                'errors' => $validated->errors()
            ], 422);
        }

        $faq->update($request->only(['question', 'answer', 'sort_order', 'is_visible']));

        return response()->json([
            'success' => true,
            'data' => $faq,
            'message' => 'Cập nhật FAQ thành công'
        ]);
    }

    /**
     * Xóa FAQ (Admin)
     */
    public function destroy(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json([
                'success' => false,
                'message' => 'Bạn không có quyền thực hiện thao tác này'
            ], 403);
        }

        $faq = Faq::findOrFail($id);
        $faq->delete();

        return response()->json([
            'success' => true,
            'message' => 'Xóa FAQ thành công'
        ]);
    }
}


