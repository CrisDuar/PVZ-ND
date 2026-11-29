event_inherited();
image_speed=0.22
vida = 300
maxhp = 300

canhand=false

tiempo=60
atackcall=300
obj=0
resetimage=false
atack=false
state=0

waitsprite=sectario1quiet_spr
name_esp="Zombi Necromante"
name_eng="Necromancer Zombie"

zombie_dead = function (){
    
    with(instance_create_depth(x,y, depth,zombieded_obj)){
        sprite_index=sectario1ded_spr;
        image_blend=other.image_blend;
        water=other.water
        image_xscale = other.image_xscale;
        image_alpha = other.image_alpha * other.lph_mod;
    }
    
    zombiedrop(money)
    instance_destroy();
}
