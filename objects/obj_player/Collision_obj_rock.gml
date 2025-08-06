obj_game.flash_timer = 5; // 5 klatek flasha
instance_destroy();
effect_create_above(ef_firework, x, y, 10, c_white);
obj_game.end_game_string = "YOU LOSE!";
obj_game.alarm[0] = 120;