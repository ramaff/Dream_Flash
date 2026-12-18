function scr_boss_attack_hold_wobble(_hold_frame, _wobble_range=2, _wobble_time=0.4){
	if image_index = _hold_frame {
		scr_Boss_Wobble("Horizontal", _wobble_range, _wobble_time, 0)	
	}
}