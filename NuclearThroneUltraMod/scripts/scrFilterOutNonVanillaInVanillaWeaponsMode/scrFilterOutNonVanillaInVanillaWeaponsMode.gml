/// @description  scrFilterOutNonVanillaInVanillaWeaponsMode
function scrFilterOutNonVanillaInVanillaWeaponsMode(wi){
	if scrIsGamemode(53)
	{
		return !array_contains(scrVanillaWeapons(),wi)
	}
	return false
}