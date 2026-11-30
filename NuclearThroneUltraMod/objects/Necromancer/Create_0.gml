raddrop = 8
maxhealth = 6
meleedamage = 0
mySize = 1

event_inherited()
crp = noone;
spr_idle = sprNecromancerIdle
spr_walk = sprNecromancerWalk
spr_hurt = sprNecromancerHurt
spr_dead = sprNecromancerDead

snd_hurt = sndNecromancerHurt
snd_dead = sndNecromancerDead


//behavior
walk = 0
gunangle = random(360)
alarm[1] = 30+random(90)
wkick = 0

actTime = 16;
if scrIsGamemode(52)
{
	actTime = max(1, actTime - 7);
	range += 32;
}
loops = GetPlayerLoops();
range = 300;
if loops > 0
{
	if scrIsGamemode(52)
		actTime = max(1,actTime - 4);
	else
		actTime = max(1,actTime - 7);
}
if loops > 1
	range += 50;
if loops > 2
	range += 50;
if loops > 3
	range += 50;

acc = 0.8;
maxSpeed = 3;
reviveArea = ReviveArea;
alarm[0] = 1;