// Get movement input
var _horizontal = keyboard_check(vk_right) - keyboard_check(vk_left);
var _vertical = keyboard_check(vk_down) - keyboard_check(vk_up);

// Normalize diagonal movement
var _length = point_distance(0, 0, _horizontal, _vertical);

if (!global.game_over)
{
	// Calculate diagonale distance
	if (_length > 0)
	{
	    _horizontal /= _length;
	    _vertical /= _length;
	}

	// Update facing direction
	if (_horizontal > 0)
	{
	    facing_direction = 1;
	}
	else if (_horizontal < 0)
	{
	    facing_direction = -1;
	}

	// Flip sprite
	image_xscale = facing_direction;

	if (_horizontal != 0 || _vertical != 0)
	{
	    sprite_index = sPlayer_walk;
	}
	else
	{
	    sprite_index = sPlayer_idle;
	}

	// Apply movement
	x += _horizontal * move_speed;
	y += _vertical * move_speed;
	// Create Particles while moving
	if (random(1) < 0.25) {
		part_particles_create(global.ps, x, y + sprite_height/2, global.pt_walk, 1);
	}	

	// Keep player inside the room
	x = clamp(x, sprite_width / 2, room_width - sprite_width / 2);
	y = clamp(y, sprite_height / 2, room_height - sprite_height / 2);

	// Invincibility countdown
	if (invincible)
	{
	    invincibility_timer--;

	    if (invincibility_timer <= 0)
	    {
	        invincible = false;
	        invincibility_timer = 0;
	    }
	}
}
