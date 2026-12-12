event_inherited();
for (var wi = 0; wi < maxwep; wi++) {
	if wep_type[wi] != 1 && !scrIsAlsoBulletType(wi)
	{
		wep_area[wi] = -1;
	}
}
scrFilterOutNonVanillaInVanillaWeaponsMode();
event_user(1);