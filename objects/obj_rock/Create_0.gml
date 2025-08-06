var base_speed = 1.5; // zmniejszone z 4–5 na 1.5

var angle = random(360);
hspd = lengthdir_x(base_speed, angle);
vspd = lengthdir_y(base_speed, angle);

// rozmiar (promień do wykrywania kolizji)
radius = (sprite_width * abs(image_xscale) + sprite_height * abs(image_yscale)) * 0.25;

if (sprite_index == spr_rock_big) {
	mass = 3; // duża asteroida = ciężka
} else {
	mass = 1; // mała asteroida = lekka
}

rot_speed = random_range(-1, 1); // delikatna losowa rotacja na start



