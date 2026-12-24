// Spawner
spawner = instance_find(oSpawner, 0);

// Game Over
global.game_over = false;

// Save Highscore
if (file_exists("dodgefall_save.ini"))
{
	ini_open("dodgefall_save.ini")
	global.highscore = ini_read_real("Scores", "Highscores", 0);
	ini_close()
}
else
{
	global.highscore = 0;
}