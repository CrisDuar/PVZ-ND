event_inherited();
vida = 200//skeleton
maxhp = 200
pilatime=420
pila=false
walkspeed=-0.30
sanspro=random_range(100,0)
sans=false
if sanspro>0 and sanspro<=2{sans=true}
waitsprite=skeleton1_spr
canhand=false
name_esp="Zombi Esqueleto"
name_eng="Skeleton Zombie"


zombie_explode = function(){
    
    if (explo_resistant and vida - explo_dmg > 0){
        
        vida -= explo_dmg;
        exit;
    }
    
    if (pila){
        with(instance_create_depth(x,y, depth,burnedplant_obj)) {
            sprite_index=skeletonquemado2_spr;
            water=other.water
        }
    }else{
        
        var _spr = skeletonquemado_spr;
        
        if (sans) _spr = sansquemado_spr;
        
        with(instance_create_depth(x,y, depth,quemado_obj)){
            sprite_index=_spr
            water=other.water
        }
    }
    
    zombiedrop(false)
    
    zombie_sunbean(sunmode, vida + puertavida)
    
    zombiedrop(false);
    do_explode = true;
    vida = 0
    
}

zombie_dead = function (){
    
    if (do_explode == false){
        
        instance_create_depth(x,y-60, depth - 10,destroygrave_obj)
        with(instance_create_depth(x,y-60, depth - 9,luzcafe_obj)){sprite_index=skeletonpolvo_spr}
        
        audio_play_sound(skeleton3_snd,1,false)
    
        repeat(2){drop(x+random_range(-30,10),y+random_range(-20,5), skeletonparts_spr, 1, false, image_blend, y, depth-10)}
        drop(x+random_range(-30,5),y+random_range(-20,5), skeletonparts_spr, 0, false, image_blend, y, depth-10, image_xscale)
        drop(x+random_range(-30,10),y+random_range(-20,5), skeletonparts_spr, 2, false, image_blend, y, depth-10)
        drop(x+random_range(-10,20),y+random_range(-20,5), skeletonparts_spr, 3, false, image_blend, y, depth-10)
        
        zombiedrop(money)
    }
    
    if (sans) logros_obj.sans = true;
    
    instance_destroy();
}
