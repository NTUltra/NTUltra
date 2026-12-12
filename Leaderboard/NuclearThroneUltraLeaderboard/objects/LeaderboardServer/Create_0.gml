/// @description Init
game_set_speed(10, gamespeed_fps);
updateVersion = "32.17";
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
notification = "00002OCARINA OF TIME#SHOULD HAVE WON#BEST MUSIC";
//totalHitsCounter = [];
//hitsCounter = 0;
event_perform(ev_alarm,0);
event_user(0);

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

/// True if neither mode lists the other in its nocombo array
function scrGamemodesCompatible(a, b){
	return !array_contains(gamemode_nocombo[a], b)
	    && !array_contains(gamemode_nocombo[b], a);
}