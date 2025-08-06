// === KLASYKA: klawiatura ===
if (keyboard_check(vk_up)) {
    motion_add(image_angle, 0.1);
}
if (keyboard_check(vk_right)) {
    image_angle -= 4;
}
if (keyboard_check(vk_left)) {
    image_angle += 4;
}

// === MOBILE: stosowanie sił (smooth)
if (mobile_thrust >= 0) {
    motion_add(image_angle, mobile_thrust * 0.2); // czułość
    mobile_thrust *= 0.1; // wygaszenie
}
if (abs(mobile_turn) > 0.5) {
    image_angle += mobile_turn * 0.2;
    mobile_turn *= 0.7;
} else {
    mobile_turn = 0;
}

// === RUCH I OGRANICZENIA ===
move_wrap(true, true, 25);

// === STRZAŁ (tap = jak kliknięcie)
if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
    var offset = 16;
    var front_x = x + lengthdir_x(offset, image_angle);
    var front_y = y + lengthdir_y(offset, image_angle);
    instance_create_layer(front_x, front_y, "Instances", obj_bullet);
}

// === SPRITE DYNAMICZNY ===
if (speed > 0 && speed <= 1.5) {
    sprite_index = speed_low;
    image_speed = 0;
} else if (speed > 1.5 && speed <= 4) {
    sprite_index = speed_medium;
    image_speed = 0;
} else if (speed > 4 && speed <= 6) {
    sprite_index = speed_high;
    image_speed = 0;
} else if (speed > 6) {
    if (sprite_index != speed_ultra) {
        sprite_index = speed_ultra;
        image_index = 0;
        image_speed = 0.5;
    }
}

if (sprite_index == speed_ultra) {
    if (image_index >= sprite_get_number(speed_ultra) - 1) {
        image_speed = 0;
        image_index = sprite_get_number(speed_ultra) - 1;
    }
}
