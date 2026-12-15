function scr_Soul_Stat_Cloud() {
	//draw_self();
	//draw_sprite(spr_Recollection_Hover_Cloud,0,x,y);
	
	recollectionDescription = "Each level represents one item from the "
	var _desc_add = ""

    switch (stat) {
    	case 1: recollectionString = "STRENGTH" _desc_add = "Usually increasing the damage you deal to bosses." break;
    	case 2: recollectionString = "VITALITY" _desc_add = " Usually increasing the health of the soul." break;
    	case 3: recollectionString = "ESSENCE" _desc_add = "Usually increasing the essence regen of the soul." break;
    	case 4: recollectionString = "DEXTERITY" _desc_add = "Usually increasing the speed and firerate of the soul." break;
    	case 5: recollectionString = "PERCEPTION" _desc_add = "Usually increasing your warp rate, and lowering weapon drain rate." break;
    	case 6: recollectionString = "STATE" _desc_add = "Usually increasing transformation duration and recharge rate." break;
    	case 7: recollectionString = "DESPAIR" _desc_add = "Usually increasing the difficulty and damage bosses deal to the soul." break;
    	case 8: recollectionString = "PARANOIA" _desc_add = "Usually increasing the unpredicability and fire rate of bosses." break;
    	case 9: recollectionString = "LOATHING" _desc_add = "Usually increasing the damage the soul and bosses do to each other." break;
    	case 10: recollectionString = "ASSURANCE" _desc_add = "Usually increasing the fire rate of the soul and bosses." break;
    	case 11: recollectionString = "BLISS" _desc_add = "Usually increasing the health and essence regen of the soul." break;
    	case 12: recollectionString = "HOPE" _desc_add = "Usually increasing the potential of the soul's future items." break;
    }
	
	recollectionDescription += string_lower(recollectionString)
	recollectionDescription += " pool. "
	recollectionDescription += _desc_add
    
	recollectionUpgrade = 0;
	priceString = "";
	recollectionMirror = 2;

	with instance_create_depth(x,y,depth-1,obj_In_Game_Recollection_Cloud) {
		target = other.id
		xx_offset = 200;
		yy_offset = 125;
		event_user(0)
		
		image_alpha = 1;

	    recollectionMirror = other.recollectionMirror;
	    recollectionString = other.recollectionString;
	    priceString = other.priceString;
	    recollectionUpgrade = other.recollectionUpgrade;
		recollectionDescription = other.recollectionDescription;
	}



}
