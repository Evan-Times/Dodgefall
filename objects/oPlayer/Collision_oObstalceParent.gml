// Check if player can take damage
if (!invincible)
{
    // Remove one life
	  audio_play_sound(sndHit, 1, false);
    current_health--;

    // Activate invincibility
    invincible = true;
    invincibility_timer = invincibility_duration;

    // Destroy the obstacle
	with (other)
	{
	    instance_destroy();
	}
}