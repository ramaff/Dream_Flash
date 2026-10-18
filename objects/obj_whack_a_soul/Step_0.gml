/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.4, 1, 0);

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = choose(1, 3);
	
    if active_attack = 1 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(1, 50, 1, 120, 30, 90);
		
		// Can set up the initial pattern direction
		// patternDirection = scr_Soul_Point();
		// patternDirection = random(360;
    }
	// Hop leap attack setup example
	if active_attack = 2 {
		// 
		scr_Boss_Attack_Time_Setup_v2(3, 30, 10, 120, 30, 10);
		pattern_direction = scr_Soul_Point() - 30;
    }
	// Minion Spawn Example
	if active_attack = 3 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(1, 110, 1, 120, 30, 30);
		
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
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 1);
		
		attack_stats.bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 360)
		attack_stats.bullet_type = "obj_decreasing_homing_spike_trail"
		attack_stats.bullet_count = 1;
		attack_stats.bullet_speed = 40;
		attack_stats.homing_speed = 15;
		attack_stats.bullet_life_span = 40;
		
		scr_boss_shoot_v2();
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
	}
	
	if active_attack = 2 {
	
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 0.5);
		
		attack_stats.bullet_direction = scr_Boss_Bullet_Direction_Formula(pattern_direction, 10)
		attack_stats.bullet_type = "obj_normal_mallet_bullet"
		attack_stats.bullet_sprite = "spr_Hammer_Bullet"
		attack_stats.bullet_count = 1;
		attack_stats.bullet_speed = bossbulletspeed * (1.2 + random(0.8));
		
		attack_stats.bullet_lob_time = 120 - (20 * pattern_count);
		attack_stats.bullet_life_span = attack_stats.bullet_lob_time + 2;
		
		scr_boss_shoot_v2();
		
		pattern_direction += 30;
	
	}
	
	if active_attack = 3 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 1);
		
		attack_stats.bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 360)
		attack_stats.bullet_type = "obj_hammer_hole"
		attack_stats.bullet_sprite = "spr_whack_a_soul_hole_open_up"
		attack_stats.bullet_count = 3;
		attack_stats.bullet_speed = bossbulletspeed;
		attack_stats.bullet_life_span = 240;
		//attack_stats.bullet_speed = 0;
		
		scr_boss_shoot_v2();
	
		// If you gotta change the pattern aim direction
	    // pattern_direction += 0;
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
if active_attack = 1 || active_attack = 3 {
	var _hold_frame = 4;
	scr_Force_Hold_Frame(_hold_frame, 40)
	scr_Boss_Attack_Sprite_v2(spr_whack_a_soul_up_and_down, _hold_frame, 4, 4, 40);
	if image_index = 5 {
		var _new_pos = scr_Boss_Teleport_v2_Return(-128, -1, 300)
		x = _new_pos[0]
		y = _new_pos[1]
	}
	if image_index >= _hold_frame and image_index <= _hold_frame + 1 {
		scr_Boss_Wobble("Horizontal", 2, 0.4, 0)	
	}
	if active_attack_duration = 1 {
		active_attack = 2;
			
		scr_Boss_Attack_Time_Setup_v2(3, 80, 20, 120, 30, 10);
		pattern_direction = scr_Soul_Point() - 30;
	}
} else if active_attack = 2 {
	var _hold_frame = 1;
	scr_Boss_Attack_Sprite_v2(spr_whack_a_soul_shoot, _hold_frame, 2, 2, 20);
	if image_index = _hold_frame {
		scr_Boss_Wobble("Horizontal", 2, 0.4, 0)	
	}
} else {
	sprite_index = spr_whack_a_soul;
}

// So that the boss hurts soul on collision
// Smaller than the actual boss hitbox
scr_Boss_Soul_Hitbox(sprite_index);
