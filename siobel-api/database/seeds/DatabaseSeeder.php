<?php

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     *
     * @return void
     */
    public function run()
    {
        // $this->call(UsersTableSeeder::class);
        $this->call(RoleSeeder::class);
        $this->call(UserDummy::class);
        $this->call(TipeSubmisiSeeder::class);
        $this->call(RubrikSeeder::class);
        $this->call(KegiatanSeeder::class);
        $this->call(FakultasSeeder::class);
        $this->call(JurusanSeeder::class);
    }
}
