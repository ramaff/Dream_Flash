// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_Settings_Menu_Cursor_Setup(){
	
	instance_destroy(obj_Dream_Cursor)
	var _cursor = instance_create_depth(x,y,-1000000,obj_Dream_Cursor);

    instance_create_depth(0,0,-2,obj_new_settings_menu)

}