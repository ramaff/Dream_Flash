function scr_bullet_shoot_properties_v2(_bullet_stats = bullet_stats) {
	        
	image_blend = _bullet_stats.bullet_blend
	sprite_index = asset_get_index(_bullet_stats.bullet_sprite);
	_bullet_stats.bullet_size = _bullet_stats.bullet_size;
	_bullet_stats.bullet_size_max = _bullet_stats.bullet_size;
	image_xscale = _bullet_stats.bullet_size;
	image_yscale = _bullet_stats.bullet_size;
	image_alpha = _bullet_stats.bullet_alpha
	_bullet_stats.bullet_speed_max = _bullet_stats.bullet_speed;
	_bullet_stats.bullet_power_max = _bullet_stats.bullet_power;
	
	scr_E08_v2(_bullet_stats);
	
	if _bullet_stats.bullet_bounce_gravity = 0 {
		//_bullet_stats.bullet_bounce_gravity = 2 * _bullet_stats.bullet_bounce_speed / _bullet_stats.bullet_lob_time;
		_bullet_stats.bullet_bounce_gravity = 2 * (( _bullet_stats.bullet_bounce_speed / _bullet_stats.bullet_lob_time) + (_bullet_stats.bullet_bounce_height / (_bullet_stats.bullet_lob_time * _bullet_stats.bullet_lob_time)));
	}
			
	image_speed = _bullet_stats.bullet_image_speed;
	alarm[0] = _bullet_stats.bullet_life_span;
	if bullet_stats.bullet_fade = 1 {
		alarm[7] = _bullet_stats.bullet_life_span - 15;
	}
	if _bullet_stats.wave_time > 0 {
		alarm[1] = (_bullet_stats.wave_time / 2) - 1;
	}
	if global.gameParticles > 0 {
		if _bullet_stats.bullet_part > 0 {
			_bullet_stats.bullet_part_sprite = asset_get_index(_bullet_stats.bullet_part_sprite)
			_bullet_stats.bullet_part_size = (_bullet_stats.bullet_size * 2) * _bullet_stats.bullet_part_size
			_bullet_stats.bullet_part_frequency = _bullet_stats.bullet_part_frequency / global.gameParticles
			alarm[8] = _bullet_stats.bullet_part_frequency;
		}
	}
				
	_bullet_stats.bullet_speed = _bullet_stats.bullet_speed * ((200 + global.soulparanoia + global.soulparanoiaTemp) / 200) * ((200 + global.soulloathing + global.soulloathingTemp) / 200);
	
	speed = _bullet_stats.bullet_speed;
	
	with instance_create(x,y, obj_LightS) {
		target = other.id;

		lightsize = _bullet_stats.bullet_size;
		lightstrength = _bullet_stats.bullet_alpha;
	}
				
	depth = _bullet_stats.bullet_depth;
				
	if _bullet_stats.bullet_blend != 0 {
		scr_Bullet_Blend(_bullet_stats.bullet_blend);	
	}
	
	if global.XA[2] > 0 {
		scr_XA02_bullet_v2(_bullet_stats);
	}
	
	scr_bullet_spawn_event(_bullet_stats);

}

function scr_bullet_spawn_event(_bullet_stats) {
	switch object_index {
		case obj_damage_pool_v2:
			image_xscale = _bullet_stats.bullet_size * 0.1;
			image_yscale = image_xscale
			alarm[1] = 1;
			image_index = irandom(4)
			break
		default:
			break
	}	
}