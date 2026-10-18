function scr_Next_Room_Position(currRoomIndex) {
	move = choose(1,2,3,4);

	if currRoomIndex != 1 {
		currRoomX = global.floor[currRoomIndex-1,FLOOR_VALUES.X_POS];
		currRoomY = global.floor[currRoomIndex-1,FLOOR_VALUES.Y_POS];
	} else {
		currRoomX = 0;
		currRoomY = 0;
	}

	decision = 1;

	if move = 1 {
		posRoomX = currRoomX + 1;
		posRoomY = currRoomY;
	}
	if move = 2 {
		posRoomX = currRoomX - 1;
		posRoomY = currRoomY;
	}
	if move = 3 {
		posRoomX = currRoomX;
		posRoomY = currRoomY + 1;
	}
	if move = 4 {
		posRoomX = currRoomX;
		posRoomY = currRoomY - 1;
	}

	if currRoomIndex > 1 {
	    for(j = 0; j < currRoomIndex; j++) {
	        if (posRoomX = global.floor[j,FLOOR_VALUES.X_POS]) and (posRoomY = global.floor[j,FLOOR_VALUES.Y_POS]) {
	            decision = 0;
	        }
	    }
	    adjThree = 0;
	    startNext = 0;
    
	    for(j = 0; j < currRoomIndex; j++) {
	        if (posRoomX = global.floor[j,FLOOR_VALUES.X_POS] + 1) and (posRoomY = global.floor[j,FLOOR_VALUES.Y_POS]) {
	            adjThree++;
	        }
	        if (posRoomX = global.floor[j,FLOOR_VALUES.X_POS]) and (posRoomY = global.floor[j,FLOOR_VALUES.Y_POS] + 1) {
	            adjThree++;
	        }
	        if (posRoomX = global.floor[j,FLOOR_VALUES.X_POS] - 1) and (posRoomY = global.floor[j,FLOOR_VALUES.Y_POS]) {
	            adjThree++;
	        }
	        if (posRoomX = global.floor[j,FLOOR_VALUES.X_POS]) and (posRoomY = global.floor[j,FLOOR_VALUES.Y_POS] - 1) {
	            adjThree++;
	        }
	    }
    
	    if currRoomIndex > 7 {
	        if (posRoomX = global.floor[0,FLOOR_VALUES.X_POS] + 1) and (posRoomY = global.floor[0,FLOOR_VALUES.Y_POS]) {
	            startNext++;
	        }
	        if (posRoomX = global.floor[0,FLOOR_VALUES.X_POS]) and (posRoomY = global.floor[0,FLOOR_VALUES.Y_POS] + 1) {
	            startNext++;
	        }
	        if (posRoomX = global.floor[0,FLOOR_VALUES.X_POS] - 1) and (posRoomY = global.floor[0,FLOOR_VALUES.Y_POS]) {
	            startNext++;
	        }
	        if (posRoomX = global.floor[0,FLOOR_VALUES.X_POS]) and (posRoomY = global.floor[0,FLOOR_VALUES.Y_POS] - 1) {
	            startNext++;
	        }
	    }
    
	    if adjThree >= 3 || startNext >= 1 {
	        decision = 0;
	    }
	}

	if decision = 1 {
	    nextRoomX = posRoomX;
	    nextRoomY = posRoomY;
	} 
	if roomAttempt >= 8 and decision = 0 {
	    startOver = 1;
	} 
	if roomAttempt < 8 and decision = 0 {
	    roomAttempt++;
	    scr_Next_Room_Position(currRoomIndex);
	}



}
