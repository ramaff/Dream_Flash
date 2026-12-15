function scr_Load_Room() {
	global.soulstrengthTemp = 0;
	global.soulvitalityTemp = 0;
	global.soulessenceTemp = 0;
	global.souldexterityTemp = 0;
	global.soulperceptionTemp = 0;
	global.soulstateTemp = 0;

	global.roomdarkness = 0;

	with (obj_Soul_Recall) {
	    global.soul_recall++;
	    instance_destroy();
	}
	
	with (obj_Soul_Spiritual) {
	    if spirit = SPIRIT_TYPE.HOPE {
	        global.soulhope++;
	    }
	    if spirit = SPIRIT_TYPE.BLISS {
	        global.soulbliss++;
	    }
	    if spirit = SPIRIT_TYPE.VANITY {
	        global.soulassurance++;
	    }
	    if spirit = SPIRIT_TYPE.LOATHING {
	        global.soulloathing++;
	    }
	    if spirit = SPIRIT_TYPE.PARANOIA {
	        global.soulparanoia++;
	    }
	    if spirit = SPIRIT_TYPE.DESPAIR {
	        global.souldespair++;
	    }
	    instance_destroy();
	}

	with (Camera_Control) {
	    camX = room_width / 2;
	    camY = room_height / 2;
	    x = camX;
	    y = camY;
	}

	nextRoomX = 0;
	nextRoomY = 0;
	nextRoom = global.currentroom;

	global.soulSpawnXAdd = 0;
	global.soulSpawnYAdd = 0;

	nextRoomType = global.floor[nextRoom,FLOOR_VALUES.TYPE];

	if global.currentroom = nextRoom {
    
	    if nextRoomType = "Boss" || nextRoomType = "Super Boss" {
	        room_goto(Medium_Flash_Boss_Room);
	        if global.floor[nextRoom,FLOOR_VALUES.SIZE] = 1216 {
	            room_goto(Large_Flash_Boss_Room);
	        }
	        global.currentroom = nextRoom;
	    }
    
	    if nextRoomType = "Shop" {
	        room_goto(Medium_Shop_Room);
	        global.currentroom = nextRoom;
	    }
    
	    if nextRoomType = "Item" || nextRoomType = "Emotion Field" || nextRoomType = "Strength Field" || nextRoomType = "Vitality Field" || nextRoomType = "Essence Field" || nextRoomType = "Dexterity Field" || nextRoomType = "Perception Field" || nextRoomType = "State Field" {
	        room_goto(Medium_Item_Room);
	        global.currentroom = nextRoom;
	    }
		
		if nextRoomType = "Hope Field" || nextRoomType = "Bliss Field" || nextRoomType = "Assurance Field" || nextRoomType = "Loathing Field" || nextRoomType = "Paranoia Field" || nextRoomType = "Despair Field" {
	        room_goto(Medium_Item_Room);
	        global.currentroom = nextRoom;
	    }
    
	    if nextRoomType = "Hyper Field" || nextRoomType = "Misc Field" || nextRoomType = "Heart Field" || nextRoomType = "Minion Field" || nextRoomType = "Weapon Field" {
	        room_goto(Medium_Item_Room);
	        global.currentroom = nextRoom;
	    }
    
	    if nextRoomType = "Spawn" || nextRoomType = "Normal" {
	        room_goto(Medium_Room);
	        global.currentroom = nextRoom;
	    }
		
		if nextRoomType = "Chamber" {
	        room_goto(Chamber_Room);
	        global.currentroom = nextRoom;
	    }
		
		if nextRoomType = "State" {
	        room_goto(State_Room);
	        global.currentroom = nextRoom;
	    }
    
	    scr_Room_Change_Actions();

	}



}
