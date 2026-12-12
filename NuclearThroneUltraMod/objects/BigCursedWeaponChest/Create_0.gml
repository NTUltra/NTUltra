event_inherited()
mySize = 2;
team = 0;
curse = 0
instance_create(x,y,WallBreak);
scrWeapons();
isVanil = scrIsGamemode(53)
if isVanil
{
	scrFilterWeaponsToOnlyVanilla();
}
SetSeedWeapon();
wep1=scrDecideWep(1,14,true);
var tries = 1000;
do {
	wep2 = scrDecideWep(0,20,true);
	tries --;
} until (wep2 != wep1 || tries < 1)
tries = 1000;
do {
	wep3 = scrDecideWep(1,18,true);
	tries --;
} until ((wep3 != wep1 && wep3 != wep2) || tries < 1)
if isVanil
{
	wep1 = scrVanillaToNewWeapon(wep1);
	wep2 = scrVanillaToNewWeapon(wep2);
	wep3 = scrVanillaToNewWeapon(wep3);
}
heavyHeart = false;
wep4 = 0;
if instance_exists(Player) && Player.skill_got[0]
{
	heavyHeart = true;
	wep4 = scrDecideWep(0);
	if isVanil
		wep4 = scrVanillaToNewWeapon(wep4);
}
SetSeed();
sprite_index = sprCursedChestBig