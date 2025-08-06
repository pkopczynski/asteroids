instance_destroy(other);
effect_create_above(ef_explosion, x, y, 20, c_grey);
direction = random(360);
if (sprite_index == spr_rock_big) {
	sprite_index = spr_rock_small;
	radius = (sprite_width * abs(image_xscale)) * 0.5;
	instance_copy(true);
	x+=50;
	y+=50;
	direction=random(360);
} else {
	instance_destroy();
}

if(!instance_exists(obj_rock)) {
	obj_game.alarm[0] = 120;
}