enum SETTING_MENUS {
    MAIN,
    GAMEPLAY,
    KEY_BINDINGS,
    AUDIO,
    VISUAL,
    CONTROLLER
}

enum SETTINGS_BUTTON {
    TOGGLE,
    SELECTION,
    SLIDER,
    BIND,
    RESOLUTION
}

buttons_list = -1

Buttons = function() constructor {
    type = []
    number = 0
    data = []
    
    static add_bind_button = function (_text,_key_variable,_key_verb = -1,_update = -1){
        number++
        array_push(type,SETTINGS_BUTTON.BIND)
        array_push(data,{text:_text,variable:_key_variable,verb:_key_verb,update:_update})
        
        return self
    }
    static add_toggle = function (_text,_variable_name,_update = -1){
        number++
        array_push(type,SETTINGS_BUTTON.TOGGLE)
        array_push(data,{text:_text,variable:_variable_name,update: _update})
        
        return self
    }
    static add_selection = function (_text,_variable_name,_values,_value_names,_update = -1){
        number++
        array_push(type,SETTINGS_BUTTON.SELECTION)
        var _data = {text:_text,variable:_variable_name,values:_values,value_names:_value_names,current_value:0,update: _update}
        
        for (var i = 0; i < array_length(_values); i++) {
        	if global[$ _variable_name] == _values[i]{
                _data.current_value = i
                break;
            }
        }
        
        array_push(data,_data)
        
        return self
    }
    static add_slider = function (_text,_variable_name,_update = -1){
        number++
        array_push(type,SETTINGS_BUTTON.SLIDER)
        var _data = {text:_text,variable:_variable_name,position:global[$ _variable_name],update: _update}
        array_push(data,_data)
        
        return self
    }
    static add_resolution_button = function (_update){
        number++
        array_push(type,SETTINGS_BUTTON.RESOLUTION)
        var _data = {text:"RESOLUTION",update:_update}
        
        array_push(data,_data)
    }
}

current_input_change = -1
current_button = -1
last_button = -1
slider_grabbed = -1
buttons_yscroll = 0

current_menu = SETTING_MENUS.MAIN

main_menu = {}
main_menu.text = ["GAMEPLAY","KEY BINDINGS","AUDIO","VISUAL","CONTROLLER"]
main_menu.type = [SETTING_MENUS.GAMEPLAY,SETTING_MENUS.KEY_BINDINGS,SETTING_MENUS.AUDIO,SETTING_MENUS.VISUAL,SETTING_MENUS.CONTROLLER]
main_menu.xpos = camera_get_view_x(view) + camera_get_view_width(view) / 2 - 160
main_menu.ypos = camera_get_view_y(view) + camera_get_view_height(view) / 2
main_menu.selected = -1
main_menu.width = 293
main_menu.height = 82
main_menu.spacing = 104
main_menu.number = array_length(main_menu.text)
main_menu.ypos -= main_menu.spacing * main_menu.number/2
main_menu.step = function (){
    if using_controller{
        if main_menu.selected == -1
            main_menu.selected = 0
        
        if InputPressed(INPUT_VERB.DOWN){
            main_menu.selected++
        }
        if InputPressed(INPUT_VERB.UP){
            main_menu.selected--
        }
        
        if main_menu.selected < 0{
            main_menu.selected = main_menu.number-1
        }
        if main_menu.selected > main_menu.number-1{
            main_menu.selected = 0
        }
    }
    else {
    	main_menu.selected = -1
    }
    
    var _ypos = main_menu.ypos
    var _xpos = main_menu.xpos
    var _w = main_menu.width
    var _h = main_menu.height
    var _selected = main_menu.selected
    
    for (var i = 0; i < main_menu.number; i++) {
        var _mx = mouse_x
        var _my = mouse_y
        
    	if point_in_rectangle(_mx,_my,_xpos,_ypos,_xpos+_w,_ypos+_h){
            main_menu.selected = i
        }
        
        _ypos += main_menu.spacing
    }
    
    if ((InputPressed(INPUT_VERB.ACCEPT) and using_controller) or (main_menu.selected != -1 and mouse_check_button_pressed(mb_left))) and gui_wait == 0{
        gui_wait = 5
        var _tp = main_menu.type[main_menu.selected]
        current_menu = _tp
        current_button = -1
        current_input_change = -1
        keybind_menu.on_reset = false
        switch (_tp) {
        	case SETTING_MENUS.GAMEPLAY: buttons_list = gameplay_menu.buttons break;
            case SETTING_MENUS.KEY_BINDINGS: buttons_list = keybind_menu.buttons break;
        	case SETTING_MENUS.AUDIO: buttons_list = audio_menu.buttons break;
            case SETTING_MENUS.VISUAL: buttons_list = visual_menu.buttons break;
        	case SETTING_MENUS.CONTROLLER: buttons_list = controller_menu.buttons break;
        }
    }
    
}
main_menu.draw = function (){
    var _ypos = main_menu.ypos
    var _xpos = main_menu.xpos
    var _w = main_menu.width
    var _h = main_menu.height
    var _selected = main_menu.selected
    
    draw_set_halign(fa_middle)
    draw_set_valign(fa_center)
    draw_set_font(Crit_Font)
    for (var i = 0; i < main_menu.number; i++) {
    	draw_sprite_stretched(spr_New_Button,_selected == i,_xpos,_ypos,_w,_h)
        
        draw_text(_xpos+_w/2,_ypos+_h/2,main_menu.text[i])
        
        _ypos+= main_menu.spacing
    }
    draw_set_valign(fa_top)
    draw_set_halign(fa_left)
}

