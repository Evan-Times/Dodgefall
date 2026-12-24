// Object Movement
y += fall_speed


image_angle += 1

// Destroy when outside the room
if (y > room_height + sprite_height)
{
 instance_destroy();
}

