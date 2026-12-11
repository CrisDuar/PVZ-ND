event_inherited();

direction = 180;
team = 1;

rule_point_dir = true;
rule_dist_limit = true;
dist = 230;

trail_haspar = true;
trail_am = 3;
trail_part = control_obj.p5;
trail_freq = 20;

spd = 0
spd_min=4

spr = gardenerproy_spr
broke= - 1
particle= - 1

hit = ds_list_create()
dmg = 0;
maxhit = 100;

plant_apply_effect = function (_id){
    
    with(_id){
        if (canpoison){
            if (poison<=0) audio_sound_pitch(audio_play_sound(poison1_snd,1,false),random_range(1,1.4));
            if (wall) poison = 1200 else poison = 600;
            image_alpha=0.5
        }
    }
}

//Effect (freezing, poisoning, etc)
zombie_apply_effect = function(_id){
    
    with(_id){
        if (gooptime<60*5) gooptime=60*5
    }
}