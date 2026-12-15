/// @description  Boss Step Event

// Mandatory:
scr_Boss_Step(2);

//scr_Room_Loop_Everywhere(128)

// If boss is floating in air, can make it bob up and down:
scr_Boss_Height_Bob(30, 1, 0);

// Make boss shape wobble:
scr_Boss_Wobble("Horizontal", 0.4, 1, 0);

var _dist = scr_Soul_Distance()

if _dist < 300 {
	direction = scr_Soul_Point() - 180 + scr_Wave(-90, 90, 4, 0);
	//direction = scr_Soul_Point() - 180 + scr_Wave(-(_dist/2), (_dist/2), 4, 0);
} else {
	direction = scr_Soul_Point() + scr_Wave(-90, 90, 4, 0);
	//direction = scr_Soul_Point() + scr_Wave(-180, 180, 4, 0);
}

speed = bossmovespeed * 0.6

//////////////////////////////////////////////////////////////////////////////////////////
/////////////// Active Attack Prep
//////////////////////////////////////////////////////////////////////////////////////////

if active_attack_delay <= 0 and active_attack_cooldown <= 0 and active_attack_duration <= 0 {
    
	// Pick a random attack to do
	active_attack = choose(1);
	
	if floor(champ) = 2 {
		active_attack = 2;	
	}
	
    if active_attack = 1 || active_attack = 2 {
		// Setup how many attacks per boss move, delay, etc
		scr_Boss_Attack_Time_Setup_v2(1, 50, 1, 150, 60, 40);
		
		// Can set up the initial pattern direction
		// patternDirection = scr_Soul_Point();
		// patternDirection = random(360;
    }
}

//////////////////////////////////////////////////////////////////////////////////////////
/// Active Attack Pattern Code
//////////////////////////////////////////////////////////////////////////////////////////    

scr_Default_Attack_Settings();

// If its time to attack, attack
if active_attack_delay <= 0 and pattern_cooldown <= 0 and pattern_count > 0 {
   
    if active_attack = 1 {
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 1);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30)
		
		bullet_sprite = spr_Glowy_Pink_Shot;
		bullet_speed = bossbulletspeed * 1.35;
        
        bullet_count = 16;
        bullet_spread = 360 / bullet_count;
        bullet_lifespan = 400;
        bullet_speed = bossbulletspeed;
		scr_Boss_Shoot();
		
		bullet_count = 6;
		bullet_speed += bossbulletspeed * 0.35;
		
        scr_Boss_Shoot();
	}
	
	if active_attack = 2 {
		
		scr_Boss_Stretch(STRETCH_SIDE.VERTICAL, 1);
		
		bullet_direction = scr_Boss_Bullet_Direction_Formula(scr_Soul_Point(), 30)
		bullet_size = 0.9;
	
		bullet_count = 1;

		bullet_speed = bossbulletspeed * (0.8 + random(0.125));
		bullet_sprite = spr_Big_Glowy_Purple_Shot;
		bullet_type = obj_Burst_Strike_Bullet;
		
		scr_Soul_Shoot();
	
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

if image_xscale > 0 {
	image_xscale = image_xscale * -1	
}
image_angle = 20;

// Handles boss attack sprite animation
if active_attack != 0 {
	var _hold_frame = 2;
	scr_Boss_Attack_Sprite_v2(spr_wisper_p2_v2_shoot, _hold_frame, 3, 3, 20);
	if image_index = _hold_frame {
		scr_Boss_Wobble("Horizontal", 2, 0.4, 0)	
	}
} else {
	sprite_index = spr_wisper_p2_v2;
}

// So that the boss hurts soul on collision
// Smaller than the actual boss hitbox
scr_Boss_Soul_Hitbox(sprite_index);
