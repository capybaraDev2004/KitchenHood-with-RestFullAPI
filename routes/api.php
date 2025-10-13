<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\ProductController;
use App\Http\Controllers\Api\CategoryController;
use App\Http\Controllers\Api\CartController;
use App\Http\Controllers\Api\CheckoutController;
use App\Http\Controllers\Api\OrderController;
use App\Http\Controllers\Api\FavoriteController;
use App\Http\Controllers\Api\NewsController;
use App\Http\Controllers\Api\ReviewController;
use App\Http\Controllers\Api\FaqController as ApiFaqController;
use App\Http\Controllers\Api\UserManagementController;
use App\Http\Controllers\Api\InventoryController as ApiInventoryController;
use App\Http\Controllers\Api\ChatApiController;
use App\Http\Controllers\Api\ReportController;
use App\Http\Controllers\Api\ChatbotController as ApiChatbotController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// Public routes (không cần authentication)
Route::prefix('v1')->group(function () {
    
    // Authentication
    Route::post('/auth/register', [AuthController::class, 'register']);
    Route::post('/auth/login', [AuthController::class, 'login']);
    Route::post('/auth/logout', [AuthController::class, 'logout'])->middleware('api.auth');
    
    // Public product routes
    Route::get('/products', [ProductController::class, 'index']);
    Route::get('/products/{id}', [ProductController::class, 'show']);
    Route::get('/products/search/{keyword}', [ProductController::class, 'search']);
    Route::get('/products/category/{id}', [ProductController::class, 'category']);
    
    // Public category routes
    Route::get('/categories', [CategoryController::class, 'index']);
    Route::get('/categories/{id}', [CategoryController::class, 'show']);
    Route::get('/categories/{id}/products', [CategoryController::class, 'products']);
    
    // Public news routes
    Route::get('/news', [NewsController::class, 'index']);
    Route::get('/news/{id}', [NewsController::class, 'show']);

    // Public FAQs
    Route::get('/faqs', [ApiFaqController::class, 'index']);

    // Chatbot (public)
    Route::post('/chatbot/message', [ApiChatbotController::class, 'message']);
    
    // Public review routes
    Route::get('/products/{productId}/reviews', [ReviewController::class, 'index']);
    
    // Protected routes (cần authentication)
    Route::middleware('api.auth')->group(function () {
        
        // User profile
        Route::get('/user', [AuthController::class, 'user']);
        Route::put('/user', [AuthController::class, 'updateProfile']);
        
        // Cart management
        Route::get('/cart', [CartController::class, 'index']);
        Route::post('/cart/add', [CartController::class, 'add']);
        Route::put('/cart/update', [CartController::class, 'update']);
        Route::delete('/cart/remove/{productId}', [CartController::class, 'remove']);
        Route::delete('/cart/clear', [CartController::class, 'clear']);
        Route::post('/cart/select-items', [CartController::class, 'selectItems']);
        
        // Favorites
        Route::get('/favorites', [FavoriteController::class, 'index']);
        Route::post('/favorites/{productId}', [FavoriteController::class, 'store']);
        Route::delete('/favorites/{productId}', [FavoriteController::class, 'destroy']);
        
        // Reviews
        Route::post('/products/{productId}/reviews', [ReviewController::class, 'store']);
        Route::put('/reviews/{reviewId}', [ReviewController::class, 'update']);
        Route::delete('/reviews/{reviewId}', [ReviewController::class, 'destroy']);
        
        // Checkout
        Route::post('/checkout', [CheckoutController::class, 'store']);
        Route::get('/checkout/success/{orderId}', [CheckoutController::class, 'success']);
        
        // Orders
        Route::get('/orders', [OrderController::class, 'index']);
        Route::get('/orders/{id}', [OrderController::class, 'show']);
        Route::get('/orders/{id}/status', [OrderController::class, 'status']);
        Route::post('/orders/{id}/cancel', [OrderController::class, 'cancel']);
        
        // News management (admin only)
        Route::post('/news', [NewsController::class, 'store']);
        Route::put('/news/{id}', [NewsController::class, 'update']);
        Route::delete('/news/{id}', [NewsController::class, 'destroy']);

        // Category management (admin)
        Route::post('/categories', [CategoryController::class, 'store']);
        Route::put('/categories/{id}', [CategoryController::class, 'update']);
        Route::delete('/categories/{id}', [CategoryController::class, 'destroy']);

        // FAQ management (admin)
        Route::post('/faqs', [ApiFaqController::class, 'store']);
        Route::put('/faqs/{id}', [ApiFaqController::class, 'update']);
        Route::delete('/faqs/{id}', [ApiFaqController::class, 'destroy']);

        // User management (admin)
        Route::get('/users', [UserManagementController::class, 'index']);
        Route::get('/users/{id}', [UserManagementController::class, 'show']);
        Route::put('/users/{id}', [UserManagementController::class, 'update']);
        Route::delete('/users/{id}', [UserManagementController::class, 'destroy']);
        Route::patch('/users/{id}/toggle-status', [UserManagementController::class, 'toggleStatus']);

        // Inventory APIs (admin)
        Route::get('/inventory', [ApiInventoryController::class, 'index']);
        Route::post('/inventory/{productId}/add-stock', [ApiInventoryController::class, 'addStock']);
        Route::get('/inventory/history', [ApiInventoryController::class, 'history']);

        // Chat APIs (auth)
        Route::get('/chat/history/{userId}', [ChatApiController::class, 'history']);
        Route::post('/chat/send', [ChatApiController::class, 'send']);
        Route::post('/chat/mark-read/{userId}', [ChatApiController::class, 'markRead']);

        // Reports (admin)
        Route::get('/reports/summary', [ReportController::class, 'summary']);

        // Payment
        Route::post('/payment/momo/{orderId}', [App\Http\Controllers\Api\PaymentController::class, 'momo']);
        Route::get('/payment/momo/callback', [App\Http\Controllers\Api\PaymentController::class, 'callback']);
        Route::post('/payment/momo/ipn', [App\Http\Controllers\Api\PaymentController::class, 'ipn']);
        
    });
});

// Fallback route
Route::fallback(function () {
    return response()->json([
        'message' => 'API endpoint not found',
        'status' => 404
    ], 404);
});
