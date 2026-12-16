// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function scr_T06() {
	// Soul Hit Reactions

	if global.T[6] > 0 {
		
		var _c_wp = global.currentweapon

		var _current_weapon_stats = scr_Setup_Default_Weapon_Stats(_c_wp)
		scr_Modify_Current_Weapon_Stats(_current_weapon_stats);
		
		//_current_weapon_stats.Shot_Count = 1;
		//_current_weapon_stats.Shot_Mouse = 0;
		//_current_weapon_stats.Shot_Direction = point_direction(x,y,other.x, other.y) + 180;
		
		var _weapon_meta_data = scr_Hard_Coded_Weapon_Stats(_current_weapon_stats);
		scr_Weapon_Output_Item_Mods(_current_weapon_stats, _weapon_meta_data, _c_wp)
		
		_current_weapon_stats.Shot_Accuracy = max(90, _current_weapon_stats.Shot_Accuracy)
		if !_current_weapon_stats.Shot_Lobbing {
			_current_weapon_stats.Shot_Lobbing = true
			_current_weapon_stats.Shot_Height = 0;
			_current_weapon_stats.Shot_Fall_Speed = -4;
			_current_weapon_stats.Shot_Gravity = 8 / _current_weapon_stats.Shot_Life_Span;
		}
	
		_current_weapon_stats.Real_Essence_Cost = 0;
		
		repeat(3) {
			if _current_weapon_stats.Shot_Speed != 0 {
				_current_weapon_stats.Shot_Speed += random(4)
			}
			
			scr_Weapon_Output(_weapon_meta_data.spawnProjectile, _weapon_meta_data.minion, _current_weapon_stats, false)
		}
	}

}
