//event_inherited()
depth = 3;
mySize = 1;
meleedamage = 0;
spr_hurt = false;
meleedamage = 0;
team = 0;
wepFire = -2;
isVenomized = 0;
my_health = 1;
maxhealth = 1;
shadowSprite = shd24;
friction = 0.4
image_speed = 0
motion_add(random(360),2)
shadowSprite = shd24;

curse = 0;
wep = 0;
oneweponly = false;
if isOneWeaponOnlyModes()
{
	oneweponly = true;
	sprite_index = sprWeaponChestReplaced;
	shadowSprite = shd16;
	wep = 0;
	curse = 0;
}
else
{
	curse = scrDecideCurse();
	if curse > 0
	{
		sprite_index = sprCursedEliteWeaponChest;
	}
}
if scrIsCrown(9)//Crown of love
{
	alarm[1] = 10;
	if !instance_exists(GenCont)
		event_perform(ev_alarm,1);
}
scrWeapons();
isVanil = scrIsGamemode(53);
if isVanil
{
	scrFilterWeaponsToOnlyVanilla();
}
SetSeedWeapon();
wep[0] = scrDecideWep(2, 4000, curse);
if isVanil
	wep[0] = scrVanillaToNewWeapon(wep[0]);
heavyHeart = false;
ammoGet = 50;
if instance_exists(Player) && Player.skill_got[0]
{
	heavyHeart = true
	ammoGet = 30;
	wep[1] = scrDecideWep(2, 2000, curse);
	if isVanil
		wep[1] = scrVanillaToNewWeapon(wep[1]);
}
SetSeed();