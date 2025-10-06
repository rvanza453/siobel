<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateKegiatansTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('kegiatans', function (Blueprint $table) {
            $table->increments('id');
            $table->unsignedInteger('indikator_id')->nullable();
            $table->unsignedInteger('tipe_submisi_id')->nullable();
            $table->tinyInteger('sifat')->nullable();
            $table->string('nama', 255)->nullable();
            $table->integer('max_poin')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('poin_submisis');
    }
}