gameplay_menu = {}
var _btn = new Buttons()
    _btn.add_toggle("PAUSE ON WINDOW LOSING FOCUS","gameFocusPause")
    _btn.add_selection("DISPLAY BOSS DAMAGE VALUE","gameDamageDisplay",[0,1,2],["NONE","NUMBER","DECIMALS"])
    _btn.add_toggle("STAT LEVEL UP CAMERA LOCK","level_up_camera_lock")
    _btn.add_slider("SCREENSHAKE AMOUNT","gameScreenShake")
gameplay_menu.buttons = _btn

keybind_menu = {
    buttons: -1,
    on_reset: false,
    reset_x: camera_get_view_x(view) + camera_get_view_width(view) - 160 - 32,
    reset_y: camera_get_view_y(view) + camera_get_view_height(view) - 64,
    scroll_x: camera_get_view_x(view) + 32,
    scroll_y: camera_get_view_y(view) + camera_get_view_height(view)/2,
    scroll_dragging: false,
    scroll_pos: 0
}

var _btn_1 = new Buttons()
    _btn_1.add_bind_button("MOVE LEFT","gameMoveLeft",INPUT_VERB.LEFT)
    _btn_1.add_bind_button("MOVE DOWN","gameMoveDown",INPUT_VERB.DOWN)
    _btn_1.add_bind_button("MOVE RIGHT","gameMoveRight",INPUT_VERB.RIGHT)
    _btn_1.add_bind_button("MOVE UP","gameMoveUp",INPUT_VERB.UP)
    _btn_1.add_bind_button("Imagine Weapon","gamePressShoot",INPUT_VERB.SHOOT)
    _btn_1.add_bind_button("Teleport","gamePressTeleport",INPUT_VERB.WARP)
    _btn_1.add_bind_button("Weapon Swap Down","gameWeaponSwapDown",INPUT_VERB.W_LEFT)
    _btn_1.add_bind_button("Weapon Swap Up","gameWeaponSwapUp",INPUT_VERB.W_RIGHT)
    _btn_1.add_bind_button("Expand Map","gameMapExpand")

keybind_menu.buttons = _btn_1

audio_menu = {
    buttons: -1
}

var _btn_2 = new Buttons()
    _btn_2.add_slider("SOUND","gameSound")
    _btn_2.add_slider("MUSIC","gameMusic")
audio_menu.buttons = _btn_2

visual_menu = {
    buttons: -1
}

