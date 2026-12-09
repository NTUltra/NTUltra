/// @description Networking
var type = async_load[? "type"];
//Connection to server
if (type == network_type_data) {
	var buffer = async_load[? "buffer"];
	buffer_seek(buffer, buffer_seek_start, 0);
	var data = buffer_read(buffer, buffer_u8);
	switch(data)
	{
		case NETDATA.CLIENT_ID:
		//SEND TIME
			myClientId = buffer_read(buffer, buffer_u16);
			latestVersion = buffer_read(buffer, buffer_string);
			UberCont.totalDailies = buffer_read(buffer, buffer_u16);
			UberCont.totalWeeklies = buffer_read(buffer, buffer_u16);
			latestVersion = buffer_read(buffer, buffer_string);//BETA VERSION
			isRace = buffer_read(buffer, buffer_bool);
			notification = buffer_read(buffer, buffer_string); //NOTIFICATION
			var foundWeekGm = buffer_read(buffer, buffer_string); //GM
			debug(foundWeekGm);
			weeklyGM = convertGamemodeDataToName(foundWeekGm);
			debug(weeklyGM);
			with Weekly
			{
				subName = other.weeklyGM;	
			}
			if !isRace
			{
				var foundDayGm = buffer_read(buffer, buffer_string); //GM
				dailyGM = convertGamemodeDataToName(foundDayGm);
				with DailyRace
				{
					subName = other.dailyGM;
				}
				if UberCont.didRuns == 1
				{
					with DailyRace
					{
						alarm[1] = 15;
						showText = other.dailyGM;
					}
				}
			}
			else if UberCont.didRuns == 1
			{
				with Weekly
				{
					alarm[1] = 15;
					showText = other.weeklyGM;
				}
			}

			if notification != "" && UberCont.didRuns == 2 && string_copy(notification,6,string_length(notification)) != ""
			&& UberCont.shownNotification != string_copy(notification,0,5)
			{
				UberCont.shownNotification = string_copy(notification,0,5);
				notification = string_copy(notification,6,string_length(notification));
				if canShow //BETATEMP
					alarm[1] = 15;
			}
			else 
			{
				notification = "";	
			}
			UberCont.weeklyWeek = UberCont.totalWeeklies;
			if UberCont.didRuns == 0 && !scrIsLatestVersion(latestVersion, true)
			{
				notUpdated = "*"
				if canShow //BETATEMP
					alarm[1] = 15;
			}
			else
			{
				notUpdated = "";
			}
			UberCont.notUpdated = notUpdated;
			if (steam_api_is_initialized())
			{
				//Ask if I can participate today
				with UberCont
				{
					encrypted_data.username = string_replace_all(steam_get_persona_name()," ","@&");
					encrypted_data.userid = steam_get_user_steam_id();
					scrSaveEncrypted();
				}
				var sendBuffer = buffer_create(11,buffer_fixed,1);
				buffer_write(sendBuffer,buffer_u8,NETDATA.CANIPARTICIPATE);
				buffer_write(sendBuffer,buffer_u16,myClientId);
				buffer_write(sendBuffer,buffer_u64,UberCont.encrypted_data.userid);//UserId
				network_send_packet(serverSocket, sendBuffer, buffer_get_size(sendBuffer));
			}
			else
			{
				with DailyScore
				{
					dailyDone = false;
					sprite_index = sprDailyChallengeOn;
				}
				network_destroy(serverSocket);
			}
		break;
		case NETDATA.CANIPARTICIPATE:
			canParticipate = buffer_read(buffer, buffer_bool);
			with DailyScore
			{
				dailyDone = !other.canParticipate;
				if dailyDone
					sprite_index = sprDailyChallengeOff;
				else
					sprite_index = sprDailyChallengeOn;
			}
			if buffer_get_size(buffer) > 1
			{
				var dailyDay = buffer_read(buffer, buffer_u8);
				canParticipateInGamemode = buffer_read(buffer, buffer_bool);
				if isRace {
					if buffer_get_size(buffer) > 4
					{
						var gms = buffer_read(buffer, buffer_string);
						dailyGM = convertGamemodeDataToName(gms);
					}
					with DailyRace {
						isRace = false;
						dailyName = "DAILY GAMEMODE"
						isGamemode = true;
						dailyDone = !other.canParticipateInGamemode;
						if dailyDone
						{
							sprite_index = sprDailyChallengeOffGM;
							if scrIsGamemode(26)
							{
								UberCont.opt_gamemode = [UberCont.opt_default_gm];
							}
						}
						else
						{
							sprite_index = sprDailyChallengeOnGM;
						}
					}
				}
			}
			UberCont.tomorrow =  buffer_read(buffer, buffer_u16);
			network_destroy(serverSocket);
		break;
	}
}