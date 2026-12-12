function scrVanillaToNewWeapon(vanilWep)
{
	if (vanilWep == 0) return 0;
	var list = scrVanillaWeapons();
	if (vanilWep < 1 || vanilWep > array_length(list)) return -1;
	return list[vanilWep - 1];
}