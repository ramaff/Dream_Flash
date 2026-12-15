function scr_Light_Follow_Boss_AI_Melee() {
	var ran = irandom(100);

	if instance_exists(obj_Boss_Parent) {
		speed = 0;
		if instance_exists(instance_nearest(x,y,obj_Boss_Parent)) {
		    if distance_to_object(obj_Boss_Parent) > 60 {
				var minmovedir = point_direction(x,y,instance_nearest(x,y,obj_Boss_Parent).x, instance_nearest(x,y,obj_Boss_Parent).y);
				x += lengthdir_x(smovementspeed, minmovedir);
				y += lengthdir_y(smovementspeed, minmovedir);
			} else {
		        var minmovedir = point_direction(x,y,instance_nearest(x,y,obj_Boss_Parent).x, instance_nearest(x,y,obj_Boss_Parent).y);
				x += lengthdir_x(smovementspeed / 10, minmovedir);
				y += lengthdir_y(smovementspeed / 10, minmovedir);
			}
		}
	} else {
		scr_Minion_Follow_Leader();
	}

	scr_U04();
}
