// Score
draw_set_font(txtMainUI);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(10, 10, "SCORE: " + string(spawner.game_score));

// Lives
if (instance_exists(oPlayer))
{
    draw_text(10, 25, "LIVES: " + string(oPlayer.current_health));
}

if (global.game_over)
{
	draw_set_font(txtMainUI);
    // Dark overlay
    draw_set_color(c_black);
    draw_set_alpha(0.7);
    draw_rectangle(0, 0, 320, 180, false);

    // Reset drawing settings
    draw_set_alpha(1);
    draw_set_color(c_white);

    // Game Over text
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(160, 65, "GAME OVER");

    // Final score
    draw_text(160, 90, "FINAL SCORE: " + string(spawner.game_score));

    // Reset alignment
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
	
	// Interior (#2E222F)
	draw_set_color(make_color_rgb(46, 34, 47));
	draw_rectangle(110, 115, 210, 140, false);

	// Outline (#EA4F36)
	draw_set_color(make_color_rgb(234, 79, 54));
	draw_rectangle(110, 115, 210, 140, true);

	// Text (#EA4F36)
	draw_set_color(make_color_rgb(234, 79, 54));
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text(160, 127, "RESTART");

	// Reset alignment
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	
}