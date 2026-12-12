/// @description scrGetWeaponClosestToTier
function scrGetWeaponClosestToTier(inpWep, wantedTierAdjust = 0){
	var findNext = 0;
	var cycleDir = choose(1,-1);
	var validFound = false;
	var newWep = inpWep;
	var closestWeapon = newWep;
	var closesClosenessTier = 9999;
	var baseTier = 0;
	if instance_exists(Player)
		baseTier = Player.baseWeaponTier;
	else if instance_exists(PlayerSpawn)
		baseTier = PlayerSpawn.baseWeaponTier;
	else if instance_exists(DataRef)
		baseTier = DataRef.baseWeaponTier;
	baseTier += wantedTierAdjust;
	if wep_area[newWep] <= baseTier
	{
		//Good enough!
		return newWep;
	}
	do {
		if wep_area[newWep] > -1 && newWep != 0
		{
			var closeness = abs(wep_area[newWep] - baseTier);
			if closeness < closesClosenessTier
			|| (closeness == closesClosenessTier && random(3) < 1)
			{
				closesClosenessTier = closeness;
				closestWeapon = newWep;		
			}
			validFound = true;
		}
		newWep += cycleDir;
		if newWep < 0
			newWep = maxwep - 1;
		else if newWep >= maxwep
			newWep = 0;
		findNext ++;
	} until (findNext > maxwep)
	newWep = closestWeapon;
	if !validFound
	{
		newWep = inpWep;
	}
	return newWep;
}