<?php

use App\Http\Controllers\LeverancierController;
use Illuminate\Support\Facades\Route;

Route::middleware(['auth', 'verified', 'role:manager'])->prefix('leveranciers')->name('leveranciers.')->group(function () {
    Route::get('/', [LeverancierController::class, 'index'])->name('index');
    Route::get('/{leverancierId}', [LeverancierController::class, 'show'])->whereNumber('leverancierId')->name('show');
    Route::get('/{leverancierId}/wijzig', [LeverancierController::class, 'edit'])->whereNumber('leverancierId')->name('edit');
    Route::put('/{leverancierId}', [LeverancierController::class, 'update'])->whereNumber('leverancierId')->name('update');
});
