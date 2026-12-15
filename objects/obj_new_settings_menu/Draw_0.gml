draw_set_colour(c_black)
draw_rectangle(0,0,room_width,room_height,0)
draw_set_halign(fa_center)
draw_set_colour(c_white)

scr_Go_Back_Text()

if current_menu == SETTING_MENUS.MAIN{
    main_menu.draw()
}

if buttons_list != -1
    draw_buttons()