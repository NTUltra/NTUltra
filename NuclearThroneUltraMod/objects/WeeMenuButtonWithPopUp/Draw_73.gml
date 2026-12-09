/// @description
if showTime > 0
{
	var h = 24;
	var w = string_width(showText);
	h = max(string_height(showText), 24);
	if !surface_exists(showSurface)
	{
		showSurface = surface_create(w+2,h+2);
	}
	surface_set_target(showSurface);
		draw_clear(c_black);
		draw_text(2,1,showText);
	surface_reset_target();
	draw_surface_part(showSurface,
	0,0,
	w+2,lerp(0,h+2,showTime),
	x - w,
	max(__view_get( e__VW.YView, 0 ),y + 40));
	if (mouse_check_button_pressed(mb_left) &&
	mouse_x > x - w && mouse_x < x &&
	mouse_y > y + 40 && mouse_y < y + 40 + h)
	{
		alarm[1] = 0;
		alarm[2] = 0;
		showTime = 0;
	}
}