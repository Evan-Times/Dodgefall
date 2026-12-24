// Move Stats
move_speed = 3;

// 1 = Right, -1 = Left
facing_direction = 1;

// Health system
current_health = 3;
max_health = 3;

// Invincibility system
invincible = false;
invincibility_timer = 0;
invincibility_duration = 90;

global.ps = part_system_create();
global.pt_walk = part_type_create();

// Basic shape
part_type_shape(global.pt_walk, pt_shape_pixel);

// Size + fade
part_type_size(global.pt_walk, 0.5, 1, 0, 0);
part_type_alpha2(global.pt_walk, 1, 0);

// Life
part_type_life(global.pt_walk, 10, 20);

// No movement
part_type_speed(global.pt_walk, 0, 0, 0, 0);
part_type_direction(global.pt_walk, 0, 360, 0, 0);
part_type_color_rgb(global.pt_walk,
    171,148,122, 
    171,148,122  
);