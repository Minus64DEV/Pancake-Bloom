tardel = 1/60;
deltim = 0;
curdel = delta_time/1000000;
itter = 0;

timer = -180;
step = [0,0,0,0];

seconds = 0;
minutes = 0;
hours = 0;

level_name = "default"

running = false;

ini_open("C:/users/steamuser/GameMakerProjects/Pancake Bloom/datafiles/"+level_name+".ini")
	ini_write_real("Timers", "FrameL0", 0)
	ini_write_real("Timers", "FrameR0", 0)
	ini_write_real("Timers", "FrameU0", 0)
	ini_write_real("Timers", "FrameD0", 0)
ini_close()