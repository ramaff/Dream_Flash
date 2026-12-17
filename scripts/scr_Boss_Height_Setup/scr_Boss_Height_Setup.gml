// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Boss_Height_Setup(_boss_height = 0){
	jump_delay = 0;
	boss_height = _boss_height;
	y -= boss_height;
	boss_static_height = boss_height
	state = states.normal
}