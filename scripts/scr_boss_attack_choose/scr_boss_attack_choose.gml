function scr_boss_attack_choose(_attacks, _minion_attacks=[]){

	if attack_repeat <= 0 {
		if !scr_Over_Minion_Count() {
			_attacks = array_concat(_attacks, _minion_attacks)
		}
		var _ind = irandom(array_length(_attacks)-1)
		active_attack = _attacks[_ind];
	}
	return active_attack

}