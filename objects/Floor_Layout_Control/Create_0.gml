global.maxRooms = 15;
global.extraRooms = choose(1,1,2);
//global.extraRooms = 2;
if global.currentchapter = 2 {
    global.maxRooms = 15;
}
if global.currentchapter = 3 {
    global.maxRooms = 18;
}
if global.currentchapter = 4 {
    global.maxRooms = 15;
}

global.chapterRooms = global.maxRooms;
global.maxRooms += global.extraRooms;

global.strFields = 0;
global.vitFields = 0;
global.essFields = 0;
global.dexFields = 0;
global.perFields = 0;
global.staFields = 0;

global.spiritRoom = 0;
global.evilSpiritRoom = 0;

global.chaptertime = 0;

var i = 0;
var j = 0;

for (i = 0; i <= 49; i++) {
	for (j = 0; j <= FLOOR_VALUES.COUNT-1; j++) {	
		global.floor[i,j] = 0;
	}
}

for (i = 0; i < 5; i++) {
	for (j = 0; j < 5; j++) {	
		miniMap[i,j] = -1;	
	}
}

nextRoomType = "Boss"
currRoomX = 0;
currRoomY = 0;
nextRoomX = 0;
nextRoomY = 0;

roomAttempt = 0;
startOver = 0;

loading = 1;

global.bosstimer = 0;

//show_debug_message("floor_layout_control in")
///show_debug_message("maxrooms: " + string(global.maxRooms))
//show_debug_message("chapterrooms: " + string(global.chapterRooms))
//show_debug_message("extrarooms: " + string(global.extraRooms))

if global.loadrun = 0 || global.doneLoading = 1 {

    for (i = 0; i <= 49; i++) {
    	global.floor[i, FLOOR_VALUES.TYPE] = "Spawn"; // Room Type
    	global.floor[i, FLOOR_VALUES.X_POS] = 0; // Map X Position
    	global.floor[i, FLOOR_VALUES.Y_POS] = 0; // Map Y Position
    	global.floor[i, FLOOR_VALUES.SIZE] = 1024; // Room Size
    	global.floor[i, FLOOR_VALUES.BACKGROUND] = spr_flash_base_g; // Room Background
    	global.floor[i, FLOOR_VALUES.X_OFFSET] = 0; // Room X Offset
    	global.floor[i, FLOOR_VALUES.Y_OFFSET] = 0; // Room Y Offset
    	global.floor[i, FLOOR_VALUES.ITEM_X_BOSS] = ""; // Boss Type or Item Type
    	global.floor[i, FLOOR_VALUES.ITEM_SECOND_X_CHAMP] = ""; // Boss Champ or Second Item
    	global.floor[i, FLOOR_VALUES.ITEM_THIRD_X_BBOOST] = ""; // Boss Boost or Third Item
    	for(j = 10; j <= FLOOR_VALUES.COUNT; j++) {
    		global.floor[i, j] = "";
    	}
    	global.floor[i, FLOOR_VALUES.BOSS] = BOSS_TYPE.WALL_WATCHER;
    	global.floor[i, FLOOR_VALUES.CHAMPION] = 0;
    	global.floor[i, FLOOR_VALUES.BOSS_BOOST] = 0;
    	global.floor[i, FLOOR_VALUES.DIFFICULTY] = 0;
    	global.floor[i, FLOOR_VALUES.GOOD_SPIRIT] = BOSS_TYPE.WALL_WATCHER;
    	global.floor[i, FLOOR_VALUES.BAD_SPIRIT] = BOSS_TYPE.WALL_WATCHER;
    	global.floor[i, FLOOR_VALUES.BOSS_2] = BOSS_TYPE.WALL_WATCHER;
    	global.floor[i, FLOOR_VALUES.CHAMPION_2] = 0;
    	global.floor[i, FLOOR_VALUES.BOSS_BOOST_2] = 0;
    	global.floor[i, FLOOR_VALUES.BOSS_3] = BOSS_TYPE.WALL_WATCHER;
    	global.floor[i, FLOOR_VALUES.CHAMPION_3] = 0;
    	global.floor[i, FLOOR_VALUES.BOSS_BOOST_3] = 0;
    	global.floor[i, FLOOR_VALUES.VISITED] = false;
    }

	nextRoomType = "Boss"
	currRoomX = 0;
	currRoomY = 0;
	nextRoomX = 0;
	nextRoomY = 0;

	roomAttempt = 0;
	startOver = 0;

	loading = 1;

	// Floor Layout Generation
	scr_Floor_Position_Generation();

}

