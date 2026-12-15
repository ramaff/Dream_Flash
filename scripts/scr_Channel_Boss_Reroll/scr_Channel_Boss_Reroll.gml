// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

// location item click

function scr_Channel_Boss_Reroll(){

	var bosstype = scr_State_Boss_Choose(true);
	
	if bosstype != noone {
		for (i = 0; i <= global.maxRooms + global.extraRooms; i++) {
			if global.floor[i,FLOOR_VALUES.TYPE] = "State" {
				global.floor[i,FLOOR_VALUES.BOSS] = bosstype;
			    global.floor[i,FLOOR_VALUES.CHAMPION] = 0;
			    global.floor[i,FLOOR_VALUES.BOSS_BOOST] = 0;
			}
		}
	}

}