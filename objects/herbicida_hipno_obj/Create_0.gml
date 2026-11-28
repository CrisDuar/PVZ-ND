event_inherited();

rule_xlimit=true
xx_lim=230

spawn=0

spd = 0
spd_min=4

spr = gardended_spr
broke= - 1
particle= - 1
_xscale = -1

hit_zom = ds_list_create()
dmg_zom = 0;
maxhit_zom = 100;

//Effect (freezing, poisoning, etc)
apply_effect = function(_id){
    
    with(_id){
        if (gooptime<60*5) gooptime=60*5
    }
}