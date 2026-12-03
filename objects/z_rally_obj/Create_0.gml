event_inherited();
vida=330
maxhp = 330
waitsprite=rallyeat1_spr
walkspeed=-0.4
imagespeed1=0.22

explo_resistant = true
explo_dmg = 50

canhipno = false;

zombie_init = function (){
    audio_sound_pitch(audio_play_sound(bucketflag_snd,1,false),random_range(0.95,1.15))
}