update_resolution = function (_change){
    
    var ww = camera_get_view_width(view);
    var wh = camera_get_view_height(view);
    
    var size = 0;
    
    if camcon.window_scale = 1 {
        size = 0;
    }
    size = round((camcon.window_scale - 1) * 6)
    
    if _change == 1{
        size++
    }
    else{
        size--
    }
    
	size = size mod 11
	if size < 0 {
		size += 11;
	}

   scr_Game_Zoom((540 + (90 * size))/540);
	if instance_exists(obj_Bloom_Control) {
		with(obj_Bloom_Control) {
			scr_Room_Effect_Step()
		}
	}
    
}

update_fullscreen = function (){
        window_set_fullscreen(global.gameFullscreen)
}

update_glow = function (){
    with obj_Bloom_Control{
        scr_Room_Effect_Step()
    }
}

input_reset = function (){
    InputBindingsReset(true)
	
	global.gameMoveLeft = "A";
	global.gameMoveDown = "S";
	global.gameMoveRight = "D";
	global.gameMoveUp = "W";
	global.gamePressShoot = "mb_left";
	global.gamePressTeleport = "mb_right";
	global.gameWeaponSwapDown = "C";
	global.gameWeaponSwapUp = "Z";
	global.gameMapExpand = "M";
}

update_graphics = function (){
    scr_Game_Zoom(camcon.window_scale);
	
	if instance_exists(obj_Bloom_Control) {
		with(obj_Bloom_Control) {
			scr_Room_Effect_Step()
		}
	}
}

var _btn_3 = new Buttons()
    _btn_3.add_resolution_button(update_resolution)
    _btn_3.add_toggle("FULLSCREEN","gameFullscreen",update_fullscreen)
    _btn_3.add_slider("Glow Effect","gameBloomShader",update_glow)
    _btn_3.add_selection("Graphic Quality","gameGraphics",["Low","High"],["Low","High"],update_graphics)
    _btn_3.add_slider("Particle Amount","gameParticles")

visual_menu.buttons = _btn_3

controller_menu = {
    buttons: -1
}

var _btn_4 = new Buttons()
    _btn_4.add_selection("CONTROLLER MOVEMENT TYPE","game_controller_gryo",[0,1],["LINEAR","GYROSCOPIC"])
    _btn_4.add_slider("CONTROLLER SENSITIVITYY","game_controller_sensitivity")

controller_menu.buttons = _btn_4

instance_create_depth(-64,-64, depth -1000000, obj_Dream_Cursor);

gui_wait = 5
using_controller = false
mouse_moved = 0

