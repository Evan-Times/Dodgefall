// Background
draw_set_color(make_color_rgb(46, 34, 47));
draw_rectangle(0, 0, 320, 180, false);

// Title
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(234, 79, 54));
draw_text(160, 25, "HOW TO PLAY");

// Instructions
draw_set_color(make_color_rgb(255, 255, 255));

draw_text(160, 60, "Move using WASD or ARROW KEYS");
draw_text(160, 85, "Avoid the falling obstacles!");

draw_set_color(make_color_rgb(249, 194, 43));
draw_text(160, 110, "You have 3 lives. Don't lose them!");

// Back button
draw_set_color(make_color_rgb(46, 34, 47));
draw_rectangle(110, 140, 210, 165, false);

draw_set_color(make_color_rgb(234, 79, 54));
draw_rectangle(110, 140, 210, 165, true);

draw_text(160, 152, "BACK");

// Reset alignment
draw_set_halign(fa_left);
draw_set_valign(fa_top);