global.floor[global.currentroom,FLOOR_VALUES.SIZE] = floor(global.floor[global.currentroom,FLOOR_VALUES.SIZE] / 128) * 128;

instance_create_depth((room_width / 2) + global.soulSpawnXAdd,(room_height / 2) + global.soulSpawnYAdd,-1, obj_Basic_Soul);

scr_Wall_Form();

global.bosscount = 0;
global.bossval = 0;

global.itemcount = 0;

global.orbit[0] = 0;
global.orbit[1] = 0;
global.orbit[2] = 0;
global.orbit[3] = 0;
global.orbit[999] = -1000;


if global.OA[5] > 0 and array_length(global.OA5rooms[global.currentroom]) > 0 {
	scr_OA05();
	exit;
}

field = global.floor[global.currentroom,FLOOR_VALUES.TYPE];
for(i = 1; i <= 13; i++) {
    item[i] = global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + i - 1];
}

scr_Item_Spawn(field, item[1], item[2], item[3], item[4], item[5], item[6], item[7], item[8], item[9], item[10], item[11], item[12], item[13]);

if scr_Room_Leavable() {
    scr_Room_End();
}

scr_Stat_Field_Chain_Check(); // this causes a memory leak, don't do it every step
// still not sure why either

