event_inherited();

vida=2800

grave_explode = function (){
    
    instance_create(x+10,y-50,destroygrave_obj)
    audio_play_sound(escudo_snd,1,false)
    vida -= 700;
}