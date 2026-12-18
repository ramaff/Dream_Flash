attack_stats.bullet_type = "obj_damage_pool_v2"
attack_stats.bullet_sprite = "spr_damage_pool"
attack_stats.bullet_blend = #ff0090
attack_stats.bullet_depth = depth + 100;
attack_stats.bullet_speed = 0;
attack_stats.bullet_friction = 0
			
repeat(5) {
	attack_stats.bullet_count = 1;
	attack_stats.boss_xoffset = -60 + random(120);
	attack_stats.boss_yoffset = -60 + random(120);
	attack_stats.bullet_life_span = 180 + random(60);
	attack_stats.bullet_size = (0.5 + random(0.15));
	
	scr_boss_shoot_v2();
}