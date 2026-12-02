/// @description scrPlaySong
function scrPlaySong(){
    if !UberCont.isUpdate100 && !audio_is_playing(song)
	{
        snd_loop(song);
	}
    else
    {
        var fName = program_directory + "mus/";
        var str = string(song);
		if str == "ref sound -1"
			exit;
        if string_replace(str,"musUltra","") == str
		{
            fName += string_replace(str,"mus","");
		}
        else
		{
			if !audio_is_playing(song)
			{
				currentSong = str;
				song = snd_loop(song);
				audio_sound_gain(song, max(0, UberCont.opt_musvol), 0);
			}
			exit;
		}
        fName = string_replace(fName,"ref sound ","");
		
		//if !audio_exists(songStream)
		if (is_undefined(ds_map_find_value(activeStreams, fName)))
		{
			songStream = audio_create_stream(fName);
			ds_map_add(activeStreams, fName, songStream);
		}
		else
		{
			songStream = ds_map_find_value(activeStreams, fName);
		}
		if !audio_is_playing(song) && fName != currentSong
		{
			currentSong = fName;
			song = snd_loop(songStream);
			audio_sound_gain(song, max(0, UberCont.opt_musvol), 0);
			alarm[1] = 1;
		}
    }
}