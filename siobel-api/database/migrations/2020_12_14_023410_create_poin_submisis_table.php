<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePoinSubmisisTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('poin_submisis', function (Blueprint $table) {
            $table->increments('id');
            $table->integer('indikator_id')->nullable();
            $table->integer('tipe_submisi_id')->nullable();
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
