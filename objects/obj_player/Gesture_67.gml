var dx = device_mouse_x(0) - touch_start_x;
var dy = device_mouse_y(0) - touch_start_y;

var swipe_len_live = point_distance(0, 0, dx, dy);
var swipe_angle_live = point_direction(0, 0, dx, dy);
var swipe_dir = abs(angle_difference(image_angle, swipe_angle_live));

// Prędkość
if (swipe_dir < 45) {
    mobile_thrust = clamp(swipe_len_live / (display_get_width() * 0.5), 0, 1);
} else if (swipe_dir > 135) {
    mobile_thrust = 0;
}

// Obrót
var turn_amount = clamp(swipe_len_live / (display_get_width() * 0.5), 0, 1) * 180;
if (swipe_dir >= 45 && swipe_dir <= 180) {
    if (angle_difference(image_angle, swipe_angle_live) > 0) {
        mobile_turn = -turn_amount;
    } else {
        mobile_turn = turn_amount;
    }
}
