function scr_Proj_Teleport() {
	var potx = 0 + random(room_width);
	var poty = 0 + random(room_height);

	var xval = potx - room_width / 2;
	var yval = poty - room_height / 2;
	var inside = 0;
	var away = 0;
	var port = 0;


	if abs(xval) < (global.roomSizeX - abs(yval)) and abs(yval) < (global.roomSizeY - abs(xval)) {
	    inside = 1;
	}

	with obj_Soul_Parent {
	    if distance_to_point(potx,poty) > 100 {
	        away = 1;
	    } else {
	        away = 0;
	    }
	}

	if distance_to_point(potx, poty) > 100 {
	    port = 1;
	} else {
	    port = 0;
	}

	if inside = 1 || away = 0 || port = 0 {
	    scr_Proj_Teleport();
	} else {
	    x = potx;
	    y = poty;
	}



}
