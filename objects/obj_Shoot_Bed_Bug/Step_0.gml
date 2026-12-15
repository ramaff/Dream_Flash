scr_Boss_Status_Step();
scr_Boss_Attack_Step();

///

if bossActiveAttackDelay[1] <= 0 and bossActiveAttackCooldown[1] <= 0 and bossActiveAttackDuration[1] <= 0 {
    bossActiveAttack[1] = choose(1,2);
	
	state = states.normal;
	
    if bossActiveAttack[1] = 1 {
		image_index = 0;
		
		jumpDirection = JUMP_SIDE.UP;
		jumpHeight = 0;
		
		bossActiveAttackDelay[1] = 0;
		
        scr_Boss_Dash_Setup();
        bossPatternCount = 30 + irandom(15);
        bossPatternCountMax = bossPatternCount;
        bossPatternCooldown = 10;
        bossPatternCooldownMax = 1;
		
		var bossdirection = scr_Soul_Point() - 45 + random(90);
        bossDashDirection = bossdirection;
		
		scr_Hop_Distance_Calc(4.5 * bossmovespeed);
		
		bossDashSpeed = 0;
		state = states.jumping;
		
		bossActiveAttackDuration[1] = 10 + bossattackspeed * bossPatternCooldownMax * bossPatternCount;
        bossActiveAttackCooldown[1] = 30 + random(45);
    }
	
}

/// Active Attack Pattern Code


if bossActiveAttackDelay[1] <= 0 and bossPatternCooldown <= 0 and bossPatternCount > 0 {
        
	scr_Default_Attack_Settings();
    bullet_type = obj_Basic_Bullet;
    bullet_sprite = spr_Glowy_Purple_Shot;
    bullet_speed = bossbulletspeed * (1 + random(0.25));
    bullet_power = bosspower;
    bullet_direction = (-10 + random(20)) / bossaccuracy;
    bullet_lifespan = 600;
    bullet_size = 1;
    bullet_count = 1;
    bullet_spread = 0;
    bullet_image_speed = 0.2;
    boss_radius = 0;
	
	if bossActiveAttack[1] = 1 {
        scr_Boss_Dash_Movement(6,2);
		
		speed = bossDashSpeed;
        direction = bossDashDirection;
		
		
		if bossPatternCount = 1 /*bossPatternCountMax / 2 */ {
			scr_Boss_Stretch(STRETCH_SIDE.HORIZONTAL, 0.5);
			
			bullet_count = 3;
			bullet_spread = 30;
			bullet_type = obj_Accel_Accel_Bullet
			bullet_sprite = spr_Glowy_Blue_Spike_Bullet;
			bullet_lifespan = 300;
			
			bullet_part = 2;
			bullet_part_sprite = spr_Glowy_Blue_Spike_Part;
			bullet_part_area = 5;
			bullet_part_life = 20;
			bullet_part_color1 = make_color_rgb(0,106,255);
			bullet_part_color2 = c_white;
		
			scr_Soul_Shoot();
		}
		
		
		if bossPatternCount < 1 {
			state = states.normal;
		}
		
		scr_Jump_Movement(3);
		
		bossPatternCount -= 1;
        bossPatternCooldown += bossPatternCooldownMax;
    }
	
}

/// Active Attack Post

scr_Boss_Size_Lerp(0.15);

if state = states.jumping {
	//if jumpHeight > 10 {
	sprite_index = spr_Small_Bed_Bug_Hop;
	if image_index >= 3 and bossActiveAttackDuration[1] > 10 {
		image_index = 3;	
	}
	//} else {
}
/*
if jumpDirection = JUMP_SIDE.DOWN and jumpHeight <= 10 {
		state = states.normal;
		//image_index = 0;
		//image_speed = 0;
		sprite_index = spr_Crawler_Minion_Hop;
	}
	*/
if jumpDirection = JUMP_SIDE.DOWN and jumpHeight <= 10 {
		state = states.normal;
		//image_index = 0;
		//image_speed = 0;
		sprite_index = spr_Small_Bed_Bug;
	}
if state = states.normal {
	sprite_index = spr_Small_Bed_Bug;
	image_index = 0;
}

scr_Boss_Soul_Hitbox(sprite_index);
