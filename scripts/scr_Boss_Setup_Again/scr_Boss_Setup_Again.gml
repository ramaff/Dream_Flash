function scr_Boss_Setup_Again() {
	for(i = 0; i <= global.maxRooms; i++) {

        if global.floor[i,FLOOR_VALUES.TYPE] = "Boss" || global.floor[i,FLOOR_VALUES.TYPE] = "Super Boss" {
        	global.floor[i,FLOOR_VALUES.ITEM_X_BOSS] = scr_Boss_Choose(i, 0); // Boss Type or Item Type
        	global.floor[i,FLOOR_VALUES.ITEM_SECOND_X_CHAMP] = global.champ; // Boss Champ or Second Item
        	global.floor[i,FLOOR_VALUES.ITEM_THIRD_X_BBOOST] = global.boost; // Boss Boost or Third Item
        	global.floor[i,FLOOR_VALUES.ITEM_REWARD_X_WEAPON] = global.difficultyReward
        	var roomUp = irandom(global.floor[i,FLOOR_VALUES.ITEM_REWARD_X_WEAPON]);
        	repeat(floor(roomUp / 4)) {
        		roomUp -= 4
        	}
        }

	}
}
