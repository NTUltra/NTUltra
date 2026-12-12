/// @description Give a sprite

// Inherit the parent event
event_inherited();
spr_item = sprVoidItemBulletChest;
name = "BULLET WEAPON CHEST";
spawnLocationY = y - 32;
wep = [];
scrWeapons();
for (var wi = 0; wi < maxwep; wi++) {
	if wep_type[wi] != 1 && !scrIsAlsoBulletType(wi) || scrFilterOutNonVanillaInVanillaWeaponsMode(wi)
	{
		wep_area[wi] = -1;
	}
}
event_user(2);