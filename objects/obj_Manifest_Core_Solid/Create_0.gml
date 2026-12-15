boost = global.boost;
champ = global.champ;

bossValue = 20;
scr_Boss_Stats_Setup();

currentphase = 2;

bossdefense -= 25;
bossmaxhealth = bossmaxhealth2;
bosshealth = bossmaxhealth;

//image_speed = 0;
image_index = 0;

scr_Boss_Size_Setup(0.5);

difficulty = global.floor[global.currentroom,FLOOR_VALUES.DIFFICULTY];