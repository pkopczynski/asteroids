// Ruch
x += hspd;
y += vspd;

// Owinięcie (wrap)
move_wrap(true, true, 100);

// Rotacja
image_angle += rot_speed;

// Odbij się od innych asteroid
with (obj_rock) {
	// uniknij auto-kolizji
	if (other.id == id) continue;

	// Oblicz dystans między asteroidami
	var dx = x - other.x;
	var dy = y - other.y;
	var dist = point_distance(x, y, other.x, other.y);

	// Minimalna odległość do kolizji
	var min_dist = radius + other.radius;

	if (dist < min_dist) {
		// Jednostkowy wektor kolizji
		var nx = dx / dist;
		var ny = dy / dist;

		// Różnica prędkości
		var dvx = hspd - other.hspd;
		var dvy = vspd - other.vspd;

		// Czy się zbliżają?
		var dot = dvx * nx + dvy * ny;
		if (dot < 0) {
			var m1 = mass;
			var m2 = other.mass;

			var impulse = 2 * dot / (m1 + m2);

			// Odbicie (zmiana prędkości)
			// Składowe prędkości wzdłuż normalnej
			var v1n = hspd * nx + vspd * ny;
			var v2n = other.hspd * nx + other.vspd * ny;

			// Oblicz nowe składowe (formuła sprężystego zderzenia 1D)
			var v1n_after = (v1n * (m1 - m2) + 2 * m2 * v2n) / (m1 + m2);
			var v2n_after = (v2n * (m2 - m1) + 2 * m1 * v1n) / (m1 + m2);

			// Zmiana prędkości wzdłuż normalnej
			var dv1n = v1n_after - v1n;
			var dv2n = v2n_after - v2n;

			// Aktualizuj prędkości
			hspd += dv1n * nx;
			vspd += dv1n * ny;

			other.hspd += dv2n * nx;
			other.vspd += dv2n * ny;
			
			// Wyznacz tangens kolizji (prostopadły do normalnego)
			var tx = -ny;
			var ty = nx;

			// Siła poślizgu wzdłuż stycznej
			var vt1 = hspd * tx + vspd * ty;
			var vt2 = other.hspd * tx + other.vspd * ty;
			var v_rel_tangent = vt2 - vt1;

			// Nadaj moment obrotowy — skaluj siłą i odwrotnością masy (lżejsze szybciej się obracają)
			rot_speed += (v_rel_tangent / mass) * 0.3;
			other.rot_speed -= (v_rel_tangent / other.mass) * 0.3;

			// Rozsunięcie
			var overlap = min_dist - dist;
			x += nx * (overlap / 2);
			y += ny * (overlap / 2);
			other.x -= nx * (overlap / 2);
			other.y -= ny * (overlap / 2);
		}
	}
}

// Ogranicz maksymalną prędkość (opcjonalnie)
var max_speed = 3;
var curr_speed = point_distance(0, 0, hspd, vspd);
if (curr_speed > max_speed) {
	var scale = max_speed / curr_speed;
	hspd *= scale;
	vspd *= scale;
}
