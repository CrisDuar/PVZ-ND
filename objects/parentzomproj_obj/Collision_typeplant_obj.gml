if (other.canhit == false) exit;
    
  
audio_play_sound(choose(pea_impact_snd,pea_impact2_snd),1,false)
drop(x,y,sprite_index,image_index,false,color,y+60,depth)
instance_destroy();

