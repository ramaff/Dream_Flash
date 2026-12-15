/// Location: Heart Loss Event in Heart Control
function scr_L04() {
	var statup = 0;
	
	if global.L[4] > 0 {
		repeat(global.L[4]) {
			statup = 1 + irandom(5);

            switch (statup) {
            	case 1: global.soulstrength += 2 break;
                case 2: global.soulvitality += 2 break;
                case 3: global.soulessence += 2 break;
                case 4: global.souldexterity += 2 break;
                case 5: global.soulperception += 2 break;
                case 6: global.soulstate += 2 break;
            }
		
			scr_Stat_Up_Indication(statup)
		}
	}

}
