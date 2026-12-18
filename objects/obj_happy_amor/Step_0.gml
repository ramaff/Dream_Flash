/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.3, 1, 0);

if scr_wall_bounce_delay(jump_delay, undefined, undefined, y + boss_height) {
	jump_delay = 15
	dash_direction = direction;
}

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = 1;
	
	// Hop leap attack setup example
	if active_attack = 1 {
		// 
		scr_Boss_Attack_Time_Setup_v2(30, 30, 1, 0, 30, 10);
		
		scr_Boss_Jump_Setup_v2(0, 5 * bossmovespeed, x, y);
		
		dash_direction = scr_Soul_Point() - 90 + random(180);
    }
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Pattern Code
//////////////////////////////////////////////////////////////////////////////////////////    

scr_default_attack_settings_v2();

// If its time to attack, attack
if active_attack_delay <= 0 and pattern_cooldown <= 0 and pattern_count > 0 {
	
	if active_attack = 1 {
		scr_Boss_Dash_Movement_v2(4,2);
		
		speed = dash_speed;
        direction = dash_direction;
		
		scr_Jump_Movement_v2(4);	
		
		if pattern_count = 1 {
			scr_Boss_Stretch("Horizontal", 0.6)
			
			attack_stats.bullet_type = "obj_damage_pool_v2"
			attack_stats.bullet_sprite = "spr_damage_pool"
			attack_stats.bullet_blend = #ff0090
			attack_stats.bullet_depth = depth + 100;
			attack_stats.bullet_speed = 0;
			
			repeat(3) {
				attack_stats.bullet_count = 1;
				attack_stats.boss_xoffset = -25 + random(50);
				attack_stats.boss_yoffset = -25 + random(50);
				attack_stats.bullet_life_span = 120 + random(60);
				attack_stats.bullet_size = (0.3 + random(0.15));
	
				scr_boss_shoot_v2();
			}
			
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
    active_attack = 0;
}

/// Boss Sprite Code

// Go back to normal default size
scr_Boss_Size_Lerp(0.15);

// Handles boss attack sprite animation
if active_attack != 0 {
	var _hold_frame = 1;
	scr_Boss_Attack_Sprite_v2(spr_happy_amor_hop, _hold_frame, 2, 2, 20);
	scr_boss_attack_hold_wobble(_hold_frame)
} else {
	sprite_index = spr_happy_amor;
}

// So that the boss hurts soul on collision
// Smaller than the actual boss hitbox
scr_Boss_Soul_Hitbox(sprite_index);
