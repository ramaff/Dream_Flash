function scr_H14() {

	if CURRENT_HEART >= 0 {
		if CURRENT_HEART_TYPE = 14 {
			if instance_exists(obj_Boss_Parent) {
				scr_Beast_Maw_Use();
			}
		}
	}

}
