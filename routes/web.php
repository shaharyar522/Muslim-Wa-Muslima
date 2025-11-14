<?php

use App\Http\Controllers\ChatController;
use App\Http\Controllers\FriendController;
use App\Http\Controllers\MemberDetailController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\UserProfileController;

use Illuminate\Support\Facades\Auth;

use Illuminate\Http\Request;


use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('index');
})->name('front_end_dashboard');

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');


    // user Profile Routes
    Route::get('/user/profile/edit/{id}', [UserProfileController::class, 'profile_edit'])->name('user.profile.edit');
    Route::post('/user/profile/autosave', [UserProfileController::class, 'autoSave'])->name('user.profile.autosave');
    // block start
    Route::get('/user/block/{block_user}', [UserProfileController::class, 'user_block'])->name('user.block');
    Route::get('/unblock/{id}', [UserProfileController::class, 'unblock'])->name('unblock.user');



    Route::post('/gallery/store', [UserProfileController::class, 'store'])->name('gallery.store');
    Route::get('/member/details/{id?}', [MemberDetailController::class, 'member_details'])->name('member.details');
    Route::get('/members', [MemberDetailController::class, 'members'])->name('members');
    Route::post('/search-members', [MemberDetailController::class, 'search'])->name('search.members');


    Route::get('add/friend/{request_to_id}', [FriendController::class, 'add_friend'])->name('add.friend');
    Route::get('cancel/request/{id}/{user_id}', [FriendController::class, 'cancel_request'])->name('cancel.request');
    Route::get('accept/request/{id}/{user_id}', [FriendController::class, 'accept_request'])->name('accept.request');
    Route::get('chat/create', [ChatController::class, 'chat_create'])->name('chat.create');

    Route::post('/chat/send', [ChatController::class, 'store'])->name('chat.send');
    Route::post('/chat/fetch', [ChatController::class, 'fetchChat'])->name('chat.fetch');


    // Route::get('/chat/messages', [ChatController::class, 'fetchMessages'])->name('fetchMessages');
    // Route::get('/chat/messages', [ChatController::class, 'fetchMessages'])->name('chat.messages');
    // Route::post('/chat/get-messages', [ChatController::class, 'getMessages'])->name('chat.getMessages');



    Route::post('/save/token', [ChatController::class, 'save_token'])->name('save.token');


    Route::post('/update-user-before-logout', function (Request $request) {
        // Get the currently authenticated user
        $user = Auth::user();

        if ($user) {
            // Update the 'last_seen' field or any other user data
            $user->last_seen = now();
            $user->save();
        }

        return response()->json(['message' => 'User updated']);
    });
});


require __DIR__ . '/auth.php';
