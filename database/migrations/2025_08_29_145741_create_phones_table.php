<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('phones', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->foreignId('category_id')->constrained()->onDelete('cascade');
            $table->foreignId('brand_id')->nullable()->constrained()->onDelete('cascade');
            $table->string('thumbnail')->nullable();
            $table->text('description');
            $table->string('price');
            $table->string('model');
            $table->string('display');
            $table->string('resolution');
            $table->string('os');
            $table->string('chipset');
            $table->string('main_camera');
            $table->string('selfie_camera');
            $table->string('features');
            $table->string('battery');
            $table->string('charging');
            $table->string('charging_port');
            $table->string('weight');
            $table->string('dimensions');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('phones');
    }
};
