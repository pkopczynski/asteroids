if(alarm[0] != -1) {
	draw_set_font(Font1);
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	draw_text(500, 500, end_game_string);
}

if (flash_timer > 0) {
    draw_set_color(c_white);
    draw_set_alpha(flash_timer / 5.0); // wygaszanie
    draw_rectangle(0, 0, display_get_width(), display_get_height(), false);
    draw_set_alpha(1);
}
