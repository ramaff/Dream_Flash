/// Location: State Power Up
function scr_F08() {

	if global.F[8] > 0 {
		var statup = 0; 
		repeat(global.F[8]) {
			statup = 1 + irandom(4);
            switch (statup) {
            	case 1: global.soulstrength += 2 break;
                case 2: global.soulvitality += 2 break;
                case 3: global.soulessence += 2 break;
                case 4: global.souldexterity += 2 break;
                case 5: global.soulperception += 2 break;
            }

			scr_Stat_Up_Indication(statup)
		}
	}

}
