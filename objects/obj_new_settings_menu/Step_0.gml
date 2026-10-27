if using_controller == false{
    if InputDeviceGetAnyGamepadConnected(){
        using_controller = true
    }
}
else{
    if mouse_moved>0{
        mouse_moved--
    }
    else {
        if InputDeviceGetAnyGamepadConnected()==false{
            using_controller = false
        }
        if InputMouseMoved(){
            mouse_moved = 60
            using_controller = false
        }
    }
}

if gui_wait>0
    gui_wait--

if current_menu == SETTING_MENUS.MAIN{
    main_menu.step()
}

if (InputReleased(INPUT_VERB.PAUSE) || InputReleased(INPUT_VERB.CANCEL)) and gui_wait == 0 and current_input_change == -1{
    if current_menu == SETTING_MENUS.MAIN{
        if parent.object_index == obj_title_menu{
            parent.gui_wait = 5
            parent.current_menu = TITLE_MENUS.MAIN
        }
        instance_destroy()
    }
    else {
        buttons_list = -1
    	current_menu = SETTING_MENUS.MAIN
        gui_wait = 5
        buttons_yscroll = 0
        keybind_menu.on_reset = false
        keybind_menu.scroll_pos = 0
        keybind_menu.scroll_dragging = false
        current_input_change = -1
        last_button = -1
        current_button = -1
        slider_grabbed = -1
        scr_Save_Options()
        InputDeviceSetRebinding(InputPlayerGetDevice(), false)
    }
}

if buttons_list != -1
    step_buttons()