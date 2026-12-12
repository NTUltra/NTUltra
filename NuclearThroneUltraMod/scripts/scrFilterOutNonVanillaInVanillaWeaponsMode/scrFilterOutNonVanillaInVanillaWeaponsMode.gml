/// @description  scrFilterOutNonVanillaInVanillaWeaponsMode
function scrFilterOutNonVanillaInVanillaWeaponsMode(){
	if scrIsGamemode(53)
	{
		var list = scrVanillaWeapons();
		for (var wi = 0; wi < maxwep; wi++) {
			if !array_contains(list,wi)
			{
				wep_area[wi] = -1;
			}
		}
	}
}