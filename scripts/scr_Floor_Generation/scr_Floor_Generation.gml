function scr_Floor_Generation() {
	global.spiritRoom = choose(7,10,13);
	//global.spiritRoom = 1;
	if global.goodSpirits > 0 {
	    global.evilSpiritRoom = choose(9,12,14);
	}

	var extraRoomStart = global.chapterRooms;
	
	var i = 1;
	for(i = 1; i <= (global.maxRooms); i++) {
	    roomAttempt = 0;
	    if i = 4 {
	        nextRoomType = choose("Weapon Field", "Misc Field");
	    } 
	    if i = 11 {
			if global.floor[4,FLOOR_VALUES.TYPE] = "Weapon Field" {
				nextRoomType = "Misc Field";
			} else {
				nextRoomType = "Weapon Field";
			}
	    }
	    if i = 8 {
	        nextRoomType = "Shop";
	    } 
	    if i != 4 and i != 8 and i != 11 {
	        nextRoomType = "Boss";
	    }
		if (i >= extraRoomStart + 1) {
			nextRoomType = choose("Chamber", "State");
			var k = 1;
			for(k = extraRoomStart + 1; k <= (global.maxRooms); k++) { 
				while global.floor[k,FLOOR_VALUES.TYPE] = nextRoomType {
					nextRoomType = choose("Chamber", "State");
				}
			}
		}

	    global.floor[i,FLOOR_VALUES.TYPE] = nextRoomType;
    
	    global.floor[i,FLOOR_VALUES.SIZE] = 1024;
	    if i = 15 and global.currentchapter = 1 {
	        global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss";
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
	    }
	    if i = 15 and global.currentchapter = 2 {
	        global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss";
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
	    }
		if i = 18 and global.currentchapter = 3 {
	        global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss";
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
	    }
		if i = 15 and global.currentchapter = 4 {
	        global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss";
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
	    }
	    if global.currentchapter = 1 {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_flash_base_g;
	    }
	    if global.currentchapter = 2 {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_feel_base_g;
	    }
	    if global.currentchapter = 3 {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_dream_base_g;
	    }
		if global.currentchapter >= 4 {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_nightmare_base_g;
	    }
    
	    if i = global.chapterRooms {
			list = ds_list_create();
			//list = {};
	        for (var j = 1; j < global.chapterRooms; j++) {
	            list[| j] = j;
	        }
			ds_list_shuffle(list);
	        if global.currentchapter = 1 {
				var k = 1
				for (k = 1; k < 4; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_flash_marble_g;	
				}
				for (k = 4; k < 8; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_flash_diagonal_brick_g;	
				}
				for (k = 9; k < 9; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_flash_grass_g
				}
	        }
        
	        if global.currentchapter = 2 {
				
				var k = 1
				for (k = 1; k < 4; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_feel_marble_g;	
				}
				for (k = 4; k < 10; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_feel_brick_g;	
				}
	        }
        
	        if global.currentchapter = 3 {
				
				var k = 1
				for (k = 1; k < 4; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_dream_marble_g;	
				}
				for (k = 6; k < 12; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_dream_brick_g;	
				}
	        }
			
			if global.currentchapter = 4 {
				
				var k = 1
				for (k = 1; k < 3; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_dungeon_brick_g;	
				}
				for (k = 4; k < 10; k++) {
					global.floor[list[| k],FLOOR_VALUES.BACKGROUND] = spr_nightmare_brick_g;	
				}
				
	        }
	        global.floor[8,FLOOR_VALUES.BACKGROUND] = spr_shop_g;
	    }
    
	    global.floor[i,FLOOR_VALUES.X_OFFSET] = 0;
	    global.floor[i,FLOOR_VALUES.Y_OFFSET] = 0;
        for(var j = 0; j < 13; j++) {
        	global.floor[i,FLOOR_VALUES.ITEM_X_BOSS + j] = 0; 
        }
	    if global.floor[i,FLOOR_VALUES.TYPE] = "Boss" || global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss" {
	        global.floor[i,FLOOR_VALUES.BOSS] = scr_Boss_Choose(i, 0);
	        global.floor[i,FLOOR_VALUES.CHAMPION] = global.champ;
	        global.floor[i,FLOOR_VALUES.BOSS_BOOST] = global.boost;
	        global.floor[i,FLOOR_VALUES.DIFFICULTY] = global.difficultyReward;
	        if i = global.spiritRoom {
	            global.floor[i,FLOOR_VALUES.GOOD_SPIRIT] = scr_Spirit_Choose(false);
	        }
	        if i = global.evilSpiritRoom {
	            global.floor[i,FLOOR_VALUES.BAD_SPIRIT] = scr_Spirit_Choose(true);
	        }
	    }
		var hopeDiamond = 0;
		var itemNumChoice = 1;
		
	    if global.floor[i,FLOOR_VALUES.TYPE] = "Strength Field" || global.floor[i,FLOOR_VALUES.TYPE] = "Vitality Field" || global.floor[i,FLOOR_VALUES.TYPE] = "Dexterity Field" || global.floor[i,FLOOR_VALUES.TYPE] = "Essence Field" || global.floor[i,FLOOR_VALUES.TYPE] = "Perception Field" {
            itemNumChoice = scr_Item_Field_Count(2)
            		
            for(var j = 0; j < itemNumChoice; j++) {
            	global.floor[i,FLOOR_VALUES.ITEM_X_BOSS + j] = scr_Class_Item_Choose(global.floor[i,FLOOR_VALUES.TYPE],0);
            }
	        global.floor[i,FLOOR_VALUES.STAT_UP] = scr_Stat_Up_Choose(global.floor[i,FLOOR_VALUES.TYPE]);
	    }
	    if global.floor[i,FLOOR_VALUES.TYPE] = "Misc Field" {
	        itemNumChoice = scr_Item_Field_Count(2)
			
	        for(var j = 0; j < itemNumChoice; j++) {
	            global.floor[i,FLOOR_VALUES.ITEM_X_BOSS + j] = scr_Misc_Field_Pool_Pick()
	        }
	    }
	    if global.floor[i,FLOOR_VALUES.TYPE] = "Weapon Field" {
	        itemNumChoice = scr_Item_Field_Count(2)
			
	        for(var j = 0; j < itemNumChoice; j++) {
	            global.floor[i,FLOOR_VALUES.ITEM_X_BOSS + j] = scr_Weapon_Item_Choose();
	        }
	    }
	    if global.floor[i,FLOOR_VALUES.TYPE] = "Shop" {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_shop_g;
	        global.floor[i,FLOOR_VALUES.SIZE] += 256;
            
	        global.floor[i,FLOOR_VALUES.ITEM_X_BOSS] = scr_Pool_Pick(global.j_item_pool);
	        global.floor[i,FLOOR_VALUES.ITEM_SECOND_X_CHAMP] = scr_Pool_Pick(global.h_item_pool);
	        global.floor[i,FLOOR_VALUES.ITEM_THIRD_X_BBOOST] = scr_Weapon_Item_Choose();
	        global.floor[i,FLOOR_VALUES.ITEM_REWARD_X_WEAPON] = scr_Weapon_Item_Choose();
	        var miscChoose = choose(1,2,3,4)
			var _first_misc = ""
	        if miscChoose = 1 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC] = scr_Pool_Pick(global.n_item_pool);
	        } if miscChoose = 2 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC] = scr_Pool_Pick(global.k_item_pool);
	        } if miscChoose = 3 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC] = scr_Pool_Pick(global.l_item_pool);
	        }if miscChoose = 4 {
		        global.floor[i,FLOOR_VALUES.ITEM_MISC] = scr_Pool_Pick(global.t_item_pool);
		    } 
			_first_misc = string_letters(global.floor[i,FLOOR_VALUES.ITEM_MISC])
			var _second_misc = _first_misc
			while(_second_misc = _first_misc) {
				miscChoose = choose(1,2,3,4)
		        if miscChoose = 1 {
		            global.floor[i,FLOOR_VALUES.ITEM_MISC_2] = scr_Pool_Pick(global.n_item_pool);
		        } if miscChoose = 2 {
		            global.floor[i,FLOOR_VALUES.ITEM_MISC_2] = scr_Pool_Pick(global.k_item_pool);
		        } if miscChoose = 3 {
		            global.floor[i,FLOOR_VALUES.ITEM_MISC_2] = scr_Pool_Pick(global.l_item_pool);
		        } if miscChoose = 4 {
		            global.floor[i,FLOOR_VALUES.ITEM_MISC_2] = scr_Pool_Pick(global.t_item_pool);
		        } 
				_second_misc = string_letters(global.floor[i,FLOOR_VALUES.ITEM_MISC_2])
			}
			
			miscChoose = choose(1,2,3,4,5,6,6,6,7);
			//miscChoose = 6;
	        if miscChoose = 1 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.u_item_pool);
	        } if miscChoose = 2 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.s_item_pool);
	        } if miscChoose = 3 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.w_item_pool);
	        } if miscChoose = 4 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.p_item_pool);
	        } if miscChoose = 5 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.v_item_pool);
	        } if miscChoose = 6 {
				global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.m_item_pool);
			} if miscChoose = 7 {
	            global.floor[i,FLOOR_VALUES.ITEM_MISC_3] = scr_Pool_Pick(global.q_item_pool);
	        }
	    }
		
		if global.floor[i,FLOOR_VALUES.TYPE] = "Chamber" {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_chamber_g;
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
			
			itemNumChoice = scr_Item_Field_Count(1)
			
	        for(var j = 0; j < itemNumChoice; j++) {
	            global.floor[i,FLOOR_VALUES.ITEM_X_BOSS + j] = scr_Misc_Field_Pool_Pick();
	        }
			
			var baseroom = 10;
			
			global.floor[i,FLOOR_VALUES.BOSS] = scr_Boss_Choose(baseroom, 1);
	        global.floor[i,FLOOR_VALUES.CHAMPION] = global.champ;
	        global.floor[i,FLOOR_VALUES.BOSS_BOOST] = global.boost;
	        global.floor[i,FLOOR_VALUES.DIFFICULTY] = 0;
            
			global.floor[i,FLOOR_VALUES.BOSS_2] = scr_Boss_Choose(baseroom, 1, 5);
			global.floor[i,FLOOR_VALUES.CHAMPION_2] = global.champ;
	        global.floor[i,FLOOR_VALUES.BOSS_BOOST_2] = global.boost;
			global.floor[i,FLOOR_VALUES.BOSS_3] = scr_Boss_Choose(baseroom, 1, 10);
			global.floor[i,FLOOR_VALUES.CHAMPION_3] = global.champ;
	        global.floor[i,FLOOR_VALUES.BOSS_BOOST_3] = global.boost;
		}
		
		if global.floor[i,FLOOR_VALUES.TYPE] = "State" {
	        global.floor[i,FLOOR_VALUES.BACKGROUND] = spr_channel_g;
	        global.floor[i,FLOOR_VALUES.SIZE] = 1280;
			
			itemNumChoice = scr_Item_Field_Count(1)
			
			var baseroom = ceil(i / 4);
			
			global.floor[i,FLOOR_VALUES.BOSS] = scr_State_Boss_Choose(false);
	        global.floor[i,FLOOR_VALUES.CHAMPION] = 0;
	        global.floor[i,FLOOR_VALUES.BOSS_BOOST] = 0;
	        global.floor[i,FLOOR_VALUES.DIFFICULTY] = 0;
			//global.floor[i,27] = scr_Hazard_Choose(i,global.floor[i,FLOOR_VALUES.BACKGROUND]);
		}
	
		//Print_DF($"PRE: _i: {i}, floor size: {global.floor[i,FLOOR_VALUES.SIZE]}")
		global.floor[i,FLOOR_VALUES.SIZE] = scr_Floor_To_Nearest(global.floor[i,FLOOR_VALUES.SIZE], 256); // 1536 in the future?
		global.floor[i,FLOOR_VALUES.SIZE] = clamp(global.floor[i,FLOOR_VALUES.SIZE], 1024, 1280)
		//Print_DF($"POST: _i: {i}, floor size: {global.floor[i,FLOOR_VALUES.SIZE]}")
		
		var _bg = sprite_get_name(global.floor[i,FLOOR_VALUES.BACKGROUND]) 
		
		var _large_bgs = {
			"spr_flash_base_g": spr_flash_base_g_xl,
			"spr_flash_diagonal_brick_g": spr_flash_diagonal_brick_g_xl,
			"spr_flash_marble_brick_g": spr_flash_marble_brick_g_xl,
			"spr_feel_base_g": spr_feel_base_g_xl,
			"spr_feel_brick_g": spr_feel_brick_g_xl,
			"spr_dream_base_g": spr_dream_base_g_xl,
			"spr_dream_brick_g": spr_dream_brick_g_xl,
			"spr_nightmare_base_g": spr_nightmare_base_g_xl,
			"spr_nightmare_brick_g": spr_nightmare_brick_g_xl,
			"spr_dungeon_brick_g": spr_dungeon_brick_g_xl,
		}
		
		if global.floor[i, FLOOR_VALUES.SIZE] >= 1280 and variable_struct_exists(_large_bgs, _bg) {
			global.floor[i,FLOOR_VALUES.BACKGROUND] = variable_struct_get(_large_bgs, _bg);
		}

	}


	global.floor[0,FLOOR_VALUES.TYPE] = "Spawn"; // Room Type
	global.floor[0,FLOOR_VALUES.X_POS] = 0; // Map X Position
	global.floor[0,FLOOR_VALUES.Y_POS] = 0; // Map Y Position
	global.floor[0,FLOOR_VALUES.SIZE] = 1024; // Room Size
	
	if global.currentchapter = 1 {
	    global.floor[0,FLOOR_VALUES.BACKGROUND] = spr_flash_base_g;
	}
	if global.currentchapter = 2 {
	    global.floor[0,FLOOR_VALUES.BACKGROUND] = spr_feel_base_g;
	}
	if global.currentchapter = 3 {
	    global.floor[0,FLOOR_VALUES.BACKGROUND] = spr_dream_base_g;
	}
	if global.currentchapter >= 4 {
	    global.floor[0,FLOOR_VALUES.BACKGROUND] = spr_nightmare_base_g;
	}


	//global.floor[extraRoomStart + 1,FLOOR_VALUES.BACKGROUND] = bg_Mind_Chamber_Tiles;
	
	if ds_exists(list, ds_type_list) {
		ds_list_clear(list)	
	}


}
