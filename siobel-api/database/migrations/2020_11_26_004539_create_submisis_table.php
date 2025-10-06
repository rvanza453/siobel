<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSubmisisTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('submisis', function (Blueprint $table) {
            $table->increments('id');
            // $table->unsignedInteger('tipe_submisi_id')->nullable();
            $table->unsignedInteger('mahasiswa_id')->nullable();
            $table->unsignedInteger('kegiatan_id')->nullable();
            $table->text('path')->nullable();
            $table->string('link', 255)->nullable();
            $table->tinyInteger('status')->nullable();
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')->useCurrent();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('submisis');
    }
}
