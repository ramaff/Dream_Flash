// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Assign_Memory(){
	recollectionString = "You cannot remember";
	recollectionSprite = spr_Recollection_Unknown_Weapon_Icon;
	recollectionPower = -999;
	recollectionEssence = -999;
	recollectionRecharge = -999;
	recollectionSpeed = -999;
	recollectionLifespan = -999;
	recollectionAccuracy = -999;
	recollectionExtraStats = "????";
	recollectionDescription = "????"
	recollectionCount = 0;
	recollectionComplexity = "Low";

	recollectionChamp = 0;
	recollectionPalette = spr_Wall_Watcher_Palette;

	for(var v = 0; v < 10; v++) {
		recollectionBSprite[v] = spr_Recollection_Unknown_Boss_Icon;
		recollectionBString[v] = "You cannot remember";
		recollectionHealth1[v] = -999;
		recollectionHealth2[v] = -999;
		recollectionDefense1[v] = -999;
		recollectionDefense2[v] = -999;
		recollectionDanger[v] = -999;
		recollectionImaginaryResist[v] = -999;
		recollectionSharpResist[v] = -999;
		recollectionExplosiveResist[v] = -999;
		recollectionMagicResist[v] = -999;
		recollectionEnergyResist[v] = -999;
		recollectionPaletteIndex[v] = v;
	}

	if global.recollectCategory = "Items" {
	   recollectionSprite = spr_Recollection_Unknown_Weapon_Icon;
	}
	if global.recollectCategory = "Bosses" {
	   recollectionSprite = spr_Recollection_Unknown_Boss_Icon;
	}
	if global.recollectCategory = "State" {
	   recollectionSprite = spr_Recollection_State_Icon;
	}
	scr_Memory_Info_Bank();
	//draw_text(x,y, recollectionString);

	if is_string(itemVal) {
	    var itemNum = string_digits(itemVal);
	    var itemGroup = string_letters(itemVal);
	    var tempNum = 0;
    
        switch (itemGroup) {
        	case "A": tempNum = 1 break;
        	case "B": tempNum = 2 break;
        	case "C": tempNum = 3 break;
        	case "D": tempNum = 4 break;
        	case "E": tempNum = 5 break;
        	case "F": tempNum = 6 break;
        	case "G": tempNum = 7 break;
        	case "H": tempNum = 8 break;
        	case "J": tempNum = 9 break;
        	case "K": tempNum = 10 break;
        	case "M": tempNum = 11 break;
        	case "R": tempNum = 12 break;
        }
    
		image_index = tempNum;
	}

	if global.recollectCategory = "State" {
		var recoNum = string_digits(itemVal);
		recollectionCount = global.recollectionState[recoNum];
	}
	/*
	if global.recollectCategory = "Information" {
	}
    */
}