if instance_number(obj_Item_Parent) = 0 and global.bosscount <= 1 and bossSpawn < 1 {


	var difficulty = global.floor[global.currentroom,FLOOR_VALUES.DIFFICULTY];
	var boss = global.floor[global.currentroom,FLOOR_VALUES.BOSS];
	var champ = global.floor[global.currentroom,FLOOR_VALUES.CHAMPION];
	var boost = global.floor[global.currentroom,FLOOR_VALUES.BOSS_BOOST];

	scr_Boss_Summon(boss,champ,boost,difficulty);
	
	bossSpawn += 1;
}

if global.bosscount < 1 and (bossSpawn = 1) {
	
	if !complete {
		scr_Room_End();
		complete = true;
	}
	
	if variable_struct_get(global.tutorial_progress, "state_tutorial") >= 5 {
		scr_Tutorial_Note_Spawn("channel_tutorial")
	}
	
	if fieldSpawn = 0 and global.soultransformedstate != "None" {
		
		scr_Boss_Beat();
        
        fieldSpawn = 1;
		
        global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Normal"
        
    } else {
	    if instance_number(obj_Item_Parent) = 0 {
	        global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Normal"
	    }
    }   

	if instance_number(obj_Item_Parent) = 0 {
	    global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Normal"
	}
}

if bossSpawn > 0 and bossSpawn < 1 {
	if global.bosscount < 1 {
		global.bosscount = 1;
	}
}