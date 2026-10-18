
if !scr_Room_Leavable() {
	global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Chamber"	
}

if instance_number(obj_Item_Parent) = 0 and instance_number(obj_Main_Boss_Parent) <= 0 and bossSpawn < 3 {
	
	instance_destroy(obj_Item_Field)
	
	//global.bosscount = 1;
	global.bosstimer = 3	
	
	global.bossval = 0;

    var difficulty = global.floor[global.currentroom,FLOOR_VALUES.DIFFICULTY];
    var boss = global.floor[global.currentroom,FLOOR_VALUES.BOSS];
    var champ = global.floor[global.currentroom,FLOOR_VALUES.CHAMPION];
    var boost = global.floor[global.currentroom,FLOOR_VALUES.BOSS_BOOST];
    if bossSpawn = 1 {
    	boss = global.floor[global.currentroom,FLOOR_VALUES.BOSS_2];
    	champ = global.floor[global.currentroom,FLOOR_VALUES.CHAMPION_2];
    	boost = global.floor[global.currentroom,FLOOR_VALUES.BOSS_BOOST_2];
    }
    if bossSpawn = 2 {
    	boss = global.floor[global.currentroom,FLOOR_VALUES.BOSS_3];
    	champ = global.floor[global.currentroom,FLOOR_VALUES.CHAMPION_3];
    	boost = global.floor[global.currentroom,FLOOR_VALUES.BOSS_BOOST_3];
    }

	scr_Boss_Summon(boss,champ,boost,difficulty);
	
	global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Chamber"
	
	bossSpawn += 1;
	
	exit;

	
}


if instance_number(obj_Main_Boss_Parent) <= 0 and (bossSpawn >= 3) {
	
	if !complete {
		scr_Room_End();
		complete = true;
	}

	if instance_number(obj_Item_Parent) = 0 {
	    global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Normal"
	}
}