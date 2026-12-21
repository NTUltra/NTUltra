/// @description Init
game_set_speed(10, gamespeed_fps);
updateVersion = "32.18";
betaVersion = updateVersion;
serverPort = 1414;
hostSocket = network_create_server(network_socket_tcp,real(serverPort),64);
totalDailies = 0;
disableDebug = false;
if disableDebug
	visible = false;
dailyRaceModuloEveryOther = 3;
maxwep = 950;
network_set_config(network_config_use_non_blocking_socket, 1);
if (hostSocket < 0) {
	show_debug_message("FAILED TO HOST GAME\nTRY AGAIN LATER");	
}
else {
	show_debug_message("SUCCESFULLY CREATED SERVER");	
}
day = -1;
week = -1;
todayIsRace = false;
/*hn
	if we want to load in a manual week set week to the previous one (thats a number)
	Then when the new week hits it will run the new code there for the first time,
	So you can force your rng there
*/
sockets = [];
defaultTotalDailies = -1;
defaultTotalWeeklies = -1;
weekGamemode = -1;
weeklyOption = [];
biDailyGamemode = -1;
biDailylyOption = [];
notification = "00003HAPPY HOLIDAYS!";
//totalHitsCounter = [];
//hitsCounter = 0;


//Data types
enum NETDATA {
	CLIENT_ID,
	SCORE,
	RACE,
	WEEKLY,
	LEADERBOARD,
	LEADERBOARDRACE,
	LEADERBOARDWEEKLY,
	CONFIRMRACE,
	STARTWEEKLY,
	STARTDAILY,
	CANIPARTICIPATE_LEGACY,
	BIDAILYGAMEMODE,
	STARTBIDAILYGAMEMODE,
	LEADERBOARDGAMEMODE,
	UPDATESCORE,
	UPDATEWEEKLYSCORE,
	UPDATEBIDAILYSCORE,
	CANIPARTICIPATE,
}
draw_set_font(fntM);
alarm[1] = 120;
noFile = false;
x += 64;//Show me hits
log = "LOG:\n\n";

scrGameModes();


