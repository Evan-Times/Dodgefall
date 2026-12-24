// Get mouse position in GUI coordinates
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Check for mouse click
if (mouse_check_button_pressed(mb_left))
{
    // PLAY button
    if (point_in_rectangle(_mx, _my, 110, 75, 210, 105))
    {
		audio_play_sound(sndClick, 1, false);
        room_goto(rm_game);
    }

    // INSTRUCTIONS button
    if (point_in_rectangle(_mx, _my, 90, 115, 230, 145))
    {
		audio_play_sound(sndClick, 1, false);
        room_goto(rm_instructions);
    }
}