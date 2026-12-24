if (paused && paused_surf != -1)
{
    // Draw frozen gameplay
    draw_surface(paused_surf, 0, 0);

    // Dark transparent overlay
    draw_set_color(make_color_rgb(0, 0, 0));
    draw_set_alpha(0.5);
    draw_rectangle(0, 0, 320, 180, false);
    draw_set_alpha(1);

    // Background panel
    draw_set_font(txtMainUI);
    draw_set_color(make_color_rgb(46, 34, 47)); // dark purple
    draw_rectangle(40, 20, 280, 160, false);

    draw_set_color(make_color_rgb(199, 220, 208)); // light green
    draw_rectangle(40, 20, 280, 160, true);

    // Title 
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(make_color_rgb(255, 255, 255));
    draw_text(160, 45, "PAUSED");

    // Mouse & button hitboxes 
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _hover_resume = point_in_rectangle(_mx, _my, 90, 75, 230, 105);
    var _hover_quit   = point_in_rectangle(_mx, _my, 90, 115, 230, 145);

    if (mouse_check_button_pressed(mb_left))
    {
        if (_hover_resume)
        {
            paused = false;
            instance_activate_all();

            if (surface_exists(paused_surf))
            {
                surface_free(paused_surf);
            }
            paused_surf = -1;
        }
        else if (_hover_quit)
        {
            paused = false;
            instance_activate_all();

            if (surface_exists(paused_surf))
            {
                surface_free(paused_surf);
            }
            paused_surf = -1;

            room_goto(rm_menu);
        }
    }

    // Resume button
    draw_set_color(_hover_resume ? make_color_rgb(70, 52, 72) : make_color_rgb(46, 34, 47));
    draw_rectangle(90, 75, 230, 105, false);

    draw_set_color(make_color_rgb(234, 79, 54)); // red border
    draw_rectangle(90, 75, 230, 105, true);

    draw_set_color(make_color_rgb(255, 255, 255));
    draw_text(160, 90, "RESUME");

    // Quit button
    draw_set_color(_hover_quit ? make_color_rgb(70, 52, 72) : make_color_rgb(46, 34, 47));
    draw_rectangle(90, 115, 230, 145, false);

    draw_set_color(make_color_rgb(234, 79, 54));
    draw_rectangle(90, 115, 230, 145, true);

    draw_set_color(make_color_rgb(255, 255, 255));
    draw_text(160, 130, "QUIT");

    // Reset drawing settings
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}