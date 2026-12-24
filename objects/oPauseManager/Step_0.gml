// Toggle pause with P
if (keyboard_check_pressed(ord("P")))
{
	audio_play_sound(sndClick, 1, false);
    paused = !paused;

    if (paused)
    {
        paused_surf = surface_create(room_width, room_height);

        surface_set_target(paused_surf);
        draw_clear_alpha(c_black, 0);
        draw_self(); 
        surface_reset_target();

        instance_deactivate_all(true);
    }
    else
    {
        instance_activate_all();

        if (surface_exists(paused_surf))
        {
            surface_free(paused_surf);
        }
        paused_surf = -1;
    }
}

// Handle button clicks while paused
if (paused && mouse_check_button_pressed(mb_left))
{
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    // RESUME button
    if (point_in_rectangle(_mx, _my, 90, 75, 230, 105))
    {
        paused = false;
		audio_play_sound(sndClick, 1, false);
        instance_activate_all();

        if (surface_exists(paused_surf))
        {
            surface_free(paused_surf);
        }
        paused_surf = -1;
    }
    // QUIT button: (90, 115) to (230, 145)
    else if (point_in_rectangle(_mx, _my, 90, 115, 230, 145))
    {
        paused = false;
        instance_activate_all();

        if (surface_exists(paused_surf))
        {
            surface_free(paused_surf);
        }
        paused_surf = -1;
		
		audio_play_sound(sndClick, 1, false);
        room_goto(rm_menu);
    }
}