flash_timer = 0;

end_game_string = "YOU WIN!";

global.particle_system = part_system_create();
part_system_depth(global.particle_system, -100); // żeby było nad tłem, pod UI

global.particle_smoke = part_type_create();
part_type_shape(global.particle_smoke, pt_shape_pixel);
part_type_size(global.particle_smoke, 3, 5, 0, 0);
part_type_color1(global.particle_smoke, c_white);
part_type_alpha3(global.particle_smoke, 1, 0.3, 0); // fade-out
part_type_speed(global.particle_smoke, 2, 6, -0.1, 0);
part_type_direction(global.particle_smoke, 0, 360, 0, 0);
part_type_life(global.particle_smoke, 60, 90);

