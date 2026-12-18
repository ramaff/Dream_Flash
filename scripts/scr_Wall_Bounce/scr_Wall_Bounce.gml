function scr_wall_bounce_delay(_delay = 0, _offset = 0, _bounce_tolerance = 5, _ground_y = y) {
	if scr_Outside_Check_Bool(-speed + _offset) {
		scr_Keep_In_Room(-speed + _offset, 0, y - _ground_y)
		return false;
	} else if _delay <= 0 {
		return scr_wall_bounce_v2(_offset, _bounce_tolerance, _ground_y)
	}
	return false
}

function scr_wall_bounce_v2(_offset = 0, _bounce_tolerance = 5, _ground_y = y) {

	var _bounce = false
	if(place_meeting(x + (hspeed * _bounce_tolerance), _ground_y, obj_The_Border)) {
		_bounce = true;
	}

	//Vertical bounce
	if(place_meeting(x, _ground_y + (vspeed * _bounce_tolerance), obj_The_Border)) {
		_bounce = true;
	}
	
	if _bounce {
		if _ground_y > 0 {
			if x > 0 {
				direction += 90;
			} else {
				direction -= 90;
			}
		} else {
			if x > 0 {
				direction += 90;
			} else {
				direction -= 90;	
			}
		}
	}
	return _bounce

}

function scr_Wall_Bounce() {
	if(place_meeting(x + (hspeed), y, obj_The_Border))
	    direction = -direction + 180;

	//Vertical bounce
	if(place_meeting(x, y + (vspeed), obj_The_Border))
	    direction = -direction;


}
