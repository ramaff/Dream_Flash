// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Pool_Pick(pool){
	var itemtype = "00";
	if ds_list_empty(pool) {
		scr_Pool_Refill(pool);
	}

	ds_list_shuffle(pool);
	itemtype = ds_list_find_value(pool, 0);
	ds_list_delete(pool, 0);
	
	return itemtype;
}