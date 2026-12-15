// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_String_Keycheck(key){
	///string_keycheck(key);
    var _key = ""
	//Checks the given key and returns it as a string. Also detects vk_constants.
	switch (key) {
		case vk_left: _key = "Left" break;
		case vk_right: _key = "Right" break;
		case vk_up: _key = "Up" break;
		case vk_down: _key = "Down" break;
		case vk_enter: _key = "Enter" break;
		case vk_escape: _key = "Escape" break;
		case vk_space: _key = "Space" break;
		case vk_shift: _key = "Shift" break;
		case vk_control: _key = "Control" break;
		case vk_alt: _key = "Alt" break;
		case vk_backspace: _key = "Backspace" break;
		case vk_tab: _key = "Tab" break;
		case vk_home: _key = "Home" break;
		case vk_end: _key = "End" break;
		case vk_delete: _key = "Delete" break;
		case vk_insert: _key = "Insert" break;
		case vk_pageup: _key = "Page Up" break;
		case vk_pagedown: _key = "Page Down" break;
		case vk_pause: _key = "Pause" break;
		case vk_printscreen: _key = "Printscreen" break;
		case vk_f1: _key = "F1" break;
		case vk_f2: _key = "F2" break;
		case vk_f3: _key = "F3" break;
		case vk_f4: _key = "F4" break;
		case vk_f5: _key = "F5" break;
		case vk_f6: _key = "F6" break;
		case vk_f7: _key = "F7" break;
		case vk_f8: _key = "F8" break;
		case vk_f9: _key = "F9" break;
		case vk_f10: _key = "F10" break;
		case vk_f11: _key = "F11" break;
		case vk_f12: _key = "F12" break;
		case vk_numpad0: _key = "Numpad 0" break;
		case vk_numpad1: _key = "Numpad 1" break;
		case vk_numpad2: _key = "Numpad 2" break;
		case vk_numpad3: _key = "Numpad 3" break;
		case vk_numpad4: _key = "Numpad 4" break;
		case vk_numpad5: _key = "Numpad 5" break;
		case vk_numpad6: _key = "Numpad 6" break;
		case vk_numpad7: _key = "Numpad 7" break;
		case vk_numpad8: _key = "Numpad 8" break;
		case vk_numpad9: _key = "Numpad 9" break;
		case vk_multiply: _key = "Multiply" break;
		case vk_divide: _key = "Divide" break;
		case vk_add: _key = "Add" break;
		case vk_subtract: _key = "Subtract" break;
		case vk_decimal: _key = "Decimal" break;
        default: _key = chr(key) break;
	}

    return _key
}
