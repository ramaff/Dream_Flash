// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Item_Memory_Count(itemVal){
	
	var recoGroup = string_letters(itemVal);
	var recollectionCount = 0;
    
    var _group = "recollection"+recoGroup
    if variable_struct_exists(global,_group){
        recollectionCount = global[$ _group][string_digits(itemVal)]
    }
    
	return recollectionCount;


}