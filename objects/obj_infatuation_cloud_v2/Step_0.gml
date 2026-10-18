/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

// If boss is floating in air, can make it bob up and down:

var _min_height = 60;
if champ = 1 {
	_min_height = 60;
	if currentphase = 2 {
		_min_height = 60;	
	}
}
if boss_height < _min_height {
	boss_height = _min_height;	
}
	
if currentphase = 2 and champ = 1 {
	scr_Boss_Height_Bob(160, 2, 0);
} else if active_attack > 0 and active_attack_delay <= 0 {
	scr_Boss_Height_Bob(60, 0.5, 0);
} else {
	scr_Boss_Height_Bob(30, 1, 0);
}


// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.15, 1, 0);

if currentphase = 2 {
	if active_attack_delay < 0 and active_attack = 9 {
		var _move_fac = 2.3
		speed = scr_Converge(speed, bossmovespeed * _move_fac, 0.03)
	} else if active_attack_delay < 0 and active_attack = 3 {
		var _move_fac = 6.5
		speed = scr_Converge(speed, bossmovespeed * _move_fac, 0.015)
		
		if point_distance(x, y, room_width / 2, room_height / 2) > (global.roomSizeX / 2) {
			cry_dir = point_direction(x, y, room_width / 2, room_height / 2) - 30 + random(60);
		}
		
		direction = scr_Angle_Converge(direction, cry_dir, 3)
	} else if active_attack_delay < 0 and active_attack = 6 {
		var _move_fac = 7.5
		speed = scr_Converge(speed, bossmovespeed * _move_fac, 0.015)
		
		if point_distance(x, y, room_width / 2, room_height / 2) > (global.roomSizeX / 2) {
			cry_dir = point_direction(x, y, room_width / 2, obj_Soul_Parent.perY) - 30 + random(60);
		} else {
			direction = scr_Keep_Horizontal(direction, 6)
		}
		
		direction = scr_Angle_Converge(direction, cry_dir, 3)
	} else {
		direction = scr_Angle_Converge(direction, scr_Soul_Point(), 3)
		speed = lerp(speed, bossmovespeed * 0.5, 0.1)
	}
	
} else {
	direction = scr_Soul_Point()
	speed = bossmovespeed * 1;
	if active_attack != 0 {
		speed = bossmovespeed * 0.2;
	}
}

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = choose(1, 2);
	if currentphase = 2 {
		active_attack = 3;	
	}
	if champ = 1 {
		active_attack = choose(4, 5);
		if currentphase = 2 {
			active_attack = 6;
		}	
	}
	if champ = 2 {
		active_attack = choose(7, 8);
		if currentphase = 2 {
			active_attack = 9;
		}	
	}
	
    if active_attack = 1 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(20, 50, 10, 120, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30) - 100
    }
	
	if active_attack = 2 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(16, 50, 12, 240, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = random(360);
    }
	
	if active_attack = 3 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(30, 50, 20, 120, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point() + 180, 30)
		direction = pattern_direction + 180;
    }
	
	if active_attack = 4 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(55, 50, 5, 150, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = random(360);
    }
	
	if active_attack = 5 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(18, 50, 10, 180, 30, 10);
		
		top_rain_start_x = (room_width / 2) - (field_width / 2) - (field_width / 10) - 100 + random(200)
		
		// Can set up the initial pattern direction
		//pattern_direction = 255 + random(30);
    }
	
	if active_attack = 6 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(60, 50, 10, 120, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point() + 180, 30)
		direction = pattern_direction + 180;
    }
	
	if active_attack = 7 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(63, 50, 8, 150, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = random(360);
    }
	
	if active_attack = 8 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(10, 50, 30, 175, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30) - 100
    }
	
	if active_attack = 9 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(56, 50, 15, 90, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point() + 180, 30)
		direction = pattern_direction + 180;
		direction += max(0, 30 - sqrt(scr_Soul_Distance()));
    }
	
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Pattern Code
//////////////////////////////////////////////////////////////////////////////////////////    

scr_Default_Attack_Settings();

bullet_type = obj_Rain_Drop_Bullet;
bullet_sprite = spr_Tear_Drop_Bullet;
bullet_speed = bossbulletspeed * (1.5 + random(0.75));
bullet_power = bosspower;

