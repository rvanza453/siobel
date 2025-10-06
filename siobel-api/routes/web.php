<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', function () {
    return view('welcome');
});

Route::get('rekap/export_all', 'RekapController@export_all');
Route::get('rekap/export/{id}', 'RekapController@export');
Route::get('rekap/preview/{id}', 'RekapController@preview');
