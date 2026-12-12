function scrIgniteToxic(){
	static srcObj     = [Flame, Explosion, TrapFire, Bullet6, HotNail, Bullet1Flame];
	static spawnObj   = [Flame, TrapFire,  TrapFire, Flame, Flame, Flame];
	static useSrcTeam = [true, false, true, true, true, true];
	static count      = array_length(srcObj);

	for (var i = 0; i < count; i++)
	{
		var o = srcObj[i];

		// Cheap early-out: skip the collision check if none of that object exist
		if (!instance_exists(o)) continue;

		var src = instance_place(x, y, o);
		if (src == noone) 
		{
			continue;
		}

		// Only work out the team once we know we're actually igniting
		var t = (instance_exists(Player) && Player.race == 23)
			? Player.team
			: (useSrcTeam[i] ? src.team : team);
		var dir = direction;
		var spd = speed + 1;

		instance_destroy();
		with (instance_create(x, y, spawnObj[i]))
		{
			team = t;
			direction = dir;
			speed = spd;
		}
		return true;
	}
	return false;
}