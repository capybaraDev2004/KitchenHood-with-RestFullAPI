<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Message;
use App\Models\User;
use Illuminate\Http\Request;

class ChatApiController extends Controller
{
    // Lấy lịch sử hội thoại giữa user hiện tại và một user khác
    public function history(Request $request, $userId)
    {
        $user = $request->user();
        $other = User::findOrFail($userId);
        $messages = Message::betweenUsers($user->id, $other->id)->orderBy('created_at', 'asc')->get();
        return response()->json(['success' => true, 'data' => $messages]);
    }

    // Gửi tin nhắn tới user khác
    public function send(Request $request)
    {
        $request->validate([
            'receiver_id' => 'required|exists:users,id',
            'message' => 'required|string|max:1000'
        ]);

        $sender = $request->user();
        $receiver = User::findOrFail($request->input('receiver_id'));

        $saved = Message::create([
            'sender_id' => $sender->id,
            'receiver_id' => $receiver->id,
            'sender_type' => $sender->isAdmin() ? 'admin' : 'user',
            'receiver_type' => $receiver->isAdmin() ? 'admin' : 'user',
            'message' => $request->input('message'),
            'is_read' => false,
        ]);

        return response()->json(['success' => true, 'data' => $saved, 'message' => 'Gửi tin nhắn thành công']);
    }

    // Đánh dấu đã đọc tất cả tin từ user kia
    public function markRead(Request $request, $userId)
    {
        $user = $request->user();
        Message::betweenUsers($user->id, $userId)->where('receiver_id', $user->id)->update([
            'is_read' => true,
            'read_at' => now(),
        ]);
        return response()->json(['success' => true, 'message' => 'Đã đánh dấu đã đọc']);
    }
}
