function scr_boss_attack_end_check(){
	if active_attack_duration <= 0 { 
		if attack_repeat > 0 {
			attack_repeat--;
			active_attack_delay = 0
			active_attack_cooldown = 0
		} else {
			active_attack = 0;
		}
	}
}