function set_hipno(_perma = true, _time = 10) {
    
    if (hipno) exit;
        
    if (canhipno == false) exit;
    
    zombie_sunbean(sunmode, vida + puertavida)
    hipno = true;
    sunmode = 0;
	hipno_perma = _perma;
    hipno_time = 60*_time;
    horde_state = false;
    if (horde_id != -1) zombispawn_obj.horde_hp -= vida + puertavida;
	image_xscale = -1
	//xmod = -1

	imagespeed1 *= 1.25
    
    audio_play_sound(hypno_snd, 1, false);
    audio_play_sound(sweep_snd, 1, false);
}

function remove_hipno(){
    
    if (!hipno) exit;
    
    hipno = false;
	hipno_perma = false;
    hipno_time = 0;
    horde_state = false;
	image_xscale = 1
	//xmod = -1

	imagespeed1 /= 1.25
}