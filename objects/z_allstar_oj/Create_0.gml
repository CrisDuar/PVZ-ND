event_inherited();
vida = 500
maxhp = 500
hurtsnd=conohurt_snd
hurt2snd=conohurt_snd
waitsprite=futbolzombi_spr
walkspeed=-0.55
imagespeed2=0.185
//canhand=false
bodyspr=futbolded_spr
handspr=8
obj=0
name_esp="Zombi Futbolista"
name_eng="Zombie All-Star"

if room!=nivel40_rm{
    alarm[0]=random_range(0.25,1)*60
}

zombie_explode = function (){
    
     
    if (explo_resistant and vida - explo_dmg > 0){
        
        vida -= explo_dmg;
        exit;
    }
    
    var _spr = zombiequemado_spr;
    
    if (soltarbrazo) _spr = zombiequemado3_spr
    
    with(instance_create(x,y,quemado_obj)){
        sprite_index = _spr;
        depth = other.depth;
        image_xscale = other.image_xscale
        water=other.water
    }
    
    zombie_sunbean(sunmode, vida + puertavida)
    
    zombiedrop(false);
    do_explode = true;
    vida = 0
}
