x = __view_get( e__VW.XView, 0 )+__view_get( e__VW.WView, 0 )-24-22*6//-(UberCont.mouse__x-view_xview)*0.7
y = __view_get( e__VW.YView, 0 )+12

var xx = x - 22;
if hover
{
	var name = "WEEKLY";
	var yy = y+36;
	draw_set_colour(c_black);
	draw_text(xx+1,yy + 1,name);
	draw_text(xx,yy + 1,name);
	draw_set_colour(c_white);
	draw_text(xx,yy,name);
	var timeLeft = scrWeekTimeLeft();
	draw_set_halign(fa_right);
	draw_text_colour(xx-4, yy, timeLeft,c_gray,c_gray,c_gray,c_gray,1);
	draw_set_halign(fa_left);
	if subName != ""
	{
		draw_set_valign(fa_top);
		var sbx = xx; 
		var sby = yy + 4;
		var margin = 2;
		draw_rectangle_colour(sbx - margin, sby - margin, sbx + string_width(subName) + margin, sby + string_height(subName) + margin,
		c_black,c_black,c_black,c_black,false)
		draw_text_colour(sbx, sby, subName,c_gray,c_gray,c_gray,c_gray,1);
		draw_set_valign(fa_bottom);
	}
	if image_index == 1 || image_index == 3
		image_index = 3;
	else
		image_index = 2;
}
else
{
	if image_index == 3 || image_index == 1
		image_index = 1;
	else
		image_index = 0;
}

if selected = 1
draw_sprite(sprSelected,-1,x,y-48+Menu.widescreen)
draw_sprite_part(sprite_index,image_index,8,4,16,24,x,y-48+Menu.widescreen)

