if !instance_exists(obj_Soul_Parent) {
    exit;
}

if !window_has_focus() {
	exit;	
}

if (Pause_Control.pause) {
	exit;	
}

if CURRENT_HEART < 0 {
	exit;	
}

if heart_script != noone {
	script_execute(heart_script)	
}
