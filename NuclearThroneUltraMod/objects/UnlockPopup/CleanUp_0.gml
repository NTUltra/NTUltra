/// @description INTERUPTED?
if alarm[0] > 0
{
	with instance_create(x,y,UnlockPopup)
	{
		drawtext = other.drawtext;
		image_index = other.image_index;
		mytext =other.mytext
		alarm[0] = other.alarm[0];
	}
}