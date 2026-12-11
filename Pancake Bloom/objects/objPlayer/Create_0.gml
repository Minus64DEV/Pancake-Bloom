tardel = 1/60;
deltim = 0;
curdel = delta_time/1000000;
itter = 0;
timer = 0;
step = [0,0,0,0];

left_timer_read = [0];
right_timer_read = [0];
up_timer_read = [0];
down_timer_read = [0];
seconds = 0;
minutes = 0;
hours = 0;
BGM = testBGM
level_name = "default"
running = false;

ini_open("C:/users/steamuser/GameMakerProjects/Pancake Bloom/datafiles/"+level_name+".ini")
	
	var maxframes = ini_read_real("MaxValues", "MaxReached", 100);
	
	for (var i = 0; i < maxframes; i++){
		if (ini_read_real("Timers", "FrameL"+string(i), -1) != -1){
			left_timer_read[i] = ini_read_real("Timers", "FrameL"+string(step[0]), -1)
			step[0]++;
		}
		if (ini_read_real("Timers", "FrameU"+string(i), -1) != -1){
			up_timer_read[i] = ini_read_real("Timers", "FrameU"+string(step[1]), -1)
			step[1]++;
		}
		if (ini_read_real("Timers", "FrameD"+string(i), -1) != -1){
			down_timer_read[i] = ini_read_real("Timers", "FrameD"+string(step[2]), -1)
			step[2]++;
		}
		if (ini_read_real("Timers", "FrameR"+string(i), -1) != -1){
			right_timer_read[i] = ini_read_real("Timers", "FrameR"+string(step[3]), -1)
			step[3]++;
		}
	}
ini_close()

step = [1,1,1,1]