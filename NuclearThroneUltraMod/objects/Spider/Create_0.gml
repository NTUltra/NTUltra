raddrop = 6
maxhealth = 28//18
if scrIsGamemode(52)
{
	maxhealth = 18;
	raddrop = 5;
}
mySize = 1

event_inherited()
meleedamage = 4
if scrIsGamemode(52)
	meleedamage = 3
spr_idle = sprSpiderIdle
spr_walk = sprSpiderWalk
spr_hurt = sprSpiderHurt
spr_dead = sprSpiderDead

snd_hurt = sndHitRock

//behavior
walk = 0
alarm[1] = 30+random(90)
defaultSpeed = 3.5;
maxSpeed = defaultSpeed
attackSpeed = 5.5;

actTime = 10;