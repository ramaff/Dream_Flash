function scr_Mouse_Follow_AI() {
	var disx = abs(obj_Astral_Indicator.x - x);
	var disy = abs(obj_Astral_Indicator.y - y);
	var dis = sqrt((disx * disx) + (disy * disy));

	if dis < smovementspeed {
	    x = obj_Astral_Indicator.x;
	    y = obj_Astral_Indicator.y;
	} else {
	    move_towards_point(obj_Astral_Indicator.x,obj_Astral_Indicator.y,smovementspeed);
	}
}
