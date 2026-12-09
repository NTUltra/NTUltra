event_inherited();
selected = 0
image_speed = 0;
depth = -100;
hover = false;
if scrIsGamemode(37)
{
	image_index = 1;
	with UberCont
	{
		seed = todaysSeed;
		useSeed = true;
		//seedText = seed;
		isLeaderboardGamemode = true;
		viewDailyGamemode = false;
		useSeed = true;
		if !scrIsGamemode(37) && !scrIsGamemode(26) && !scrIsGamemode(27)
			previous_gamemode = opt_gamemode;
		opt_gamemode = [37];
	}
	if ((UpdateChecker.isRace && UberCont.didRuns == 1) || UberCont.didRuns == 3)
	{
		with Weekly
		{
			alarm[1] = 15;
			showText = other.weeklyGM;
		}
	}
}
subName = UpdateChecker.weeklyGM;
debug("GM: ",subName);