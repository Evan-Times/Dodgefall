if (!global.game_over && instance_exists(oPlayer))
{
    if (oPlayer.current_health <= 0)
    {
		audio_play_sound(sndExplosion, 1, false);
        global.game_over = true;

        if (spawner.game_score > global.high_score)
        {
			audio_play_sound(sndPowerup, 1, false);
            global.high_score = spawner.game_score;

            ini_open("dodgefall_save.ini");
            ini_write_real("Scores", "HighScore", global.high_score);
            ini_close();
        }
    }
}

if (global.game_over)
{
    if (mouse_check_button_pressed(mb_left))
    {
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);

        if (point_in_rectangle(_mx, _my, 110, 115, 210, 140))
        {	
		    audio_play_sound(sndClick, 1, false);
            room_restart();
        }
    }
}

		