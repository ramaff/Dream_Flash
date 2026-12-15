function scr_Light_Follow_Soul_AI() {
	var ran = irandom(100);

    var minmovedir = 0
    
	if ran > 88  and distance_to_object(obj_Soul_Parent) > 150 {
		minmovedir = point_direction(x,y,obj_Soul_Parent.x, obj_Soul_Parent.y);
	}
	if place_meeting(x,y,obj_The_Border) {
		minmovedir = point_direction(x + lengthdir_x(320 + smovementspeed * 2, minmovedir),y + lengthdir_y(320 + smovementspeed * 2, minmovedir),obj_Soul_Parent.x, obj_Soul_Parent.y);
	}

	x += lengthdir_x(smovementspeed, minmovedir);
	y += lengthdir_y(smovementspeed, minmovedir);

	scr_U04();
}
