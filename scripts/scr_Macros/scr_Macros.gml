// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

#macro GAME_VERSION "27"

// in the format of x.x (ex: "1.0" minor version = x.1.0 full version value)
#macro GAME_MINOR_VERSION "1.1"
#macro GAME_VERSION_BETA "0"

// In game constants
#macro ITEM_HOVER_RANGE 60
#macro TELEPORT_BASE_COST 40

#macro CURRENT_HEART array_length(Soul_Hearts_Control.heart) - 1
#macro CURRENT_HEART_TYPE Soul_Hearts_Control.heart[CURRENT_HEART].heart_id

#macro NO_SAVE_ROOM {"Boss": true, "Super Boss": true, "Chamber": true, "Boss_Chamber": true, "State": true}