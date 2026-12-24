if (!global.game_over)
{
    // Move obstacle
    y += fall_speed;
	image_angle += 1
	
    // Destroy obstacle when off-screen
    if (y > room_height + sprite_height)
    {
        instance_destroy();
    }
}