/// Returns [primary, secondary, tertiary] (0 = empty slot)
function scrRollExtraGamemodes(primary, chanceSecond, chanceThird){
	// Modes that may never be rolled: daily race(26), daily score(27), weekly(37),
	// custom survival arena(42, needs a JSON file)
	var banned = [26, 27, 37, 42];
	var pool = [];
	for (var i = 1; i <= 53; i++)
		if (!array_contains(banned, i)) array_push(pool, i);

	// Primary roll could be invalid (e.g. 62/63): reroll it from the pool
	if (!array_contains(pool, primary))
		primary = pool[irandom(array_length(pool) - 1)];

	var result = [primary, 0, 0];

	if (random(1) < chanceSecond)
	{
		var cand = scrGamemodeCandidates(pool, result);
		if (array_length(cand) > 0)
		{
			result[1] = cand[irandom(array_length(cand) - 1)];

			if (random(1) < chanceThird)
			{
				cand = scrGamemodeCandidates(pool, result);
				if (array_length(cand) > 0)
					result[2] = cand[irandom(array_length(cand) - 1)];
			}
		}
	}
	return result;
}
/// Modes from pool that are not already chosen and are compatible with every chosen mode
function scrGamemodeCandidates(pool, current){
	var cand = [];
	for (var i = 0; i < array_length(pool); i++)
	{
		var m = pool[i];
		var ok = true;
		for (var j = 0; j < array_length(current); j++)
		{
			var c = current[j];
			if (c == 0) continue;
			if (c == m || !scrGamemodesCompatible(c, m)) { ok = false; break; }
		}
		if (ok) array_push(cand, m);
	}
	return cand;
}
///scrChooseGamemodes();
function scrChooseGamemodes(){
	// ---- Tunables ----
	var chanceSecond = 1/3;  // chance to add a 2nd mode
	var chanceThird  = 0.5;  // chance to add a 3rd mode (only if a 2nd was added), change to 0.75 if you meant that

	scrGameModes();

	var modes = [irandom_range(1,62), 0, 0];
	var option = [];

	switch (modes[0])
	{
		case 1://One weapon only
			option[0] = scrRollWeapons();
		break;
		case 3://NO HUD
			modes = [3,15,18];//NO HUD + NO MUTATIONS + NO ELITE POPO
		break;
		case 4://WAll is lava
			modes = [6, 40, 0];//CLAUSTROPHOBIA + 1 VS 1
		break;
		case 7://ATOM TELEPORT ONLY + One weapon only + random areas
			modes = [7, 1, 10];
			option[0] = scrRollWeapons();
		break;
		case 12://ZOMBIES
			modes = [12, 39, 0];
		break;
		case 13://ROCKET GLOVE + spike traps + no mutations
			modes = [13, 16, 15];
		break;
		case 14://Fish's partner + disc room
			modes = [14, 19, 0];
			option[0] = irandom_range(1,40);//Disc amount
			option[1] = irandom_range(1,5);//Disc damage
		break;
		case 15://NO mutations
			modes = [19,16,4];//DISC ROOM, SPIKE TRAPS, WALL IS LAVA
			option[0] = irandom_range(1,40);
			option[1] = irandom_range(1,5);
		break;
		case 16://SPIKE TRAPS
			modes = [34, 30, 43];//HARD MODE + Ultra mutation start + Multi-Crown
		break;
		case 17://CHEATS
			modes = [34,32,0];//Hard mode + one hit wonder
		break;
		case 18://NO ELITE IDPD
			modes = [25, 41, 30];//Survival arena + Double enemy HP + Ultra mutation start
		break;
		case 19://Disc room
			option[0] = irandom_range(1,100);//Disc amount
			option[1] = irandom_range(1,20);//Disc damage
		break;
		case 21://Loop start
			modes = [21, 36, 43];//Loop Start + ultra mod start + multi crown
		break;
		case 26://Daily race
			modes = [22, 28, 0];//infinite levels + all mutations
		break;
		case 27://Daily score
			modes = [41, 40, 30];//double enemy HP + 1 vs 1 + ultra mutation start
		break;
		case 33://All Deflector
			modes = [25, 23, 22];//Survival arena, Random Character, Infinite leveling
		break;
		case 35://God frog
			modes = [34, 29, 39];//Hard mode, Infinite ammo, Gore galore
		break;
		case 37://Weekly
			modes = [20, 34, 36];//Agoraphobia + Hard mode + ultra mod start
		break;
		case 38://Seeded
			modes = [41, 29, 46];//Double enemy HP + Infinite ammo + any start
			option[0] = scrRollSpecificWeapon();
		break;
		case 39://Gore galore
			modes = [5, 39, 16];//1HP equality + Gore galore + Spike traps
		break;
		case 40://1vs1
			modes = [6, 22, 43];//Claustrophobia + Infinite levels + multi crown
		break;
		case 41://Double enemy HP
			modes = [6, 19, 9];//Claustrophobia + Disc room + casual mode
			option[0] = irandom_range(1,40);
			option[1] = irandom_range(1,5);
		break;
		case 42:
			modes = [46,0,0];//any start
			option[0] = scrRollSpecificWeapon();
		break;
		case 43:
			modes = [46,44,0];//any start + alt spawns
			option[0] = scrRollSpecificWeapon();
		break;
		case 44:
			modes = [46,45,0];//any start + random spawns
			option[0] = scrRollSpecificWeapon();
		break;
		case 45:
			modes = [46,47,0];//any start + double active
			option[0] = scrRollSpecificWeapon();
		break;
		case 46:
			modes = [46,41,0];//any start + double hp
			option[0] = scrRollSpecificWeapon();
		break;
		case 47:
			modes = [45,0,0];//random spawns
		break;
		case 48:
			modes = [44,0,0];//alt spawns
		break;
		case 49:
			modes = [48,0,0];//marksman
		break;
		case 50:
			modes = [48,3,41];//marksman + No HUD + Double enemy hp
		break;
		case 51:
			modes = [46,43,0];//any start + multi crown
			option[0] = scrRollSpecificWeapon();
		break;
		case 52:
			modes = [46,47,23];//any start + Double active + random mutant
			option[0] = scrRollSpecificWeapon();
		break;
		case 53:
			modes = [46,36,34];//any start + ultra mod start + hard mode
			option[0] = scrRollSpecificWeapon();
		break;
		case 54:
			modes = [46,32,0];//any start + one hit
			option[0] = scrRollSpecificWeapon();
		break;
		case 55:
			modes = [46,25,0];//any start + survival arena (see note: not a valid combo per nocombo lists)
			option[0] = scrRollSpecificWeapon();
		break;
		case 56:
			modes = [25,24,22];//survival arena + sharp stress + infinite leveling
		break;
		case 57:
			modes = [46,21,22];//any start + Loop start + infinite levels
			option[0] = scrRollSpecificWeapon();
		break;
		case 58:
			modes = [46,34,45];//any start + hard mode + random spawns
			option[0] = scrRollSpecificWeapon();
		break;
		case 59:
			modes = [46,12,20];//any start + zombies + agoraphobia
			option[0] = scrRollSpecificWeapon();
		break;
		case 60:
			modes = [46,9,6];//Any start + casual + claus
			option[0] = scrRollSpecificWeapon();
		break;
		case 61://Double active rainbow and regal
			modes = [47,51,49];
			option[0] = irandom_range(1,29);//All mutants
		break;
		case 62://VANILLA WEAPONS AND SWAP CAVES
			modes = [53,52,0];//Vanilla weps, caves swap
		break;

		default:
			// No curated combo: keep the rolled mode and maybe add random extras
			modes = scrRollExtraGamemodes(irandom_range(0,53), chanceSecond, chanceThird);
		break;
	}
	return [modes, option];
}
/// True if neither mode lists the other in its nocombo array
function scrGamemodesCompatible(a, b){
	return !array_contains(gamemode_nocombo[a], b)
	    && !array_contains(gamemode_nocombo[b], a);
}

event_perform(ev_alarm,0);
event_user(0);