function scr_Change_Room(roomGoX, roomGoY) {

	global.instanceidincrementer = 1;

	global.roomdarkness = 0;

	scr_Collect_Income()

	with (Camera_Control) {
	    camX = obj_Soul_Parent.x;
	    camY = obj_Soul_Parent.y;
	}

	var nextRoomX = 0;
	var nextRoomY = 0;
	var nextRoom = global.currentroom;

	//global.currentroom += 1;
	if roomGoX != 0 {
	    for(i = 0; i <= global.maxRooms; i++) {
	        if global.floor[global.currentroom,FLOOR_VALUES.X_POS] = global.floor[i,FLOOR_VALUES.X_POS] + roomGoX
	        if global.floor[global.currentroom,FLOOR_VALUES.Y_POS] = global.floor[i,FLOOR_VALUES.Y_POS] {
	            nextRoomX = roomGoX;
	            nextRoomY = global.floor[global.currentroom,FLOOR_VALUES.Y_POS];
	            nextRoom = i
	        }
	    }
	}

	if roomGoY != 0 {
	    for(i = 0; i <= global.maxRooms; i++) {
	        if global.floor[global.currentroom,FLOOR_VALUES.X_POS] = global.floor[i,FLOOR_VALUES.X_POS]
	        if global.floor[global.currentroom,FLOOR_VALUES.Y_POS] = global.floor[i,FLOOR_VALUES.Y_POS] + roomGoY {
	            nextRoomY = roomGoY;
	            nextRoomX = global.floor[global.currentroom,FLOOR_VALUES.X_POS];
	            nextRoom = i
	        }
	    }
	}

	global.soulSpawnXAdd = -200 * roomGoX + 200 * roomGoY;
	global.soulSpawnYAdd = -200 * roomGoX - 200 * roomGoY;

	var nextRoomType = global.floor[nextRoom,FLOOR_VALUES.TYPE];

	if global.currentroom != nextRoom {
    
        global.floor[global.currentroom,FLOOR_VALUES.VISITED] = true
        
	    if nextRoomType = "Boss" || nextRoomType = "Super Boss" {
	        room_goto(Medium_Flash_Boss_Room);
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
    
	    if nextRoomType = "Misc Field" || nextRoomType = "Heart Field" || nextRoomType = "Minion Field" || nextRoomType = "Weapon Field" || nextRoomType = "Hyper Field" {
	        room_goto(Medium_Item_Room);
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
    
	    if nextRoomType = "Spawn" || nextRoomType = "Normal" {
	        room_goto(Medium_Room);
	        global.currentroom = nextRoom;
	    }
    
	    scr_Room_Change_Actions();

	}
	
	scr_Sound_Effect(snd_Soul_Teleport);



}
