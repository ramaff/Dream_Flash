function scr_Room_Change_Actions() {
	scr_Heart_Respawn();
	
    var _size = global.floor[global.currentroom,FLOOR_VALUES.SIZE]
	global.roomSizeX = _size
	global.roomSizeY = _size

	scr_Room_Change_Variables();

	var roomType = global.floor[global.currentroom,FLOOR_VALUES.TYPE];

	scr_Soul_Stat_Store();

	part_particles_clear(global.psystem);

	if roomType != "Boss" and roomType != "Super Boss" and roomType != "Chamber" and roomType != "State" {
	    scr_Save();
	}
	
	scr_Mini_Map_Update();

}
