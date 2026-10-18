/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

// If boss is floating in air, can make it bob up and down:
scr_Boss_Height_Bob(30, 1, 0);

// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.4, 1, 0);

if active_attack = 2 {
	
	///////////////// Teleport Condition Checks ///////////////////////////////
	
	scr_Soul_Outside_Check()
	
	var _i = 0
	var _dir_off = 90
	var _clone_count = 4 
	if active_attack = 6 {
		_clone_count = 3	
	}
	if champ = 1 {
		_clone_count = 1;	
	}
	for(_i = 0; _i < _clone_count; _i++) {
		var _s_pos = shadow_positions[_i];
		var _clone = shadow_positions[_i].boss;
		
		if !instance_exists(_clone) {
			continue	
		}
		
		if _s_pos.ex > xx_center and _s_pos.ey > yy_center {
			edge_direction = 225
		}
		if _s_pos.ex <= xx_center and _s_pos.ey > yy_center {
			edge_direction = 135
		}
		if _s_pos.ex <= xx_center and _s_pos.ey <= yy_center {
			edge_direction = 45
		}
		if _s_pos.ex > xx_center and _s_pos.ey <= yy_center {
			edge_direction = 315
		}
		
		shadow_positions[_i].ex += lengthdir_x(bossmovespeed * 3.6, edge_direction)
		shadow_positions[_i].ey += lengthdir_y(bossmovespeed * 3.6, edge_direction)
		
		_s_pos = shadow_positions[_i];
	
		_clone.x = lerp(_clone.x, _s_pos.ex, 0.1)
		_clone.y = lerp(_clone.y, _s_pos.ey, 0.1)
		
		shadow_positions[_i].dir = edge_direction;
		
		if (active_attack_delay - _i) mod 3 = 0 {
			var _xx = _clone.x - x;
			var _yy = _clone.y - y;
			scr_Particle_Burst(obj_Fire_Part, spr_Soul_Big_Bit, c_black, c_black, 1, 2 + random(4), random(360), 0, 120, 0.4 + random(0.2), 20 + random(20), false, _xx, _yy)	
		}
		
	}
	
	//x = shadow_positions[0].xx;
	//y = shadow_positions[0].yy;
	
	direction = shadow_positions[0].dir
	speed = 0.1;
	
} else if active_attack != 0 {
	direction = scr_Soul_Point();
	speed = bossmovespeed * 0.05
} else {
	direction = scr_Soul_Point();
	speed = bossmovespeed
}

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = choose(1, 1, 2);
	if champ = 1 {
		active_attack = choose(5, 2);	
	}
	if champ = 2 {
		active_attack = choose(6, 2);
	}
	if currentphase == 2 {
		active_attack = 3;	
		if champ = 2 {
			active_attack = 4;	
		}
	}
	
	//active_attack = 2;
	
	// Rapid Throws
    if active_attack = 1 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(4, 50, 20, 120, 30, -20);
		
		// Can set up the initial pattern direction
		pattern_direction = 180;
    }
	// Shadow Clone Jitsu
    if active_attack = 2 {
		// Setup how many attacks per boss move, delay, etc
		var _a_space = 110
		var _a_amount = 6
		if champ = 1 {
			_a_space = 60
			_a_amount = 9
		}
		scr_Boss_Attack_Time_Setup_v2(_a_amount, 50, _a_space, 120, 30, -10);
		
		if champ != 1 {
			var _i = 0;
			var _ids = []
			for (_i = 0; _i < 3; _i++) {
				scr_Default_Attack_Settings();
				minion_count = 1;
				minion_type = obj_ninja_spirit_shadow_clone
				minion_health = bossmaxhealth / 15;
				_ids = scr_Minion_Spawn();
				shadow_clone[_i] = _ids[0]
			}
		
			shadow_positions = [
				{boss: id, ex: xx_center - room_half_size, ey: yy_center, dir: direction}, 
				{boss: shadow_clone[0], ex: xx_center + room_half_size, ey: yy_center, dir: direction}, 
				{boss: shadow_clone[1], ex: xx_center, ey: yy_center - room_half_size, dir: direction}, 
				{boss: shadow_clone[2], ex: xx_center, ey: yy_center + room_half_size, dir: direction}
			];
		}
	
    }
	// Smoke Bomb Throw Barrage
    if active_attack = 3 {
		// Setup how many attacks per boss move, delay, etc
		var _a_amount = 4
		if champ = 1 {
			_a_amount = 6
		}
		scr_Boss_Attack_Time_Setup_v2(_a_amount, 120, 20, 30, 30, 10);
		
		// Can set up the initial pattern direction
		pattern_direction = 180;
    }
	// Crazy Sword Slash
    if active_attack = 4 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(30, 160, 1, 30, 30, 10);
		
		scr_Boss_Dash_Setup_v2(scr_Soul_Point(), 0, bossmovespeed * 12)
		
		dash_direction = 270
		
		// Can set up the initial pattern direction
		pattern_direction = 180;
    }
	// Rapid Throws II
    if active_attack = 5 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(18, 50, 20, 120, 30, -10);
		
		// Can set up the initial pattern direction
		pattern_direction = 180;
    }
	// Shadow Clone Jitsu II
    if active_attack = 6 {
		// Setup how many attacks per boss move, delay, etc
		var _a_space = 50
		var _a_amount = 4
		scr_Boss_Attack_Time_Setup_v2(_a_amount, 120, _a_space, 30, 30, -80);
	
    }
}

