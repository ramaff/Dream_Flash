// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Stat_Field_Check(){
	var field = global.floor[global.currentroom,0];
	
	// Spawn the next stat field in the queue
	// If the spawned fields is less than the current level
	// nah nvm ignore that
	
	//if field = "Normal" || field = "Boss" {
    if global.souldespair >= global.desFieldSpawn {
    	global.desFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Despair Field";
    	scr_Stat_Up_Indication(12, true);
    } else if global.soulparanoia >= global.parFieldSpawn {
    	global.parFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Paranoia Field";
    	scr_Stat_Up_Indication(11, true);
    } else if global.soulloathing >= global.loaFieldSpawn {
    	global.loaFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Loathing Field";
    	scr_Stat_Up_Indication(10, true);
    } else if global.soulassurance >= global.assFieldSpawn {
    	global.assFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Assurance Field";
    	scr_Stat_Up_Indication(9, true);
    } else if global.soulbliss >= global.blsFieldSpawn {
    	global.blsFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Bliss Field";
    	scr_Stat_Up_Indication(8, true);
    } else if global.soulhope >= global.hopFieldSpawn {
    	global.hopFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Hope Field";
    	scr_Stat_Up_Indication(7, true);
    } else if global.soulstrength >= global.strFieldSpawn {
    	global.strFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Strength Field";
    	scr_Stat_Up_Indication(1, true);
    } else if global.soulvitality >= global.vitFieldSpawn {
    	global.vitFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Vitality Field";
    	scr_Stat_Up_Indication(2, true);
    } else if global.soulessence >= global.essFieldSpawn {
    	global.essFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Essence Field";
    	scr_Stat_Up_Indication(3, true);
    } else if global.souldexterity >= global.dexFieldSpawn {
    	global.dexFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Dexterity Field";
    	scr_Stat_Up_Indication(4, true);
    } else if global.soulperception >= global.perFieldSpawn {
    	global.perFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Perception Field";
    	scr_Stat_Up_Indication(5, true);
    } else if global.soulstate >= global.staFieldSpawn {
    	global.staFieldSpawn += 8;
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "State Field";
    	scr_Stat_Up_Indication(6, true);
    } else if instance_number(obj_Item_Parent) = 0 {
    	global.floor[global.currentroom, FLOOR_VALUES.TYPE] = "Normal";
    }

}