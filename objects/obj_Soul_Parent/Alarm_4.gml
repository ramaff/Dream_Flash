alarm[4] = 5;

if CURRENT_HEART < 0 {
	exit;
}

scr_H14();

var cHeart = CURRENT_HEART_TYPE
if cHeart = 17 {
	scr_H17_Pool();	
}

scr_U08();
scr_P08();
scr_Q01();

if scr_State_Active_Check("Bleeding") and speed > 4 {
	scr_After_Image(20, false, true)	
}