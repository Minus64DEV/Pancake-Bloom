if (op > 0){
	op -= 0.05;
}

switch kind{
	case 0:
		if (keyboard_check(vk_up)){
			op = 1;
		}
	break;
	case 1:
		if (keyboard_check(vk_right)){
			op = 1;
		}
	break;
	case 2:
		if (keyboard_check(vk_down)){
			op = 1;
		}
	break;
	case 3:
		if (keyboard_check(vk_left)){
			op = 1;
		}
	break;
}