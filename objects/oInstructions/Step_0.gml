var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(_mx, _my, 110, 140, 210, 165))
    {
		audio_play_sound(sndClick, 1, false);
        room_goto(rm_menu);
    }
}