if active_attack = 6 {

	var _clone_count = 3
	var _i = 0
	for(_i = 0; _i < _clone_count; _i++) {
		var _clone = shadow_positions[_i].boss;
		if instance_exists(_clone) {
			if active_attack_delay mod 3 = 0 and active_attack_delay <= 20 and active_attack_duration > 0 {
				var _xx = _clone.x - x;
				var _yy = _clone.y - y;
				scr_Particle_Burst(obj_Fire_Part, spr_Soul_Big_Bit, c_black, c_black, 1, 2 + random(4), random(360), 0, 160, 0.4 + random(0.2), 40 + random(20), false, _xx, _yy)	
			}
		}
	}

}
	

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Pattern Code
//////////////////////////////////////////////////////////////////////////////////////////    

scr_Default_Attack_Settings();

bullet_sprite = spr_Boss_Ninja_Star;

// If its time to attack, attack
if active_attack_delay <= 0 and pattern_cooldown <= 0 and pattern_count > 0 {
   
    if active_attack = 1 {
		scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.1);
		
		bullet_direction = pattern_direction
		bullet_speed = bossbulletspeed * 1.75;
		
		bullet_count = 2;
		bullet_spread = 60;
		
		scr_Boss_Shoot();
		
		bullet_type = obj_Hatred_Seeking_Bullet;
		bullet_speed = bossbulletspeed * 2;
		
		bullet_lifespan = 300;
			
		bullet_count = 1;
		bullet_spread = 0;
			
		bullet_part = 1;
		bullet_part_sprite = spr_Ninja_Bullet_Part;
		bullet_part_area = 0;
		bullet_part_life = 45;
		bullet_part_frequency = 15;
		bullet_part_color1 = make_color_rgb(255,0,43);
		bullet_part_color2 = bullet_part_color1;
		
		scr_Boss_Shoot();
		
		pattern_direction += 90;
	
		// If you gotta change the pattern aim direction
	    // bossPatternDirection += 0;
	}
	
	if active_attack = 2 {
		scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.1);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 15)
		bullet_speed = bossbulletspeed * 2;
		
		bullet_count = 2;
		bullet_spread = 15;
		
		if champ = 1 {
			bullet_count = 5
			bullet_spread = 20
		} 
		if champ = 2 {
			//bullet_count = 2
			bullet_speed = bossbulletspeed * 1.8;
		}
		
		scr_Boss_Shoot();
		
		bullet_count = 1;
		
		if champ != 1 {
			
			var _i = 1
			repeat(3) {
				
				var _clone = shadow_positions[_i].boss
				if instance_exists(_clone) {
				
					boss_xoffset = _clone.x - x;
					boss_yoffset = _clone.y - y
					bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(boss_xoffset + x, boss_yoffset + y), 5)
				
					if champ = 2 {
						bullet_direction -= 12.5;	
					}
		
					scr_Boss_Shoot();
				}
		
				_i++;
			}
		}
		
		if champ = 2 {
			
			bullet_speed = bossbulletspeed * 1.2;
			
			var _i = 0
			repeat(4) {
				
				var _clone = shadow_positions[_i].boss
				if instance_exists(_clone) {
				
					boss_xoffset = _clone.x - x;
					boss_yoffset = _clone.y - y
					bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(boss_xoffset + x, boss_yoffset + y), 5)
		
					bullet_direction += 12.5;
					
					if _i = 0 {
						bullet_count = 2;
						bullet_spread = 15;
					} else {
						bullet_count = 1;	
					}
		
					scr_Boss_Shoot();
				}
		
				_i++;
			}
		}
	}
	
	if active_attack = 3 {
		
		if pattern_count = pattern_count_max {
			pattern_direction = scr_Soul_Point()	
		}
		
		scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.3);
		
		bullet_speed = bossbulletspeed * 2.25;
	    bullet_direction = pattern_direction;
		
		if champ != 1 {
	        bullet_spread = 20;
	        bullet_count = 8 - pattern_count
		} else {
			var _spread_factor = (pattern_count_max - pattern_count)
			bullet_spread = 10 + (_spread_factor * 20);
	        bullet_count = 2;
		
	        scr_Boss_Shoot();
		 
			bullet_spread = 30 + (_spread_factor * 20);
		
			scr_Boss_Shoot();
		
			bullet_spread = 50 + (_spread_factor * 20);
		}
		
		scr_Boss_Shoot()
		
		if champ != 1 {
			pattern_direction = scr_Angle_Converge(pattern_direction, scr_Soul_Point(), 30)
		}
    }
	
	if active_attack = 4 {
		scr_Boss_Dash_Movement_v2(5,5);
		
		speed = dash_speed;
        direction = dash_direction;	
		
		if pattern_count mod 3 = 0 {
			scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.2);
			
			bullet_speed = bossbulletspeed * (1.9 + (pattern_count * 0.05));
			bullet_direction = dash_direction;
			bullet_spread = 90 + (7.5 * pattern_count);
			bullet_count = 2;
			
			scr_Boss_Shoot();
		}
		
	}
	
	if active_attack = 5 {
		scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.1);
		
		bullet_direction = pattern_direction
		bullet_speed = bossbulletspeed * 2.75;
		
		bullet_count = 4;
		bullet_spread = 90;
		
		scr_Boss_Shoot();
		
		if pattern_count mod 3 = 2 {
			bullet_type = obj_Hatred_Seeking_Bullet;
			bullet_speed = bossbulletspeed * 2;
		
			bullet_lifespan = 300;
			
			bullet_count = 1;
			bullet_spread = 0;
			
			bullet_part = 1;
			bullet_part_sprite = spr_Ninja_Bullet_Part;
			bullet_part_area = 0;
			bullet_part_life = 45;
			bullet_part_frequency = 15;
			bullet_part_color1 = make_color_rgb(255,0,43);
			bullet_part_color2 = bullet_part_color1;
		
			scr_Boss_Shoot();
			
			pattern_direction += 90;
		}
	}
	
	if active_attack = 6 {
		scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.1);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 15)
		bullet_speed = bossbulletspeed * 2;
		bullet_count = 3
		bullet_spread = 15
		
		scr_Boss_Shoot();
		
		if instance_exists(shadow_positions[1].boss) {
			boss_xoffset = shadow_positions[1].boss.x - x;
			boss_yoffset = shadow_positions[1].boss.y - y
			bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(boss_xoffset + x, boss_yoffset + y), 15)
		
			scr_Boss_Shoot();
		}
		
		if instance_exists(shadow_positions[2].boss) {
			boss_xoffset = shadow_positions[2].boss.x - x;
			boss_yoffset = shadow_positions[2].boss.y - y
			bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(boss_xoffset + x, boss_yoffset + y), 15)
		
			scr_Boss_Shoot();
		}
	}
	
	// Maybe I should put this into a script
    pattern_count -= 1;
    pattern_cooldown += pattern_cooldown_max;
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Post
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_duration <= 0 { 
	if active_attack = 2 || active_attack = 6 {
		var _i = 0;
		var _clone_count = 4;
		if active_attack = 6 {
			_clone_count = 3;
		}
		for(_i = 0; _i < _clone_count; _i++) {
			var _clone = shadow_positions[_i].boss
			if _clone != id and instance_exists(_clone) {
				instance_destroy(_clone)	
			}
		}
	}
    active_attack = 0;
}

