/// @description Give a sprite

// Inherit the parent event
event_inherited();
spr_item = sprVoidItemEliteWeaponChest;
name = "ELITE WEAPON CHEST";
cost = 5;
spawnLocationY = y - 16;
wep = [];
scrWeapons();
isVanil = scrIsGamemode(53);
if isVanil
{
	scrFilterWeaponsToOnlyVanilla();
}
event_user(2);