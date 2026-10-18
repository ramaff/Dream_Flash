// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Stat_Field_Spawn() {
	var itemPick = "";
    
    var j;
    for(j = 0; j < 13; j++) {
    	global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + j] = "00"; 
    }
        
	var itemNumChoice = scr_Item_Field_Count(2)
	
    var itemNumPick = 1;
    var class = global.floor[global.currentroom,FLOOR_VALUES.TYPE];
    for(j = 1; j <= itemNumChoice; j++) {
    	i = global.currentroom;
    	if class = "Emotion Field" {
    		itemPick = scr_Emotion_Item_Choose(class,0, i);
    	} else {
    		itemPick = scr_Class_Item_Choose(class,0);
    	}
        global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + j - 1] = itemPick;
    }
    
    var field = global.floor[global.currentroom,FLOOR_VALUES.TYPE];
    var i;
    var item = []
    for(i = 1; i <= 13; i++) {
        item[i] = global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + i - 1];
    }
            
	if global.OA[5] > 0 and array_length(global.OA5rooms[global.currentroom]) = 0 {
		if scr_OA05_Current_Room_Add() {
			scr_OA05()
			exit;
		}
	} else if global.OA[5] > 0 and array_length(global.OA5rooms[global.currentroom]) > 0 {
		//scr_OA05();
		exit;	
	}

	scr_Item_Spawn(field, item[1], item[2], item[3], item[4], item[5], item[6], item[7], item[8], item[9], item[10], item[11], item[12], item[13]);
}