/// Boss Sprite Code

// Go back to normal default size
if active_attack = 2 {
	scr_Boss_Size_Lerp_Dir(0.15, true);
} else {
	scr_Boss_Size_Lerp_Dir(0.15, false);
}

// Handles boss attack sprite animation
if active_attack = 1 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_single_throw, _hold_frame, 2, 3, 20);
} else if active_attack = 2 {
	var _hold_frame = 2;
	if champ != 1 {
		scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_shuffle_throw, _hold_frame, 3, 13, 20, 10);
	} else {
		scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_shuffle_throw, _hold_frame, 3, 8, 20, 10);	
	}
} else if active_attack = 3 || active_attack = 6 {
	if active_attack_delay > 20 {
		scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_smoke_cloud, -1, 3, 100, 20, 0);
		if image_index >= 4 and image_index < 8 {
			image_speed = 2;
		} else {
			image_speed = 1;	
		}
		if image_index = 7.2 {
			if active_attack != 6 {
				scr_Boss_Teleport_From_Boss(330, -64)
			} else {
				
				var _i = 0;
				var _ids = []
				for (_i = 0; _i < 2; _i++) {
					scr_Default_Attack_Settings();
					minion_count = 1;
					minion_type = obj_ninja_spirit_shadow_clone
					minion_health = bossmaxhealth / 15;
					_ids = scr_Minion_Spawn();
					shadow_positions[_i + 1].boss = _ids[0]
				}
				shadow_positions[0].boss = id;
		
				for(_i = 0; _i < 3; _i++) {
					var _pos = scr_Boss_Teleport_v2_Return(-256)
					var _clone = shadow_positions[_i].boss;
			
					_clone.x = _pos[0];
					_clone.y = _pos[1];
			        _clone.ex = _pos[0];
			        _clone.ey = _pos[1];
					_clone.dir = direction;
				}
	
				direction = shadow_positions[0].dir
				
				image_alpha = 0
			}
		}
	} else {
		image_alpha = 1
		var _hold_frame = 2;
		if active_attack != 6 {
			scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_throw_barrage, _hold_frame, 3, 5, 30, 0);
		} else {
			if image_index >= 2 and image_index < 3 {
				image_speed = 0.5	
			} else {
				image_speed = 1	
			}
			scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_single_throw, _hold_frame, 2, 5, 20);
		}
	}
} else if active_attack = 4 {
	if active_attack_delay > 70 {
		scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_smoke_cloud, -1, 3, 100, 20, 0);
		if image_index >= 4 and image_index < 8 {
			image_speed = 2;
		} else {
			image_speed = 1;	
		}
		if image_index = 7.2 {
			y = obj_Soul_Parent.y - 210;
			x = obj_Soul_Parent.x;
		}
	} else {
		var _hold_frame = 7;
		scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_sword_death_slash, _hold_frame, 8, 10, 40, 0);
	}
} else if active_attack = 5 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_ninja_spirit_v2_throw_barrage, _hold_frame, 3, 5, 30, 0);
} else {
	sprite_index = spr_ninja_spirit_v2
}

if active_attack != 2 || active_attack_delay <= 0 {
	// So that the boss hurts soul on collision
	// Smaller than the actual boss hitbox
	scr_Boss_Soul_Hitbox(sprite_index);
}