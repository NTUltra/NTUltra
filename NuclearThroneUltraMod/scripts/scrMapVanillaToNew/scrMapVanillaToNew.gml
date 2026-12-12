/// @desc scrMapVanillaToNew
function scrMapVanillaToNew()
{
	var list = scrVanillaWeapons(); // sorted, deduplicated full-game indices

	// Size it to cover every full-game weapon index, so any lookup is in range
	var size = max(list[array_length(list) - 1] + 1, 1000);
	var map = array_create(size, -1);

	map[0] = 0; // empty weapon stays in slot 0
	for (var i = 0; i < array_length(list); i++)
	{
		map[list[i]] = i + 1; // +1 because slot 0 is the empty weapon
	}
	return map;
}