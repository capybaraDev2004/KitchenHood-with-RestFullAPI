<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;

class UserManagementController extends Controller
{
    // Danh sách người dùng (Admin)
    public function index(Request $request)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $query = User::query();

        // Tìm kiếm theo tên/email
        if ($request->filled('q')) {
            $q = $request->q;
            $query->where(function ($sub) use ($q) {
                $sub->where('name', 'like', "%$q%")
                    ->orWhere('email', 'like', "%$q%");
            });
        }

        // Lọc theo role
        if ($request->filled('role')) {
            $query->where('role', $request->role);
        }

        // Lọc theo trạng thái kích hoạt (email_verified_at)
        if ($request->filled('status')) {
            if ($request->status === 'active') {
                $query->whereNotNull('email_verified_at');
            } elseif ($request->status === 'inactive') {
                $query->whereNull('email_verified_at');
            }
        }

        $perPage = (int) $request->get('per_page', 10);
        $users = $query->orderBy('created_at', 'desc')->paginate($perPage);

        return response()->json(['success' => true, 'data' => $users]);
    }

    // Lấy chi tiết người dùng (Admin)
    public function show(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $user = User::findOrFail($id);
        return response()->json(['success' => true, 'data' => $user]);
    }

    // Cập nhật người dùng (Admin)
    public function update(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'email' => 'sometimes|required|email|max:255|unique:users,email,' . $id,
            'role' => 'sometimes|required|in:admin,customer',
            'phone' => 'sometimes|nullable|string|max:20',
            'birth_date' => 'sometimes|nullable|date',
            'gender' => 'sometimes|nullable|in:male,female,other',
            'address' => 'sometimes|nullable|string|max:500',
            'avatar' => 'sometimes|nullable|string',
            'password' => 'sometimes|nullable|string|min:8',
        ]);

        $user = User::findOrFail($id);

        $updatableFields = ['name', 'email', 'role', 'phone', 'birth_date', 'gender', 'address', 'avatar'];
        $updateData = [];
        foreach ($updatableFields as $field) {
            if ($request->has($field)) {
                $updateData[$field] = $request->input($field);
            }
        }

        // Nếu có password thì hash rồi cập nhật
        if ($request->filled('password')) {
            $updateData['password'] = \Hash::make($request->input('password'));
        }

        $user->update($updateData);
        return response()->json(['success' => true, 'data' => $user->fresh(), 'message' => 'Cập nhật người dùng thành công']);
    }

    // Xóa người dùng (Admin)
    public function destroy(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $user = User::findOrFail($id);
        if ($user->role === 'admin') {
            return response()->json(['success' => false, 'message' => 'Không thể xóa tài khoản admin'], 400);
        }
        $user->delete();
        return response()->json(['success' => true, 'message' => 'Xóa người dùng thành công']);
    }

    // Vô hiệu hóa/Kích hoạt người dùng (Admin)
    public function toggleStatus(Request $request, $id)
    {
        if (!$request->user() || !$request->user()->isAdmin()) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }
        $user = User::findOrFail($id);
        $user->email_verified_at = $user->email_verified_at ? null : now();
        $user->save();
        return response()->json(['success' => true, 'data' => $user, 'message' => 'Cập nhật trạng thái tài khoản thành công']);
    }
}


