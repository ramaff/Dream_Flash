/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

if CURRENT_HEART < 0 {
	exit;
}

if CURRENT_HEART_TYPE != 10 {
	if alarm[0] > 15 {
		alarm[0] = 15	
	}
}