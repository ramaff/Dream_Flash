function scr_Memory_Info_Bank(_item = false) {
	recollectionSize = 1;
	if is_string(itemVal) {
	    recoNum = string_digits(itemVal);
	    recoGroup = string_letters(itemVal);
    
        switch (recoGroup) {
        	case "Boss": recollectionCount = global.recollectionBoss[recoNum] break;
        	case "A": recollectionCount = global.recollectionA[recoNum] break;
        	case "B": recollectionCount = global.recollectionB[recoNum] break;
        	case "C": recollectionCount = global.recollectionC[recoNum] break;
        	case "D": recollectionCount = global.recollectionD[recoNum] break;
        	case "E": recollectionCount = global.recollectionE[recoNum] break;
        	case "F": recollectionCount = global.recollectionF[recoNum] break;
        	case "G": recollectionCount = global.recollectionG[recoNum] break;
        	case "H": recollectionCount = global.recollectionH[recoNum] break;
        	case "I": recollectionCount = global.recollectionI[recoNum] break;
        	case "J": recollectionCount = global.recollectionJ[recoNum] break;
        	case "K": recollectionCount = global.recollectionK[recoNum] break;
        	case "L": recollectionCount = global.recollectionL[recoNum] break;
        	case "M": recollectionCount = global.recollectionM[recoNum] break;
        	case "N": recollectionCount = global.recollectionN[recoNum] break;
        	case "OA": recollectionCount = global.recollectionOA[recoNum] break;
        	case "OB": recollectionCount = global.recollectionOB[recoNum] break;
        	case "OC": recollectionCount = global.recollectionOC[recoNum] break;
        	case "P": recollectionCount = global.recollectionP[recoNum] break;
        	case "Q": recollectionCount = global.recollectionQ[recoNum] break;
        	case "R": recollectionCount = global.recollectionR[recoNum] break;
        	case "S": recollectionCount = global.recollectionS[recoNum] break;
        	case "T": recollectionCount = global.recollectionT[recoNum] break;
        	case "U": recollectionCount = global.recollectionU[recoNum] break;
        	case "V": recollectionCount = global.recollectionV[recoNum] break;
        	case "W": recollectionCount = global.recollectionW[recoNum] break;
        	case "XA": recollectionCount = global.recollectionXA[recoNum] break;
        	case "XB": recollectionCount = global.recollectionXB[recoNum] break;
        	case "XC": recollectionCount = global.recollectionXC[recoNum] break;
        }
        
	} else {
	    recollectionCount = global.recollectionWeap[itemVal];
	}
	
	scr_Weapon_Memory(_item);
	scr_Item_Memory(_item);
	scr_Boss_Memory();
	
	scr_State_Memory();
	scr_Information_Memory();


}
