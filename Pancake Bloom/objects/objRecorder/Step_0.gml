curdel = delta_time/1000000;
deltim = curdel/tardel;

if (keyboard_check_pressed(vk_space)){
	running = !running
}

if (running){
	itter += deltim;
	while (itter > 1){
		ini_open("C:/users/steamuser/GameMakerProjects/Pancake Bloom/datafiles/"+level_name+".ini")
	
			if (keyboard_check_pressed(vk_left)){
				step[0] ++;
				ini_write_real("Timers", "FrameL"+string(step[0]), timer);
				ini_write_real("Timers", "LastLStep", step[0]);
				ini_write_real("MaxValues", "MaxReached", max(step[0], step[1], step[2], step[3]));
			}
			
			if (keyboard_check_pressed(vk_up)){
				step[1] ++;
				ini_write_real("Timers", "FrameU"+string(step[1]), timer);
				ini_write_real("Timers", "LastUStep", step[1]);
				ini_write_real("MaxValues", "MaxReached", max(step[0], step[1], step[2], step[3]));
			}
			
			if (keyboard_check_pressed(vk_down)){
				step[2] ++;
				ini_write_real("Timers", "FrameD"+string(step[2]), timer);
				ini_write_real("Timers", "LastDStep", step[2]);
				ini_write_real("MaxValues", "MaxReached", max(step[0], step[1], step[2], step[3]));
			}
			
			if (keyboard_check_pressed(vk_right)){
				step[3] ++;
				ini_write_real("Timers", "FrameR"+string(step[3]), timer);
				ini_write_real("Timers", "LastRStep", step[3]);
				ini_write_real("MaxValues", "MaxReached", max(step[0], step[1], step[2], step[3]));
			}
		ini_close()
		
		if (!audio_is_playing(testBGM)){
			audio_play_sound(testBGM, 1, 0)
		}
	
		timer ++;
	
		if (timer % 60 == 0 && timer > 0){
			seconds ++;
		}
	
		if (seconds % 60 == 0 && seconds > 0){
			minutes ++;
			seconds = 0;
		}
	
		if (minutes % 60 == 0 && minutes > 0){
			hours ++;
			minutes = 0;
		}
	
		itter --;
	}
}