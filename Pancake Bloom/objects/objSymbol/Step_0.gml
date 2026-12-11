y += vspp

if (collision_rectangle(x-16, y-32, x+16, y+32, objHole, 0, 1)){
	
	if (collision_rectangle(x-16, y-16, x+16, y+16, objHole, 0, 1)){
		points = 2;
	}
	
	if (collision_rectangle(x-16, y-4, x+16, y+4, objHole, 0, 1)){
		points = 5;
	}
	
	switch (kind){
		case 0:
			if (keyboard_check_pressed(vk_up)){
				alive = false;
			}
		break;
		case 1:
			if (keyboard_check_pressed(vk_right)){
				alive = false;
			}
		break;
		case 2:
			if (keyboard_check_pressed(vk_down)){
				alive = false;
			}
		break;
		case 3:
			if (keyboard_check_pressed(vk_left)){
				alive = false;
			}
		break;
	}
}


if (!alive){
	switch(points){
		case 1:
			objUI.combokind = 0;
		break;
		case 2:
			objUI.combokind = 1;
		break;
		case 5:
			objUI.combokind = 2;
		break;
	}
	
	objUI.rot = -20;
	objUI.py = 0;
	objUI.op = 1;
	objUI.vspp = -5
	
	instance_deactivate_object(self);
}