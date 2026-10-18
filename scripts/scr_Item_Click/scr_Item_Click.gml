
function scr_Item_Click(_stacks = 1, _linger = false, _destroy = true){
	
	var recollectionCount = 0;
    var recoGroup = string_letters(itemVal);
    var itemNum = string_digits(itemVal);
    
    
	if shop != 0 {
		bought = 0;
	} else {
		bought = 1;	
	}
	if shop > 0 and shop != 3 {
	    if flashcost != 0
	    if global.soul_recall >= flashcost {
	        global.soul_recall -= flashcost;
	        bought = 1;
	    }
	}
	if bought = 0 {
	    exit;
	}

	var sDir = random(360);

	repeat(8) {
		with instance_create_depth(x,y,0,obj_Item_Essence) {
			direction = sDir;
			speed = 15;
		}
		sDir += 45;
	}
	
	repeat(_stacks) {
		
		if weapon = 1 { 
		
			scr_State_Weapon_Progress(itemVal, 1);
		
		    itemindex = itemVal;
			global.weaponTaken = itemID;
			global.orbit[itemOrbit] += 1;
			with(obj_Item_Parent) {
				if global.orbit[itemOrbit] >= 1 and itemID != global.weaponTaken {
					global.floor[global.currentroom,itemData] = 0;
					instance_destroy();	
				}
			}
			global.orbit[itemOrbit] -= 1;
		    scr_Weapon_Pickup();
		
			scr_Sound_Effect(snd_Pick_Up_Item_Good);
		}
        
        var myGroup = "recollection"+recoGroup
        if variable_struct_exists(global,myGroup){
            var itemValString = string_digits(itemVal)
            global[$ myGroup][itemValString]++
            recollectionCount = global[$ myGroup][itemValString]
        }
        if variable_struct_exists(global,recoGroup){
            global[$ recoGroup][itemNum]++
        }
        
		scr_Hard_Coded_Item_Stats(itemVal);
	
		if weapon = 0 {
			scr_Tutorial_Note_Spawn("stat_level_up")
			scr_Item_State_Credit_Add(itemVal);
		
			if recoGroup = "I" || itemVal = "A00" || itemVal = "B00" || itemVal = "C00" || itemVal = "D00" || itemVal = "E00" || itemVal = "F00" { 
				scr_Sound_Effect(snd_Pick_Up_Item_Neutral);
				variable_struct_set(global.tutorial_progress, "stat_tutorial", 7)
				variable_struct_set(global.tutorial_progress, "spiritual_stat_tutorial", 7)
			} else if recoGroup = "XA" or recoGroup = "XB" or recoGroup = "XC" {
				scr_Sound_Effect(snd_Pick_Up_Item_Bad);
				global.items[array_length(global.items)] = itemVal
			} else {
				scr_Sound_Effect(snd_Pick_Up_Item_Good);
				if recoGroup = "A" || recoGroup = "B" || recoGroup = "C" || recoGroup = "D" || recoGroup = "E" || recoGroup = "F" || recoGroup = "I" {
					//scr_Tutorial_Note_Spawn("stat_level_up")
				}
				global.items[array_length(global.items)] = itemVal
			}
		} else {
			recollectionCount = global.recollectionWeap[string_digits(itemVal)]	
		}
		
		
	
	}
	
	scr_State_Form_Unlock();
	
	scr_Channel_Boss_Reroll();
	
	scr_Set_Soul_Scripts()
	
	if _destroy {
		instance_destroy();
	}
	
	if recoGroup = "I" || itemVal = "A00" || itemVal = "B00" || itemVal = "C00" || itemVal = "D00" || itemVal = "E00" || itemVal = "F00" {
		ds_list_delete(global.i_item_pool, ds_list_find_index(global.i_item_pool, itemVal));
	}
	
	scr_Memory_Info_Bank();
	
	if _linger = true {
		scr_Item_Recollection_Cloud(120, _stacks);
	}
	
}
