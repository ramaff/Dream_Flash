path_speed = global.itemFieldSpeed[itemOrbit];

//baseDepth = -1;

//scr_Room_Depth(0);

if instance_exists(obj_tutorial_note) {
	exit;	
}


var _selected_add = 0;

if instance_exists(cloud) {
	_selected_add = 50;	
}

if point_distance(x, y, obj_Astral_Indicator.x, obj_Astral_Indicator.y) < (ITEM_HOVER_RANGE + _selected_add) {
	
	if InputPressed(INPUT_VERB.SHOOT) || InputPressed(INPUT_VERB.WARP) {
		event_user(0);	
	}
	
	var _tar_size = 0.66;
	if sprite_get_height(itemSpr) > 164 {
		_tar_size = 0.6;
	}
	
	scr_Item_Recollection_Cloud(16, stacks);
	
	spriteSize = lerp(spriteSize, _tar_size, 0.1);
	image_xscale = spriteSize;
	image_yscale = spriteSize;
} else {
	if instance_exists(cloud) {
		with(cloud) {
			alarm[0] = min(alarm[0], 15);
		}
	}
	var _tar_size = 0.55;
	if sprite_get_height(itemSpr) > 164 {
		_tar_size = 0.5;	
	}
	spriteSize = lerp(spriteSize, _tar_size, 0.1);
	image_xscale = spriteSize;
	image_yscale = spriteSize;
}

