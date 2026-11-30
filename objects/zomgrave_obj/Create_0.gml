event_inherited();

useDegradeSprites = false;

vida = 300;

local_img=0.16
t_sun=30*60
t_initsun=5
t=60*(random_range(t_initsun,t_initsun+3))

sun=false
sun_frame=11
sun_producing = false;

spr_idle=tumbamulti1_spr
spr_prod=tumbamulti2_spr

//vs conveyor
tvs=irandom_range(45,75)*60

zominventory = [z_zombie_obj,z_headbox_obj,z_conehead_obj]

grave_explode = function (){
    
    image_alpha=0.5
    vida -= 10;
}
