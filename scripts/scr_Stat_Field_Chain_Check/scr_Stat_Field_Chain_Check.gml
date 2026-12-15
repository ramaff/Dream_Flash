// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Stat_Field_Chain_Check(){
	
	if instance_exists(obj_Item_Parent) {
		exit;
	}
	
	if global.floor[global.currentroom,FLOOR_VALUES.TYPE] != "Super Boss" || (global.currentchapter = 4 and global.floor[global.currentroom,FLOOR_VALUES.TYPE] == "Super Boss") {
		scr_Stat_Field_Check();
		if global.floor[global.currentroom,FLOOR_VALUES.TYPE] != "Normal" and instance_number(obj_Item_Parent) = 0 {
			scr_Stat_Field_Spawn();
		}
		if instance_number(obj_Item_Parent) = 0 and instance_number(obj_Potential_For_Anything) = 0 {
		    global.floor[global.currentroom,FLOOR_VALUES.TYPE] = "Normal"
		}
	}
}