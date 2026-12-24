// Background
draw_set_font(txtMainUI);
draw_set_color(make_color_rgb(46, 34, 47));
draw_rectangle(0, 0, 320, 180, false);

// Title
draw_set_font(txtMainUI);
draw_set_color(make_color_rgb(199, 220, 208));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(255, 255, 255));
draw_text(160, 40, "DODGEFALL");

draw_set_color(make_color_rgb(249, 194, 43));
draw_text(160, 60, "BEST: " + string(global.high_score));

// PLAY button
draw_set_font(txtMainUI);
draw_set_color(make_color_rgb(46, 34, 47));
draw_rectangle(110, 75, 210, 105, false);

draw_set_color(make_color_rgb(234, 79, 54));
draw_rectangle(110, 75, 210, 105, true);

draw_text(160, 90, "PLAY");

// INSTRUCTIONS button
draw_set_font(txtMainUI);
draw_set_color(make_color_rgb(46, 34, 47));
draw_rectangle(90, 115, 230, 145, false);

draw_set_color(make_color_rgb(234, 79, 54));
draw_rectangle(90, 115, 230, 145, true);

draw_text(160, 130, "INSTRUCTIONS");

// Reset drawing settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);

