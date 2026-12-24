// Window Size
window_set_size(1280, 720);

// Disable texture filtering
gpu_set_texfilter(false);

// Load saved high score
global.high_score = 0;

if (file_exists("dodgefall_save.ini"))
{
    ini_open("dodgefall_save.ini");
    global.high_score = ini_read_real("Scores", "HighScore", 0);
    ini_close();
}