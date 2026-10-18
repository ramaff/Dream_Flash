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

bossSpawn = 0;

field = global.floor[global.currentroom,FLOOR_VALUES.TYPE];
for(i = 1; i <= 13; i++) {
    item[i] = global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + i - 1];
}

if !(instance_exists(obj_Environmental_Control)) {
	instance_create_depth(x,y,10, obj_Environmental_Control);	
}

scr_Item_Spawn(field, item[1], item[2], item[3], item[4], item[5], item[6], item[7], item[8], item[9], item[10], item[11], item[12], item[13]);

complete = false;