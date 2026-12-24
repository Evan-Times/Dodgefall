if (!global.game_over)
{
    // Score system
    score_timer++;

    if (score_timer >= score_interval)
    {
        game_score++;
        score_timer = 0;
    }

    // Difficulty system
    difficulty_timer++;

    if (difficulty_timer >= difficulty_interval)
    {
		audio_play_sound(sndVictory, 1, false);
        difficulty_level++;
        difficulty_timer = 0;
		
		// Startflashing Image
		difficulty_flash = true;
		difficulty_flash_timer = 60; // 1 Second
	}

    // Spawning system
    spawn_timer--;

    if (spawn_timer <= 0)
    {
        var _spawn_x = irandom_range(16, room_width - 16);
        var _choice = irandom(2);

        if (_choice == 0)
            instance_create_layer(_spawn_x, -16, "Instances", oObstacleSmall);
        else if (_choice == 1)
            instance_create_layer(_spawn_x, -16, "Instances", oObstacleMedium);
        else
            instance_create_layer(_spawn_x, -16, "Instances", oObstacleBig);

        var _min_delay = max(35, 80 - (difficulty_level * 5));
        var _max_delay = max(55, 120 - (difficulty_level * 5));

        spawn_delay = irandom_range(_min_delay, _max_delay);
        spawn_timer = spawn_delay;
    }
	
	// Difficulty flash effect
	if (difficulty_flash)
	{
	    difficulty_flash_timer--;

	    // Alternate colors every few frames
	    if (difficulty_flash_timer mod 10 < 5)
	        difficulty_flash_color = make_color_rgb(234, 79, 54);
	    else
	        difficulty_flash_color = c_white;

	    // Stop flashing when timer ends
	    if (difficulty_flash_timer <= 0)
	        difficulty_flash = false;
	}
}