if (other.hipno == false) exit;
    

if (other.puertavida > 0){
    other.puertavida = dmg;
}else{
    
    other.vida -= dmg;
}

other.image_alpha = 0.5
audio_play_sound(choose(pea_impact_snd,pea_impact2_snd),1,false)
drop(x,y,sprite_index,image_index,false,color,y+60,depth)
instance_destroy();
