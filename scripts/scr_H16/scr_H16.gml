function scr_H16(_damage_amount, _defense_amount) {
	// Location Damage Calculation Event

	if CURRENT_HEART > 0 {
		if CURRENT_HEART_TYPE = 16 {

            //added max to make value not go under zero which could crash the game
			var heartredirect = irandom(CURRENT_HEART);
			var _real_dmg = (_damage_amount - _defense_amount)
			var _jello_damage_amount = ((0.25 / global.soulheartboost) * _real_dmg) + 1;
			
			if heartredirect != CURRENT_HEART {
			    scr_Update_Soul_Health(obj_Soul_Parent.shealth - _real_dmg, heartredirect);
				return _jello_damage_amount
			}
  
            
		}
	}
    
    return _damage_amount

}
