function scr_H13() {
	// Location: Soul Step Check

	if CURRENT_HEART >= 0 {
		if CURRENT_HEART_TYPE = 13 {
			sdelayregenfactor = sdelayregenfactor * global.soulheartboost * ((Soul_Hearts_Control.heart[CURRENT_HEART].max_health + smaxhealth) / (Soul_Hearts_Control.heart[CURRENT_HEART].health + smaxhealth));
			smovefactor = smovefactor * global.soulheartboost * ((Soul_Hearts_Control.heart[CURRENT_HEART].max_health + (smaxhealth * 2)) / (Soul_Hearts_Control.heart[CURRENT_HEART].health + (smaxhealth * 2)));
			senergyregenfactor = senergyregenfactor * global.soulheartboost * ((Soul_Hearts_Control.heart[CURRENT_HEART].max_health + (smaxhealth * 2)) / (Soul_Hearts_Control.heart[CURRENT_HEART].health + (smaxhealth * 2)));
		}
	}


}
