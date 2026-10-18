// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_OB02(){
// Location: Soul Shot Step
	shot_stats.Shot_Angular_Velocity += choose(-1, 0, 0, 0, 0, 0, 1) * global.OB[2];
	shot_stats.Shot_Angular_Velocity = clamp(shot_stats.Shot_Angular_Velocity, -2 * global.OB[2], 2 * global.OB[2]);
}