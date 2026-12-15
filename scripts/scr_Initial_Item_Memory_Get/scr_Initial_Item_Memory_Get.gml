// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Initial_Item_Memory_Get(_stacks = 1){
	recollectionString = "You cannot remember";
	recollectionUpgrade = 0;
	recollectionPriceType = spr_Soul_Flash;
	if global.currentchapter = 2 {
		recollectionPriceType = spr_Soul_Feel;
	}
	if global.currentchapter = 3 {
		recollectionPriceType = spr_Soul_Dream;
	}
	if global.currentchapter = 4 {
		recollectionPriceType = spr_Soul_Dream;
	}
	if shop > 0 {
		priceString = string(flashcost);
		//if recollectionPriceType = spr_Soul_Dream {
		//    priceString = string(flashcost);
		//}
	} else {
		priceString = "";
	}
	recollectionExtraStats = "";

	for(v = 0; v < 10; v++) {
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
	}

	scr_Memory_Info_Bank(true);

	if !(is_string(itemVal)) {
		//if global.recollectionWeap[itemVal] >= 1 {
			recollectionUpgrade = global.Weap[itemVal] + 1;

	}
	
	
	itemGroup = string_letters(itemVal);
	var itemNum = string_digits(itemVal);

	if is_string(itemVal) {
    
        switch (itemGroup) {
        	case "A": tempNum = 1 break;
        	case "B": tempNum = 2 break;
        	case "C": tempNum = 3 break;
        	case "D": tempNum = 4 break;
        	case "E": tempNum = 5 break;
        	case "F": tempNum = 6 break;
        	case "G": tempNum = 7 break;
        	case "H": tempNum = 8 break;
        	case "I": tempNum = 9 break;
        	case "J": tempNum = 10 break;
        	case "K": tempNum = 11 break;
        	case "L": tempNum = 12 break;
        	case "M": tempNum = 13 break;
        	case "N": tempNum = 14 break;
        	case "OA": tempNum = 15 break;
        	case "OB": tempNum = 16 break;
        	case "OC": tempNum = 17 break;
        	case "P": tempNum = 18 break;
        	case "Q": tempNum = 19 break;
        	case "R": tempNum = 20 break;
        	case "S": tempNum = 21 break;
        	case "T": tempNum = 22 break;
        	case "U": tempNum = 23 break;
        	case "V": tempNum = 24 break;
        	case "W": tempNum = 25 break;
        	case "XA": tempNum = 26 break;
        	case "XB": tempNum = 27 break;
        	case "XC": tempNum = 28 break;
        }
        
		spriteSize = 0.5;
	}

	itemSpr = spr_Strength_Up_Item;
	spriteSize = 0.5;


	if variable_struct_exists(global.item_stats, string(itemVal)) {
		current_item_stats = variable_struct_get(global.item_stats, string(itemVal))
	
		if variable_struct_exists(current_item_stats, "recollectionSprite") {
			itemSpr = asset_get_index(current_item_stats.recollectionSprite)
			if itemSpr = -1 {
				itemSpr = spr_Soul_Shot_Art;	
			}
		}
	}
}