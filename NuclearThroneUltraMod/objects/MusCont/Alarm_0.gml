if !UberCont.playFullyCompleted
{
	audio_stop_all()
	currentAmb = "";
	prevAmb = "";
	song = musThemeB;
	amb = amb0;
	scrPlaySong()
	scrPlayAmbience()


	audio_group_set_gain(agsfx,max(0, UberCont.opt_sfxvol),0);

	audio_sound_gain(song,max(0,UberCont.opt_musvol),0);

	audio_sound_gain(amb,max(0,UberCont.opt_ambvol),0);

	audio_sound_gain(sndBossWin,max(0,UberCont.opt_musvol),0);
}

