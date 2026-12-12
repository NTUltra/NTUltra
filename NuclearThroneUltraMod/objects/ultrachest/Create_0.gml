mediumchest = 0;
shadowSprite = shd24;
if isOneWeaponOnlyModes()
	oneweponly = true;
else
	oneweponly = false;
event_inherited()
/*
if instance_exists(Player)
{
	if (Player.ultra_got[25]==1)
    {
    mediumchest=1;
    }
	if Player.crown == 99//Crown of love
	{
		instance_destroy(id,false);
		instance_create(x,y,AmmoChest);
	}
}*/

scrWeapons()
var wepAmount = 8;
currentVisibleWep = 0;
actionName = "% RADS TO OPEN"
name = actionName;
explainTimer = 0;
weps = [];
var i = 0;
var newWep = 0;
var highRange = 0;
var lowRange = -5;
if instance_exists(Player)
{
	if Player.race == 8//ROBOT
	{
		highRange += 1;
		lowRange += 2;
	}
	if Player.ultra_got[29]
	{
		highRange += 1;
		lowRange += 3;
	}
}
if scrIsCrown(9)
{
	alarm[3] = 10;
	alarm[1] = 0;
	weps[0] = 0;
	if !instance_exists(GenCont)
		event_perform(ev_alarm,3);
	exit;
}
isVanil = scrIsGamemode(53);
if isVanil
{
	scrFilterWeaponsToOnlyVanilla();
}
repeat(wepAmount)
{
	SetSeedWeapon();
	var tries = 0;//Prevent infinite loop eventhough I dont think its possible
	do {
		newWep = scrDecideWep(irandom_range(highRange,lowRange), 20, 0);
		tries ++;
	} until (!array_contains(weps,newWep) || tries > 3000)
	weps[i] = newWep;
	if isVanil
		weps[i] = scrVanillaToNewWeapon(weps[i]);
	i++;
}
if instance_exists(Player) && !UberCont.start_wep_have_all[Player.race]
{
	weps[0] = scrDecideWepGold();
	if isVanil
		weps[0] = scrVanillaToNewWeapon(weps[0]);
}
SetSeed();
if instance_exists(Player) && Player.skill_got[23]
	alarm[1] = 30;
if isOneWeaponOnlyModes()
{
	alarm[2] = 1;
}
alarm[6] = 5;