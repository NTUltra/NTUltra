/// @desc Full-game weapon index -> index in the vanilla-only arrays. Returns -1 if not vanilla.
function scrNewToVanillaWeapon(inpW)
{
	if (inpW == 0) return 0; // "nothing" is always slot 0
	var list = scrVanillaWeapons();
	for (var i = 0; i < array_length(list); i++)
	{
		if (list[i] == inpW) return i + 1; // +1 because slot 0 is the empty weapon
	}
	return -1;
}