scrDrop(100,50)
scrDrop(40,0)
event_inherited()
scrBossKill();
if GetPlayerLoops() > 0 || scrIsHardMode()
{
	scrUnlockGameMode(52,"FOR KILLING#A LOOP EXCLUSIVE BOSS");	
}
instance_create(x,y,BigWallBreak);