draw_buttons = function (){
    var _x = camera_get_view_x(view) + camera_get_view_width(view) / 2 - 40
    var _y = camera_get_view_y(view) + 104 - buttons_yscroll
    
    if current_menu == SETTING_MENUS.KEY_BINDINGS{
        _y -= main_menu.spacing * 0.5
        
        draw_set_halign(fa_center)
        draw_set_valign(fa_middle)
        
        var _reset_x = keybind_menu.reset_x
        var _reset_y = keybind_menu.reset_y
        
        draw_sprite(spr_New_Button,keybind_menu.on_reset,_reset_x,_reset_y)
        draw_text(_reset_x+80,_reset_y,"Reset to Defaults")
        
        var _scroll_x = keybind_menu.scroll_x
        var _scroll_y = keybind_menu.scroll_y
        var _scroll_star_y = _scroll_y - 200 + 400 * keybind_menu.scroll_pos
        
        draw_sprite(spr_Scroll_Bar_New,0,_scroll_x,_scroll_y)
        draw_sprite_ext(spr_Scroll_Star,0,_scroll_x,_scroll_star_y, 0.5,0.5,0,c_white,1)
    }
    
    draw_set_font(Dream_Flash_Font)
    for (var i = 0; i < buttons_list.number; i++) {
    	var _type = buttons_list.type[i]
        var _data = buttons_list.data[i]
        switch (_type) {
        	case SETTINGS_BUTTON.SELECTION: 
                var _txt = _data.text
                var _cur = _data.current_value
                var _value_text = _data.value_names[_cur]
                draw_set_halign(fa_center)
                draw_set_valign(fa_middle)
                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                draw_sprite_stretched(spr_New_Button,current_button == i,_x-32-_w,_y-32,_w,64)
                draw_text(_x-32-_w/2,_y,_txt)
                
                draw_set_halign(fa_center)
                draw_text(_x+32+80,_y,_value_text)
                
                draw_sprite(spr_Option_Horizontal_Arrow,1,_x+32-16,_y)
                
                var _larrow_x = _x+32-16
                draw_rectangle(_larrow_x-16,_y-16,_larrow_x+16,_y+16,1)
                
                draw_sprite(spr_Option_Horizontal_Arrow,0,_x+32+160+16,_y)
                
                var _rarrow_x = _x+32+160+16
                draw_rectangle(_rarrow_x-16,_y,_rarrow_x+16,_y,1)
                
                draw_rectangle(_x-32-_w,_y-32,_x+32+160+16+32,_y+32,1)
        	break;
            case SETTINGS_BUTTON.SLIDER: 
                var _txt = _data.text
                var _position = _data.position
                draw_set_halign(fa_center)
                draw_set_valign(fa_middle)
                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                draw_sprite_stretched(spr_New_Button,current_button == i,_x-32-_w,_y-32,_w,64)
                draw_text(_x-32-_w/2,_y,_txt)
                
                draw_sprite(spr_Option_Slider_New,0,_x+16,_y)
                draw_sprite_ext(spr_Option_Slider_New,1,_x+16,_y,_position,1,0,c_white,1)
                
                var _slider_x = _x+16
                draw_rectangle(_slider_x,_y-16,_slider_x+256,_y+16,1)
                
                draw_set_halign(fa_left)
                draw_text(_x+32+16+256,_y,round(_position*100))
                
                draw_rectangle(_x-32-_w,_y-32,_x+16+256,_y+32,1)
            break;
            case SETTINGS_BUTTON.TOGGLE: 
                var _txt = _data.text
                draw_set_halign(fa_center)
                draw_set_valign(fa_middle)
                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                draw_sprite_stretched(spr_New_Button,current_button == i,_x-32-_w,_y-32,_w,64)
                draw_text(_x-32-_w/2,_y,_txt)
                
                var _variable = global[$ _data.variable]
                var _txt_toggle = "NO"
                
                if _variable == true{
                    _txt_toggle = "YES"
                }
                else {
                	_txt_toggle = "NO"
                }
                draw_set_halign(fa_center)
                draw_text(_x+32+80,_y,_txt_toggle)
                
                draw_sprite(spr_Option_Horizontal_Arrow,1,_x+32-16,_y)
                
                var _larrow_x = _x+32-16
                draw_rectangle(_larrow_x-16,_y-16,_larrow_x+16,_y+16,1)
                
                draw_sprite(spr_Option_Horizontal_Arrow,0,_x+32+160+16,_y)
                
                var _rarrow_x = _x+32+160+16
                draw_rectangle(_rarrow_x-16,_y-16,_rarrow_x+16,_y+16,1)
                
                draw_rectangle(_x-32-_w,_y-32,_x+32+160+16+32,_y+32,1)
            break;
            case SETTINGS_BUTTON.BIND: 
                var _txt = _data.text
                var _key_var = _data.variable
                var _key_controller = _data.verb
                draw_set_halign(fa_right)
                draw_set_valign(fa_middle)
                draw_text(_x-32,_y,_txt)
                
                var _key = "NONE"
                if using_controller{
                    if _key_controller != -1
                	   _key = InputVerbGetBindingName(_key_controller)
                    else {
                    	_key = string(global[$ _key_var])
                    }
                }
                else {
                    _key = string(global[$ _key_var])
                }
                if current_input_change == i{
                    _key = "PRESS ANY KEY"
                }
                
                var _w = max( string_width(_key)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                draw_sprite_stretched(spr_New_Button,current_button == i,_x+32,_y-32,_w,64)
                
                draw_set_halign(fa_center)
                draw_text(_x+32+_w/2,_y,_key)
                
                draw_rectangle(_x-32-_w,_y-32,_x+32+_w,_y+32,1)
            break;
            case SETTINGS_BUTTON.RESOLUTION: 
                var _txt = _data.text
                draw_set_halign(fa_center)
                draw_set_valign(fa_middle)
                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                draw_sprite_stretched(spr_New_Button,current_button == i,_x-32-_w,_y-32,_w,64)
                draw_text(_x-32-_w/2,_y,_txt)
                
                draw_set_halign(fa_center)
                draw_text(_x+32+80,_y,$"{global.gameResolutionX}x{global.gameResolutionY}")
                
                draw_sprite(spr_Option_Horizontal_Arrow,1,_x+32-16,_y)
                
                var _larrow_x = _x+32-16
                draw_rectangle(_larrow_x-16,_y-16,_larrow_x+16,_y+16,1)
                
                draw_sprite(spr_Option_Horizontal_Arrow,0,_x+32+160+16,_y)
                
                var _rarrow_x = _x+32+160+16
                draw_rectangle(_rarrow_x-16,_y-16,_rarrow_x+16,_y+16,1)
                
                draw_rectangle(_x-32-_w,_y-32,_x+32+160+16+32,_y+32,1)
            break;
        }
        _y += main_menu.spacing
    }
}

step_buttons = function (){
    var _x = camera_get_view_x(view) + camera_get_view_width(view) / 2 - 40
    var _y = camera_get_view_y(view) + 104 - buttons_yscroll
    
    if using_controller{
        
        if keybind_menu.on_reset == false{
            if current_button == -1
                current_button = 0
            
            var _changed = false
            if InputPressed(INPUT_VERB.DOWN) and current_input_change == -1 and gui_wait == 0{
                current_button++
                _changed = true
            }
            if InputPressed(INPUT_VERB.UP) and current_input_change == -1 and gui_wait == 0{
                current_button--
                _changed = true
            }
            
            if _changed{
                if current_button < 0{
                    current_button = buttons_list.number-1
                }
                if current_button > buttons_list.number-1{
                    current_button = 0
                }
            }
        }
        
    }
    else {
        current_button = -1
    }
    
    if current_menu == SETTING_MENUS.KEY_BINDINGS{
        _y -= main_menu.spacing * 0.5
        
        if current_input_change==-1{
            if InputPressed(INPUT_VERB.RIGHT) and gui_wait == 0 and keybind_menu.on_reset == false{
                keybind_menu.on_reset = true
                last_button = current_button
                current_button = -1
                gui_wait = 5
            }
            if InputPressed(INPUT_VERB.LEFT) and gui_wait == 0 and keybind_menu.on_reset == true{
                keybind_menu.on_reset = false
                current_button = last_button
                gui_wait = 5
            }
            
        }
    }
    
    if current_button != -1 and using_controller{
        var _button_type = buttons_list.type[current_button]
        var _button_data = buttons_list.data[current_button]
        var _pressed = false
        var _value = -1
        switch (_button_type) {
        	case SETTINGS_BUTTON.TOGGLE: 
                var _variable = _button_data.variable
                if (InputPressed(INPUT_VERB.LEFT) or InputPressed(INPUT_VERB.RIGHT)) and gui_wait == 0{
                    global[$ _variable] = !global[$ _variable]
                    _pressed = true
                }
            break;
            case SETTINGS_BUTTON.SLIDER: 
                var _variable = _button_data.variable
                if InputPressed(INPUT_VERB.LEFT) and gui_wait == 0{
                    _pressed = true
                    if global[$ _variable]>0{
                        global[$ _variable] = clamp(global[$ _variable]-0.1,0,1.00)
                        _button_data.position = global[$ _variable]
                    }
                }
                if InputPressed(INPUT_VERB.RIGHT) and gui_wait == 0{
                    _pressed = true
                    if global[$ _variable]<1{
                        global[$ _variable] = clamp(global[$ _variable]+0.1,0,1.00)
                        _button_data.position = global[$ _variable]
                    }
                }
            break;
            case SETTINGS_BUTTON.SELECTION: 
                var _variable = _button_data.variable
                var _values = _button_data.values
                
                var _values_count = array_length(_values)
                
                if InputPressed(INPUT_VERB.LEFT) and gui_wait == 0{
                    buttons_list.data[current_button].current_value--
                    _pressed = true
                    _value = -1
                }
                    
                if InputPressed(INPUT_VERB.RIGHT) and gui_wait == 0{
                    buttons_list.data[current_button].current_value++
                    _pressed = true
                    _value = 1
                }
                
                var _curr_value = _button_data.current_value
                
                if _curr_value > _values_count-1{
                    buttons_list.data[current_button].current_value = 0
                    _curr_value = 0
                }
                if _curr_value < 0{
                    buttons_list.data[current_button].current_value = _values_count-1
                    _curr_value = _values_count-1
                }
                _curr_value = _button_data.current_value
                
                global[$ _variable] = _values[_curr_value]
            break;
            case SETTINGS_BUTTON.RESOLUTION: 
                if InputPressed(INPUT_VERB.LEFT) and gui_wait == 0{
                    _pressed = true
                    _value = -1
                }
                if InputPressed(INPUT_VERB.RIGHT) and gui_wait == 0{
                    _pressed = true
                    _value = 1
                }
            break;
            case SETTINGS_BUTTON.BIND: 
                if InputPressed(INPUT_VERB.ACCEPT) and gui_wait == 0 and _button_data.verb != -1{
                    _pressed = true
                    current_input_change = current_button
                    InputDeviceSetRebinding(InputPlayerGetDevice(), true)
                    gui_wait = 5
                }
            break;
        }
        
        if _pressed == true{
            if _button_data.update != -1{
                if _value==-1{
                    _button_data.update()
                }
                else {
                	_button_data.update(_value)
                }
            }
        }
        
    }
    
    if current_menu == SETTING_MENUS.KEY_BINDINGS{
        
        if using_controller and gui_wait == 0 and keybind_menu.on_reset == false{
            buttons_yscroll = current_button * main_menu.spacing
            var _scroll = (buttons_yscroll)/(main_menu.spacing * (buttons_list.number-1))
            keybind_menu.scroll_pos = _scroll
        }
        else {
            if ( mouse_wheel_down() ) and gui_wait == 0 and buttons_yscroll < main_menu.spacing * (buttons_list.number-1) and keybind_menu.on_reset == false{
                buttons_yscroll += main_menu.spacing
                
                if frac(buttons_yscroll)!=0{
                    buttons_yscroll = clamp( 0, round(buttons_yscroll/main_menu.spacing)*main_menu.spacing, main_menu.spacing * (buttons_list.number-1) )
                }
                
                var _scroll = (buttons_yscroll)/(main_menu.spacing * (buttons_list.number-1))
                keybind_menu.scroll_pos = _scroll
            }
            
            if ( mouse_wheel_up() ) and gui_wait == 0 and buttons_yscroll > 0 and keybind_menu.on_reset == false{
                buttons_yscroll -= main_menu.spacing
                
                if frac(buttons_yscroll)!=0{
                    buttons_yscroll = clamp( 0, round(buttons_yscroll/main_menu.spacing)*main_menu.spacing, main_menu.spacing * (buttons_list.number-1) )
                }
                
                var _scroll = (buttons_yscroll)/(main_menu.spacing * (buttons_list.number-1))
                keybind_menu.scroll_pos = _scroll
            }
        }
        

        
        var _scroll_x = keybind_menu.scroll_x
        var _scroll_y = keybind_menu.scroll_y
        var _scroll_star_y = _scroll_y - 200 + 400 * keybind_menu.scroll_pos
        
        if point_in_rectangle(mouse_x,mouse_y,_scroll_x-32,_scroll_star_y-32,_scroll_x+32,_scroll_star_y+32){
            if mouse_check_button_pressed(mb_left) and gui_wait == 0 and !keybind_menu.scroll_dragging{
                keybind_menu.scroll_dragging = true
            }
        }
        
        if keybind_menu.scroll_dragging{
            var _pos = (mouse_y - (_scroll_y - 200)) / (400)
            
            keybind_menu.scroll_pos = clamp(_pos,0,1)
            buttons_yscroll = (keybind_menu.scroll_pos * (main_menu.spacing)) * (buttons_list.number-1)
            
            if !mouse_check_button(mb_left){
                keybind_menu.scroll_dragging = false
            }
        }
        
        var _reset_x = keybind_menu.reset_x
        var _reset_y = keybind_menu.reset_y
        
        if !using_controller{
            if point_in_rectangle(mouse_x,mouse_y,_reset_x,_reset_y-32,_reset_x+160,_reset_y+32){
                keybind_menu.on_reset = true
                current_button = -1
                if mouse_check_button_pressed(mb_left) and gui_wait == 0{
                    input_reset()
                    scr_Sound_Effect([snd_Button_Click,snd_Button_Click_2,snd_Button_Click_2])
                }
            }
            else {
            	keybind_menu.on_reset = false
            }
        }
        else {
        	if keybind_menu.on_reset == true and InputPressed(INPUT_VERB.ACCEPT) and gui_wait == 0{
                input_reset()
                scr_Sound_Effect([snd_Button_Click,snd_Button_Click_2,snd_Button_Click_3])
            }
        }
        
    }
    
    if current_input_change != -1 and current_menu == SETTING_MENUS.KEY_BINDINGS and gui_wait == 0{
        if using_controller{
            var _verb = keybind_menu.buttons.data[current_input_change].verb
            
			var _device = InputPlayerGetDevice();
		
			if (InputDeviceGetRebinding(_device))
			{
			    var _result = InputDeviceGetRebindingResult(_device);
			    if (_result != undefined)
			    {
			        InputBindingSet(InputDeviceIsGamepad(_device), _verb, _result);
			        InputDeviceSetRebinding(_device, false);
					current_input_change = -1
                    gui_wait = 5
			    }
			}
        }
        else {
            if keyboard_check_pressed(vk_anykey) and gui_wait == 0{
                var _key = keybind_menu.buttons.data[current_input_change].variable
                
        		var ke = keyboard_key;
        		var input = scr_String_Keycheck(ke);
        	
        		if keyboard_key != 0 and input != ""{
        			global[$ _key] = input
                    current_input_change = -1
                    gui_wait = 5
        		}
            }
        }
    }
    
    if slider_grabbed != -1 and !mouse_check_button(mb_left){
        slider_grabbed = -1
    }
    
    
    if using_controller
        exit
    
    for (var i = 0; i < buttons_list.number; i++) {
    	var _type = buttons_list.type[i]
        var _data = buttons_list.data[i]
        var _pressed = false
        switch (_type) {
        	case SETTINGS_BUTTON.SELECTION: 
                var _txt = _data.text
                var _cur = _data.current_value
                var _value_text = _data.value_names[_cur]

                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                var _curr_value = -1
                var _changed = false
                
                var _larrow_x = _x+32-16
                if point_in_rectangle(mouse_x,mouse_y,_larrow_x-16,_y-16,_larrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    buttons_list.data[i].current_value--
                    _changed = true
                }
                
                var _rarrow_x = _x+32+160+16
                if point_in_rectangle(mouse_x,mouse_y,_rarrow_x-16,_y-16,_rarrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    buttons_list.data[i].current_value++
                    _changed = true
                }
                
                if _changed{
                    var _button_data
                    
                    var _variable = _data.variable
                    var _values = _data.values
                    
                    var _values_count = array_length(_values)
                    
                    _curr_value = buttons_list.data[i].current_value
                    
                    if _curr_value > _values_count-1{
                        buttons_list.data[i].current_value = 0
                        _curr_value = 0
                    }
                    if _curr_value < 0{
                        buttons_list.data[i].current_value = _values_count-1
                        _curr_value = _values_count-1
                    }
                    
                    global[$ _variable] = _values[_curr_value]
                    
                    if _data.update != -1
                        _data.update()
                }
                
                if point_in_rectangle(mouse_x,mouse_y,_x-32-_w,_y-32,_x+32+160+16+32,_y+32){
                    current_button = i
                }
        	break;
            case SETTINGS_BUTTON.SLIDER: 
                var _txt = _data.text
                var _position = _data.position

                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }

                var _slider_x = _x+16
                draw_rectangle(_slider_x,_y-16,_slider_x+256,_y+16,1)
                
                if point_in_rectangle(mouse_x,mouse_y,_slider_x,_y-16,_slider_x+256,_y+16) and mouse_check_button_pressed(mb_left) and slider_grabbed == -1{
                    slider_grabbed = i
                }
                
                if slider_grabbed == i{
                    var _new_pos = clamp(mouse_x - _slider_x,0,256)/256
                    if _new_pos != _data.position{
                        var _variable = _data.variable
                        global[$ _variable] = _new_pos
                        _data.position = _new_pos
                        if _data.update!=-1{
                            _data.update()
                        }
                    }
                }

                if point_in_rectangle(mouse_x,mouse_y,_x-32-_w,_y-32,_x+16+256,_y+32){
                    current_button = i
                }
            break;
            case SETTINGS_BUTTON.TOGGLE: 
                var _txt = _data.text

                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                

                var _larrow_x = _x+32-16
                if point_in_rectangle(mouse_x,mouse_y,_larrow_x-16,_y-16,_larrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    global[$ _data.variable] = !global[$ _data.variable]
                    if _data.update != -1
                        _data.update()
                }
                
                var _rarrow_x = _x+32+160+16
                if point_in_rectangle(mouse_x,mouse_y,_rarrow_x-16,_y-16,_rarrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    global[$ _data.variable] = !global[$ _data.variable]
                    if _data.update != -1
                        _data.update()
                }
                
                if point_in_rectangle(mouse_x,mouse_y,_x-32-_w,_y-32,_x+32+160+16+32,_y+32){
                    current_button = i
                }
            break;
            case SETTINGS_BUTTON.BIND: 
                var _txt = _data.text
                var _key_var = _data.variable
                var _key_controller = _data.verb
                
                var _key = "NONE"
                if using_controller{
                    if _key_controller != -1
                	   _key = InputVerbGetBindingName(_key_controller)
                    else {
                    	_key = string(global[$ _key_var])
                    }
                }
                else {
                    _key = string(global[$ _key_var])
                }
                if current_input_change == i{
                    _key = "PRESS ANY KEY"
                }
                
                var _w = max( string_width(_key)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                if point_in_rectangle(mouse_x,mouse_y,_x-32-_w,_y-32,_x+32+_w,_y+32){
                    current_button = i
                    if mouse_check_button_pressed(mb_left) and gui_wait==0{
                        _pressed = true
                        current_input_change = i
                        gui_wait = 5
                    }
                }
            break;
            case SETTINGS_BUTTON.RESOLUTION: 
                var _txt = _data.text

                var _w = max( string_width(_txt)+32,160 )
                if _w>160{
                    _w = max( _w,256 )
                }
                
                var _larrow_x = _x+32-16
                if point_in_rectangle(mouse_x,mouse_y,_larrow_x-16,_y-16,_larrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    _data.update(-1)
                }
                
                var _rarrow_x = _x+32+160+16
                if point_in_rectangle(mouse_x,mouse_y,_rarrow_x-16,_y-16,_rarrow_x+16,_y+16) and mouse_check_button_pressed(mb_left){
                    _data.update(1)
                }
                
                if point_in_rectangle(mouse_x,mouse_y,_x-32-_w,_y-32,_x+32+160+16+32,_y+32){
                    current_button = i
                }
            break;
        }
        _y+=main_menu.spacing
    }
    
}