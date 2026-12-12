function scrDecideWep(wepTierParam, maxTriesParam = 10, cursedParam = 0, minWepAreaParam = 0/*, areaWepTries = 0*/, specificType = false) {
	var wepTier = wepTierParam - 1;
	var maxTries = maxTriesParam;
	var cursed = cursedParam;
	var minWepArea = minWepAreaParam;
	var dataRef;
	var decideWep = 0;
	if instance_exists(Player)
		dataRef = Player;
	else if instance_exists(PlayerSpawn)
		dataRef = PlayerSpawn;
	else if instance_exists(DataRef)
		dataRef = DataRef;
	else
		return 0;
	if dataRef.baseWeaponTier > 13 || dataRef.baseWeaponTier < 2
	{
		maxTriesParam *= 0.5;
	}
	var isFactory = dataRef.area == 130 || dataRef.area == 131 || dataRef.area == 132 || dataRef.area == 133 || dataRef.area == 134
	if scrIsGamemode(2) {
		//Favourable build
		if isFactory || dataRef.loops > 0
			decideWep=choose(592, 20, 22, 25, 26, 591, 500, 508, 410, 24,79,12,11,562, 481, 360, 596, 598, 22, 99, 213, 220, 331, 221, 222, 223, 87, 234, 140, 236,197,127,128,395,397,536,540,542, 118, 563,543,541,538, 507, 506, 504, 494, 487, 120, 524, 266, 544, 396, 550, 121, 422, 456);
		else
			decideWep=choose(592, 20, 22, 25, 26, 591, 500, 508, 410, 24, 79, 12,11,562, 481, 360, 596, 598, 22, 99, 213, 220, 331, 221, 222, 223, 87, 234, 140);
	}
	else {
		var maxAreaGoodEnough = irandom_range(6,12);
		if dataRef.race = 8
		{
			wepTier += 1
			maxTries += 5;
		}
		if !dataRef.altUltra && dataRef.ultra_got[29]==1//Refined taste
		{
			wepTier += choose(1,2);
			minWepArea = min(7,dataRef.baseWeaponTier+wepTier);
			minWepArea = floor(minWepArea);
			maxTries += 20;
		}
		if (cursed) {
			wepTier += 2;
			maxTries += 5;
		}
		else if instance_exists(Player)
		{
			if (round(wepTier) == 21  || round(wepTier) == 24 || round(wepTier) == 30 || round(wepTier) == 50)
			&& !UberCont.start_wep_have_all[dataRef.race] && !scrIsGamemode(31)//THE GOLDEN TIER(s)
			{
				return scrDecideWepGold();	
			}
		}
		wepTier += dataRef.baseWeaponTier;
		if wepTier < 4 && dataRef.race != 8 && dataRef.race != 17 && random(3) < 1
		{
			wepTier = 0;
		}
		if isFactory
		{
			wepTier += 2;
			maxTries *= 1.25;
			maxAreaGoodEnough += 1;
			minWepArea += 1;
		}
		wepTier = floor(wepTier);
		wepTier = max(1,wepTier);
		if dataRef.race == 17
		{
			wepTier -= 1;
		}
		wepTier = max(0,wepTier);
		var triesForSpecificTier = 0;
		var maxValidTierWep = 0;
		/*if specificType || scrIsGamemode(31)//Only melee
		{
			var cands = [];
			var bestFallback = -1, bestFallbackArea = -999;   // highest area at or below wepTier
			var lowestWep = -1, lowestArea = 99999;           // lowest area overall

			for (var w = 1; w <= maxwep; w++)
			{
				var a = wep_area[w];
				if (a < 0) continue; // excluded by the type/melee filter or unobtainable

				if (a >= minWepArea && a <= wepTier)
					array_push(cands, w);

				if (a <= wepTier && a > bestFallbackArea) { bestFallbackArea = a; bestFallback = w; }
				if (a < lowestArea) { lowestArea = a; lowestWep = w; }
			}

			if (array_length(cands) > 0)
			{
				// Prefer the highest tier available in the window, like the original loop aimed for
				var topArea = -1;
				for (var c = 0; c < array_length(cands); c++)
					topArea = max(topArea, wep_area[cands[c]]);

				var top = [];
				for (var c = 0; c < array_length(cands); c++)
					if (wep_area[cands[c]] == topArea) array_push(top, cands[c]);

				decideWep = top[irandom(array_length(top) - 1)];
			}
			else if (bestFallback != -1)
				decideWep = bestFallback;   // nothing in the window, take the closest tier below
			else if (lowestWep != -1)
				decideWep = lowestWep;      // nothing at or below wepTier, take the lowest available
			else
				decideWep = 0;              // no valid weapon at all
		}
		else
		{*/
			var infiniteTries = 9999;
			var gaveUp = false;
			var curTier = wepTier;   // working tier, lowered as the search fails

			do {
				decideWep = irandom(maxwep-1)+1;

				if wep_area[decideWep] <= curTier && wep_area[decideWep] > wep_area[maxValidTierWep]
				{
					maxValidTierWep = decideWep;
				}
				else
				{
					if curTier >= maxAreaGoodEnough || wep_area[decideWep] <= curTier
						triesForSpecificTier++;
				}

				// Nothing accepted yet after too many tries: drop the target tier by 1 (never below 0)
				if triesForSpecificTier > maxTries
				{
					triesForSpecificTier = 0;
					curTier = max(0, curTier - 1);
				}

				infiniteTries--;
				if (infiniteTries < 1) // hard stop: take the best weapon seen so far
				{
					decideWep = maxValidTierWep;
					gaveUp = true;
				}
			}
			until (
				gaveUp
				|| (
					wep_area[decideWep] == curTier
					&& wep_area[decideWep] >= min(minWepArea, curTier)
					&& (dataRef.race == 7 || (decideWep != dataRef.wep && decideWep != dataRef.bwep && decideWep != dataRef.cwep && !scrIsWeaponOnGround(decideWep))) /*roids can dual wield*/
				)
			)
		//}
		//Found a higher option than our result? Take that one
		if (wep_area[maxValidTierWep] > wep_area[decideWep]
		&& (dataRef.race == 7 || (maxValidTierWep != dataRef.wep and maxValidTierWep != dataRef.bwep and maxValidTierWep != dataRef.cwep && !scrIsWeaponOnGround(maxValidTierWep)) /*roids can dual wield*/)
			&& (cursed || dataRef.race == 8 || random(5) < 4))
		{
			decideWep = maxValidTierWep;
		}
	}
	var gungunTarget = 402;
	if scrIsGamemode(53)
		gungunTarget = scrNewToVanillaWeapon(gungunTarget);
	while (decideWep == gungunTarget && !(scrIsCrown(5) || dataRef.skill_got[0] || isFactory))//Rolled gun gun? you must have crown of guns or heavy heart
	{
		decideWep = scrDecideWep(wepTierParam, maxTriesParam, cursedParam, minWepAreaParam);
	}
	return decideWep;
}
