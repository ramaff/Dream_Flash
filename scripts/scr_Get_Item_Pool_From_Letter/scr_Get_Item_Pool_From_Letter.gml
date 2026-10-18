// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Get_Item_Pool_From_Letter(pool){
	
	var pool_name = global.a_item_pool;
    
    var _gname = string_lower(pool)+"item_pool"
    if variable_struct_exists(global,_gname){
        pool_name = global[$ _gname]
    }
    
	return pool_name;

}