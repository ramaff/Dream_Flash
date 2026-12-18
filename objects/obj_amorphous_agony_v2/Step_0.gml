/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.6, 1, 0);

var _away_soul = scr_Soul_Point() + 120;

if active_attack = 0 {
	direction = scr_Angle_Converge(direction, _away_soul, 3)
	speed = lerp(speed, bossmovespeed * 0.5, 0.1);
} else if active_attack != 2 {
	direction = scr_Angle_Converge(direction, _away_soul, 3)
	speed = lerp(speed, bossmovespeed * 0.25, 0.05);	
}

if scr_wall_bounce_delay(jump_delay, 60, undefined, y + boss_height) {
	jump_delay = 15
	dash_direction = direction;
}

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = scr_boss_attack_choose([1, 2], [3])
	
    if active_attack = 1 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(1, 50, 1, 120, 30, 80);
		
		// Can set up the initial pattern direction
		// patternDirection = scr_Soul_Point();
		// patternDirection = random(360;
    }
	// Hop leap attack setup example
	if active_attack = 2 {
		// 
		scr_Boss_Attack_Time_Setup_v2(80, 30, 1, 30, 30, 30);
		
		scr_Boss_Jump_Setup_v2(0, 4 * bossmovespeed, x, y);
		max_dash_speed = 4 * bossmovespeed
		dash_direction = point_direction(x, y, room_width / 2, room_height / 2) - 90 + random(180)
		
		scr_boss_attack_repeat_set(3)
		//scr_Boss_Dash_Setup_v2(scr_Soul_Point(), 0, 7 * bossmovespeed);
    }
	// Dump
	if active_attack = 3 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(6, 50, 20, 120, 30, 40);
		
		// Can set up the initial pattern direction
		// patternDirection = scr_Soul_Point();
		// patternDirection = random(360;
    }
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Pattern Code
//////////////////////////////////////////////////////////////////////////////////////////    

scr_default_attack_settings_v2();

// If its time to attack, attack
if active_attack_delay <= 0 and pattern_cooldown <= 0 and pattern_count > 0 {
   
    if active_attack = 1 {
		scr_Boss_Stretch("Vertical", 1);
		
		attack_stats.bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30)
		attack_stats.bullet_sprite = "spr_purple_bullet_v2"
		attack_stats.bullet_count = 8;
		attack_stats.bullet_spread = 45;
		attack_stats.follow_bullets = 1;
		attack_stats.bullet_speed = bossbulletspeed * 2.1;
		
		attack_stats.bullet_type = "obj_wave_bullet_v2"
		attack_stats.wave_strength = 8;
		attack_stats.wave_time = 30;
		
		scr_boss_shoot_v2();
		
		attack_stats.follow_bullets = 0;
		attack_stats.bullet_speed = bossbulletspeed * 1.6;
		attack_stats.bullet_friction = -attack_stats.bullet_speed / 120;
		attack_stats.bullet_type = "obj_damage_pool_spew_v2"
		attack_stats.bullet_sprite = "spr_purple_bullet_v2"
		attack_stats.bullet_blend = #ff0090
		attack_stats.bullet_count = 4;
		attack_stats.bullet_spread = 90;
		
		scr_boss_shoot_v2();
	
		event_user(0)
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 2 {
		scr_Boss_Dash_Movement_v2(15,2);
		
		speed = dash_speed;
        direction = dash_direction;
		
		scr_Jump_Movement_v2(3);
		
		if pattern_count = 1 {
			scr_Boss_Stretch("Horizontal", 0.7);
			attack_stats.bullet_speed = bossbulletspeed * 2.1;
			attack_stats.bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30)
			attack_stats.bullet_sprite = "spr_purple_bullet_v2"
			attack_stats.bullet_count = 8;
			attack_stats.bullet_spread = 45;
		
			scr_boss_shoot_v2();
			
			event_user(0)
		}
	}
	
	if active_attack = 3 {
	
		scr_Boss_Stretch("Vertical", 0.7);
		minion_count = 1;
		minion_type = obj_happy_amor;
		minion_health = bossmaxhealth / 15;
		minion_dir = random(360);
		minion_speed = 1 + random(2);

		scr_Minion_Spawn();
	
	}
	
	// Maybe I should put this into a script
    pattern_count -= 1;
    pattern_cooldown += pattern_cooldown_max;
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Post
//////////////////////////////////////////////////////////////////////////////////////////


scr_boss_attack_end_check();

/// Boss Sprite Code

// Go back to normal default size
scr_Boss_Size_Lerp(0.15);

// Handles boss attack sprite animation
if active_attack = 1 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_amorphous_agony_v2_going_number_one, _hold_frame, 3, 4, 30);
	scr_boss_attack_hold_wobble(_hold_frame)
} else if active_attack = 2 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_amorphous_agony_v2_hop, _hold_frame, 4, 4, 60);
	scr_boss_attack_hold_wobble(_hold_frame)
} else if active_attack = 3 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_amorphous_agony_v2_dump, _hold_frame, 3, 6, 60);
	scr_boss_attack_hold_wobble(_hold_frame)
} else {
	sprite_index = spr_amorphous_agony_v2;
}

// So that the boss hurts soul on collision
// Smaller than the actual boss hitbox
scr_Boss_Soul_Hitbox(sprite_index);
