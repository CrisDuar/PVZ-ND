event_inherited();
morpho_a = false
peso=1000
walkspeed=0
image_speed=0.18
image_index=random_range(0,18)
tradie=false
vida = 200
maxhp = 200
hurtsnd=boxhurt_snd
hurt2snd=boxhurt_snd
waitsprite=zombiediana1_spr
congelado=true
c_frost=c_white
canfreeze=false
canhand=false
caneat=false
canhipno = false;
canfire = false;

nerf_damage = true;

explo_resistant = true
explo_dmg = 200;

zombie_pierce_dmg = function (_dmg){
    
    if (global.gameover == false and global.nivelterminado == false 
        and !collision_line(x-340, y-5, x, y-5,zomgrave_obj, false, false)){
            
        image_alpha = 0.5;
        vida -= _dmg;
    }
    
}