curdel = delta_time/1000000;
deltim = curdel/tardel;

if (keyboard_check_pressed(vk_space)){
	running = !running
}

if (running){
	itter += deltim;
	while (itter > 1){
		
		if (left_timer_read[step[0]%(array_length(left_timer_read)!=0?array_length(left_timer_read):1)]==timer){
			var ins = instance_create_depth(64, 800,1, objSymbol)
			ins.kind = 3;
			step[0]++;
		}
		
		if (up_timer_read[step[1]%(array_length(up_timer_read)!=0?array_length(up_timer_read):1)]==timer){
			var ins = instance_create_depth(160, 800,1, objSymbol)
			ins.kind = 0;
			step[1]++;
		}
		
		if (down_timer_read[step[2]%(array_length(down_timer_read)!=0?array_length(down_timer_read):1)]==timer){
			var ins = instance_create_depth(256, 800,1, objSymbol)
			ins.kind = 2;
			step[2]++;
		}
		
		if (right_timer_read[step[3]%(array_length(right_timer_read)!=0?array_length(right_timer_read):1)]==timer){
			var ins = instance_create_depth(352, 800,1, objSymbol)
			ins.kind = 1;
			step[3]++;
		}
			
		if (!audio_is_playing(BGM)){
			audio_play_sound(BGM, 1, 0)
		}
		
		audio_sound_set_track_position(BGM, (timer+180)/100)
		
		#region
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
		#endregion
	
		itter --;
	}
}