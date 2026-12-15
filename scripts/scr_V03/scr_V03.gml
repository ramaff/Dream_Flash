function scr_V03() {
	// Room Change Variables

	// New: Change Floor object is the location now (Specifically alarm 1)

	if global.V[3] > 0 {
		var bstat = 1 + irandom(5);
		var sstat = 1 + irandom(2);
		var sstat2 = 1 + irandom(2);
	
        switch (bstat) {
        	case 1: global.soulstrength += 4 break;
            case 2: global.soulvitality += 4 break;
            case 3: global.soulessence += 4 break;
            case 4: global.souldexterity += 4 break;
            case 5: global.soulperception += 4 break;
            case 6: global.soulstate += 4 break;
        }
        scr_Stat_Up_Indication(bstat)

        switch (sstat) {
        	case 1: global.soulhope += 4 break;
            case 2: global.soulbliss += 4 break;
            case 3: global.soulassurance +=4 break;
        }
        scr_Stat_Up_Indication(6+sstat)
	
        switch (sstat2) {
        	case 1: global.soulloathing += 4 break;
            case 2: global.soulparanoia += 4 break;
            case 3: global.souldespair += 4 break;
        }
        scr_Stat_Up_Indication(9+sstat2)
        
	}

}