// If its time to attack, attack
if active_attack_delay <= 0 and pattern_cooldown <= 0 and pattern_count > 0 {
   
    if active_attack = 1 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_type = obj_Lob_Heart_Spawn_Bullet;
		//bullet_type = obj_Lob_Home_Bullet;
		bullet_sprite = spr_Blood_Tear;
		bullet_size = 1.2;
		bullet_lifespan = 60 + random(30);
		
		if pattern_count mod 3 == 1 {
			boss_xoffset = 30;
			boss_yoffset = -40;
			bullet_size = 1;
		}
		if pattern_count mod 3 == 2 {
			boss_xoffset = -30;
			boss_yoffset = -40;
			bullet_size = 1;
		}
		
		bullet_speed = bossbulletspeed * (1.75 + random(0.75));
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 10)
		pattern_direction += 12;
		
		bullet_bounce_speed = 3 + random(2);
		
		bullet_lob_time = bullet_lifespan - 2;
		
		scr_Boss_Shoot();
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 2 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_type = obj_Rebound_Bullet;
		bullet_lifespan = 240 + (pattern_count * 20) + random(120);
		bullet_speed = (1 + (900 / bullet_lifespan)) * bossbulletspeed;
		bullet_count = 4;
		bullet_spread = 90;
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 30)
		
		pattern_direction += 6;
		
		scr_Boss_Shoot();
	}
	
	if active_attack = 3 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_size = 1.2;
		bullet_lifespan = 90 + random(30);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 45)
		pattern_direction = direction + 180;
		
		bullet_speed = bossbulletspeed * (1.2 + random(0.25));
		
		scr_Boss_Shoot();
		
		bullet_speed = bullet_speed * 1.3;
		
		boss_xoffset = 30;
		boss_yoffset = 40;
		bullet_size = 1;
		
		bullet_type = obj_Very_Wide_Wiggle_Bullet;
		
		scr_Boss_Shoot();
		
		boss_xoffset = -30;
		boss_yoffset = 40;
		
		bullet_type = obj_Very_Wide_Wiggle_Bullet_Alt;
		
		scr_Boss_Shoot();
		
		speed += ((bossmovespeed * 6.5) - speed) / 15
		//direction = pattern_direction + 180;
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 4 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_type = obj_Lob_Direction_Bullet;
		
		bullet_count = 2;
		bullet_spread = 180;
		
		bullet_lifespan = 60 + random(15) + (1 * (pattern_count_max - pattern_count));
		bullet_speed = bossbulletspeed * (1 + ((pattern_count_max - pattern_count) / 20) + random(0.35));
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 10)
		pattern_direction += 15;
		
		bullet_bounce_speed = 3 + random(2);
		bullet_lob_time = bullet_lifespan - 2;
		
		scr_Boss_Shoot();
	}
	
	if active_attack = 5 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_part = 2;
		bullet_part_sprite = spr_Bullet_Tear_Part;
		bullet_part_area = 25;
		bullet_part_life = 20;
		bullet_part_color1 = make_color_rgb(0,106,255);
		bullet_part_color2 = c_white;
		
		bullet_type = obj_Rain_Drop_Bullet
		
		boss_yoffset = (room_height / 2) - (field_width / 2) - 300 - y
		boss_xoffset = top_rain_start_x - x - 50 + random(100);
		
		bullet_direction = 270
		bullet_speed = bossbulletspeed * (1.5 + random(1.25));
		bullet_power = bosspower;
		bullet_lifespan = 360;
		
		repeat(6) {
			
			boss_xoffset += field_width / 5;
			
			scr_Boss_Shoot();
		}
		
		
		/*
		bullet_count = 6;
		bullet_spread = 36;
		bullet_direction = pattern_direction;
		
		bullet_lifespan = 450 + random(30);
		bullet_speed = bossbulletspeed * (0.5 + random(0.25));
	
		bullet_bounce_speed = 5 + ((pattern_count_max - pattern_count) / 5) + random(2);
		bullet_lob_time = bullet_lifespan - 2;*/
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 6 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_type = obj_Lob_Direction_Bullet;
		
		bullet_lifespan = 90 + random(30);
		
		bullet_bounce_speed = 4 + random(2);
		bullet_lob_time = bullet_lifespan - 12;
		bullet_bounce_Y = bullet_bounce_speed * 10;
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 45)
		pattern_direction = direction + 180;
		//bullet_direction = scr_Angle_Converge(bullet_direction, 90, 45)
		
		//bullet_direction = scr_Boss_Bullet_Direction_Formula(270, 30)
		bullet_speed = bossbulletspeed * (0.75 + random(0.25));
		
		scr_Boss_Shoot();
		
		boss_xoffset = 30;
		boss_yoffset = 40;
		bullet_size = 1;
		
		scr_Boss_Shoot();
		
		boss_xoffset = -30;
		boss_yoffset = 40;
		
		scr_Boss_Shoot();
		
		speed += ((bossmovespeed * 7) - speed) / 15
	}
	
	if active_attack = 99 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_type = obj_Lob_Home_Bullet;
		bullet_sprite = spr_Blood_Tear;
		
		bullet_speed = bossbulletspeed * (1.75 + random(0.75));
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 45)
		bullet_direction += scr_Wave(-135, 135, 2, 0)
		
		bullet_bounce_speed = 1 + random(1);
		
		bullet_lob_time = bullet_lifespan - 2;
		
		scr_Boss_Shoot();
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 7 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_count = 3;
		bullet_spread = 120;
		
		bullet_speed = bossbulletspeed * 1.3
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 1)
		pattern_direction += 13;
		if pattern_count mod 21 < 7 {
			pattern_direction -= 26;
		}
		
		scr_Boss_Shoot();
	}
	
	if active_attack = 8 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.3);
		
		bullet_type = obj_Zig_Zag_Seeker_Bullet;
		bullet_sprite = spr_Yellow_Heart_Bullet
		bullet_speed = bossbulletspeed * (1.2 + random(0.6))
		bullet_lifespan = 300 + random(60);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 270)
		
		scr_Boss_Shoot();
	}
	
	if active_attack = 9 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.15);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 45)
		pattern_direction = direction + 180;
		
		bullet_speed = bossbulletspeed * 0.9;
		
		bullet_type = obj_Zig_Zag_Bullet;
		bullet_sprite = spr_Lightning_Bullet;
		
		if pattern_count mod 16 = 0 {
			bullet_speed = bossbulletspeed * 1.95;
			bullet_count = 13;
			bullet_spread = 23;
			speed += ((bossmovespeed * 5.5) - speed);
			direction = scr_Soul_Point() + max(0, 45 - sqrt(scr_Soul_Distance()))
		} else if pattern_count mod 16 = 8 {
			bullet_speed = bossbulletspeed * 1.95;
			bullet_count = 13;
			bullet_spread = 23;
			speed += ((bossmovespeed * 5.5) - speed);
			direction = scr_Soul_Point() - max(0, 45 - sqrt(scr_Soul_Distance()))
		} else {
			bullet_type = obj_Rain_Drop_Bullet;
			bullet_sprite = spr_Tear_Drop_Bullet;
		}
		
		scr_Boss_Shoot();
		
	}
	
	// Maybe I should put this into a script
    pattern_count -= 1;
    pattern_cooldown += pattern_cooldown_max;
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Post
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_duration <= 0 { 
    active_attack = 0;
}

/// Boss Sprite Code

// Go back to normal default size
scr_Boss_Size_Lerp(0.15);

// Handles boss attack sprite animation
if active_attack = 1 || active_attack = 2 || active_attack = 4 || active_attack = 5 || active_attack = 7 || active_attack = 8 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_infatuation_cloud_v2_cry, _hold_frame, 3, 3, 10);
	if image_index = _hold_frame {
		scr_Boss_Wobble("Horizontal", 2, 0.4, 0)
	}
} else if active_attack = 3 || active_attack = 6 || active_attack = 9 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_infatuation_cloud_v2_p2_cry, _hold_frame, 3, 3, 10);
	if image_index = _hold_frame {
		scr_Boss_Wobble("Horizontal", 2, 0.4, 0)
	}
} else {
	if currentphase = 1 {
		sprite_index = spr_infatuation_cloud_v2;
	}
	if currentphase = 2 {
		scr_Boss_Phase_Transition_Animation(2, spr_infatuation_cloud_v2_phase_transition, spr_infatuation_cloud_v2_p2, 3)
	}
}

// So that the boss hurts soul on collision
// Smaller than the actual boss hitbox
scr_Boss_Soul_Hitbox(sprite_index);
