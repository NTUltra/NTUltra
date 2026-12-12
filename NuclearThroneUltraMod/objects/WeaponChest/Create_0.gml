curse = 0;
mediumchest = 0;
shadowSprite = shd24;
if isOneWeaponOnlyModes()
	oneweponly = true;
else
{
	oneweponly = false;
	if object_index != BigWeaponChest
		curse = scrDecideCurse();
}

event_inherited()

if curse = 1
	sprite_index = sprCursedWeaponChest

heavyHeart = false;
ammoGet = 40;
if instance_exists(Player)
{
	if (Player.ultra_got[25]==1)
    {
		mediumchest = 1;
    }
	if Player.skill_got[0]
	{
		heavyHeart = true;
		ammoGet = 30;
	}
	if scrIsCrown(15)
	{
		ammoGet -= 10;	
	}
	if scrIsCrown(9)//Crown of love
	{
		alarm[1] = 10;
		if !instance_exists(GenCont)
			event_perform(ev_alarm,1);
	}
}

scrWeapons()
SetSeedWeapon();
var isVanil = scrIsGamemode(53)
if isVanil
{
	scrFilterWeaponsToOnlyVanilla();
}
wep[0] = scrDecideWep(0, 30, curse);
debug("chosenWep: ", wep[0]);
if heavyHeart
	wep[1] = scrDecideWep(0, 10, curse);
if isVanil
{
	wep[0] = scrVanillaToNewWeapon(wep[0]);
	if heavyHeart
		wep[1] = scrVanillaToNewWeapon(wep[1]);
}
SetSeed();

if (mediumchest==1)
{
    //medium sprite
    if curse==1
		sprite_index=sprMediumCursedWeaponChest;
    else
		sprite_index=sprMediumWeaponChest;
}
else if oneweponly
{
		sprite_index = sprWeaponChestReplaced;
		shadowSprite = shd16;
		wep = [0,0];
		curse = 0;
}