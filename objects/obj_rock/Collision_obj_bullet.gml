// Zniszcz pocisk
instance_destroy(other);

// Dane o pocisku
var bullet_speed = other.speed;        // prędkość pocisku
var bullet_dir = other.direction;      // kierunek lotu pocisku

// Efekt cząsteczkowy przy uderzeniu
var is_big = (sprite_index == spr_rock_big);
var particles_count = is_big ? 100 : 50;

for (var i = 0; i < particles_count; i++) {
    part_particles_create(global.particle_system, x, y, global.particle_smoke, 1);
}

// Jeśli skała jest duża – rozpadamy ją na 2 małe
if (is_big) {
    // Zamień sprite i zaktualizuj radius
    sprite_index = spr_rock_small;
    radius = (sprite_width * abs(image_xscale)) * 0.5;

    // Skopiuj asteroidę
    var rock2 = instance_copy(true);

    // Wyznacz kąty rozrzutu – prostopadle do toru pocisku
    var angle1 = bullet_dir + 90;
    var angle2 = bullet_dir - 90;

    // Skala odrzutu zależna od prędkości pocisku (efekt "cięcia nożem")
    var max_recoil_speed = 4;
    var min_recoil_factor = 0.3;
    var recoil_factor = clamp(1 - (bullet_speed / 20), min_recoil_factor, 1);
    var recoil_speed = max_recoil_speed * recoil_factor;

    // Prędkości rozrzutu (X/Y)
    hspd = lengthdir_x(recoil_speed, angle1);
    vspd = lengthdir_y(recoil_speed, angle1);
    rock2.hspd = lengthdir_x(recoil_speed, angle2);
    rock2.vspd = lengthdir_y(recoil_speed, angle2);

    // Obrót zależny od prędkości pocisku
    var spin_amount = (bullet_speed / 20) * random_range(2, 5);
    rot_speed = spin_amount;
    rock2.rot_speed = spin_amount;

    // Lekko przesuń odłamki, żeby się nie nakładały
    var offset = 10;
    x += lengthdir_x(offset, angle1);
    y += lengthdir_y(offset, angle1);
    rock2.x += lengthdir_x(offset, angle2);
    rock2.y += lengthdir_y(offset, angle2);
} else {
    // Mała skała – po trafieniu znika
    instance_destroy();
}

// Jeśli nie ma już asteroid – ustaw alarm (np. do odrodzenia fali)
if (!instance_exists(obj_rock)) {
    obj_game.alarm[0] = 120;
}

