<?php

use App\Http\Controllers\AuthController;
use Illuminate\Support\Facades\Route;

// DUMMY M1: ganti di M4.2 dengan ProductCatalogController
Route::get('/', fn () => view('layouts.app'))->name('shop.index');

Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
    Route::post('/login', [AuthController::class, 'login'])->name('login.store');
    Route::get('/register', [AuthController::class, 'showRegister'])->name('register');
    Route::post('/register', [AuthController::class, 'register'])->name('register.store');
});

Route::post('/logout', [AuthController::class, 'logout'])->middleware('auth')->name('logout');

// DUMMY M1: ganti di M7.4 dengan DashboardController
Route::prefix('admin')->name('admin.')->middleware(['auth', 'role:admin'])->group(function () {
        Route::get('/', fn () => view('layouts.app'))->name('dashboard');
});