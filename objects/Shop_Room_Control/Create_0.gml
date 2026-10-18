//with (other) {

global.floor[global.currentroom,FLOOR_VALUES.SIZE] = floor(global.floor[global.currentroom,FLOOR_VALUES.SIZE] / 128) * 128;

instance_create_depth((room_width / 2) + global.soulSpawnXAdd,(room_height / 2) + global.soulSpawnYAdd,-1, obj_Basic_Soul);

scr_Wall_Form();

global.bosscount = 0;
global.bossval = 0;

global.itemcount = 0;

global.itemFieldSpeed[0] = 0.25;
global.itemFieldSpeed[1] = 0.25;
global.itemFieldSpeed[2] = 0.25;
global.itemFieldSpeed[3] = 0.25;
global.itemFieldSpeed[500] = 0.25;
global.itemFieldSpeed[999] = 0.25;

global.orbit[0] = 0;
global.orbit[1] = 0;
global.orbit[2] = 0;
global.orbit[3] = 0;
global.orbit[999] = -1000;

field = global.floor[global.currentroom,FLOOR_VALUES.TYPE];
for(i = FLOOR_VALUES.ITEM_X_BOSS; i <= FLOOR_VALUES.ITEM_SHOP_3; i++){
    if string_digits(global.floor[global.currentroom,i]) = global.floor[global.currentroom,i] {
        global.floor[global.currentroom,i] = real(global.floor[global.currentroom,i]);
    }   
}
for(i = 1; i <= 10; i++) {
    item[i] = global.floor[global.currentroom,FLOOR_VALUES.ITEM_X_BOSS + i - 1];
}

scr_Shop_Item_Spawn(field, item[1], item[2], item[3], item[4], item[5], item[6], item[7], item[8], item[9], item[10]);

//scr_Shop_Items_Spawn();

//}
scr_Tutorial_Note_Spawn("shop")

scr_Room_End();
