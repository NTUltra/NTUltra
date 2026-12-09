selected = 0
UberCont.didRuns += 1;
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
	CANIPARTICIPATE
}

network_set_config(network_config_use_non_blocking_socket, 1);
network_set_config(network_config_connect_timeout, 20000);
serverSocket = network_create_socket(network_socket_tcp);
serverIp =  UberCont.serverIp;
serverPort = UberCont.serverPort;
latestVersion = UberCont.updateVersion;
betaVersion = "";
notUpdated = "";
notification = "";
myClientId = -1;
var res = network_connect_async(serverSocket,string(serverIp),real(serverPort));
if (res < 0) {
	//FAIL
	debug("CONNECTION FAIL");
} else
{
}
newUpdateLerpTime = 0;
updateSurface = -1;
canShow = false;
canParticipate = true;
canParticipateInGamemode = false;
isRace = true;
updatepage = 0;
dailyGM = "";
weeklyGM = "";

function convertGamemodeDataToName(gms)
{
	if gms == ""
		return gms;
	gms = string_replace_all(gms,"[","");
	gms = string_replace_all(gms,"]","");
	gms = string_replace_all(gms," ","");
	gms = string_split(gms,",",false);
	var returnGm = "";
	if gms[0] != "0" && real(gms[0]) < array_length(UberCont.gamemode)
		returnGm += "\n"+UberCont.gamemode[real(gms[0])];
	if gms[1] != "0" && real(gms[1]) < array_length(UberCont.gamemode)
		returnGm += "\n"+UberCont.gamemode[real(gms[1])];
	if gms[2] != "0" && real(gms[2]) < array_length(UberCont.gamemode)
		returnGm += "\n"+UberCont.gamemode[real(gms[2])];
	if string_length(returnGm) > 2
		returnGm = string_copy(returnGm,2,string_length(returnGm));
	return returnGm;
}