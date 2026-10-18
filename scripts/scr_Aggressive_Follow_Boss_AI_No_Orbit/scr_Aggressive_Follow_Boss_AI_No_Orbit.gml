function scr_Aggressive_Follow_Boss_AI_No_Orbit() {
	if instance_exists(obj_Boss_Parent) {
		speed = 0;
		var nboss = instance_nearest(x,y,obj_Boss_Parent)
		if instance_exists(nboss) {
			speed = 0;
			direction = 0;
			var minmovedir = point_direction(x,y,nboss.x, nboss.y);
			var mamount = min(smovementspeed, point_distance(x,y,nboss.x, nboss.y));
			x += lengthdir_x(mamount, minmovedir);
			y += lengthdir_y(mamount, minmovedir);
		}
	} else {
		scr_Minion_Follow_Leader();
	}
}
