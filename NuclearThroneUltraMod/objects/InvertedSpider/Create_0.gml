event_inherited()
raddrop = 8
maxhealth = 24//12
if scrIsGamemode(52)
{
	maxhealth = 12;
	raddrop = 6;
}
EnemyHealthAdjustments();
spr_idle = sprInvertedSpiderIdle
spr_walk = sprInvertedSpiderWalk
spr_hurt = sprInvertedSpiderHurt
spr_dead = sprInvertedSpiderDead


//behavior
walk = 0
defaultSpeed = 4;
maxSpeed = defaultSpeed
attackSpeed = 6.5;
dodge=10;

canDodge = false;

actTime = 8;