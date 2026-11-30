/// @description create_explosion(x,y,type,xsize,ysize,sfx, shake [optional], damage [optional], explodonator [optional])
/// @param x
/// @param y
/// @param type
/// @param xsize
/// @param ysize
/// @param sfx
/// @param  shake [optional]
/// @param  damage [optional]
/// @param  explodonator [optional]
function create_explosion(xx, yy, type, xsize, ysize, sfx = -1, shake = 15, dmg = 70, logro = false) {

	if (global.gameover) exit;
    
    if (sfx != -1) audio_play_sound(sfx,1,false)
    control_obj.shake = shake
    
    var _collision = function (_obj, _xx, _yy, _xs, _ys){
        
        var _list = ds_list_create();
        
        collision_rectangle_list(_xx-(83*(_xs/2)),_yy-(88*(_ys/2)),_xx+(83*(_xs/2)),_yy+(88*(_ys/2)), _obj, false, true, _list, false)
        
        return _list
    }
    
    var _zombies = _collision(eatfather_obj, xx, yy, xsize, ysize);
    var _graves = _collision(gravedetect_obj, xx, yy, xsize, ysize);
    var _plants = _collision(typeplant2_obj, xx, yy, xsize, ysize);
    var _vases = _collision(vase_obj, xx, yy, xsize, ysize);
                
    switch(type){
        default: //Just zombies and graves
            if (logro) logros_obj.explodonator = 0;
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (hipno) continue;
                    
                    zombie_explode();
                    if (logro) logros_obj.explodonator++
                }
            }
            
            for (var i = 0; i < ds_list_size(_graves); i++){
                
                with(_graves[| i]){
                    grave_explode();
                }
            }
            
        break
    
        case 1://just plants and vases
            
            for (var i = 0; i < ds_list_size(_plants); i++){
                
                with(_plants[| i]){
                    plant_explode();
                }
            }
            
            for (var i = 0; i < ds_list_size(_vases); i++){
                
                with(_vases[| i]){
                    event_user(0);
                }
            }
        break;
    
        case 2://plants, zombies and graves
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    zombie_explode();
                }
            }

            for (var i = 0; i < ds_list_size(_plants); i++){
                
                with(_plants[| i]){
                    plant_explode();
                }
            }
            
            for (var i = 0; i < ds_list_size(_graves); i++){
                
                with(_graves[| i]){
                    grave_explode();
                }
            }
            
        break
    
        case 3: //Poison zombies
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (hipno) continue;
                    
                    vida-=10
                    if (gooptime<60*12) gooptime=60*12
                    if (goopstun<60*8) goopstun=60*8
                }
            }
        break
    
    
        case 4: //Just zombies and graves (weak - torchwood)
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (hipno) continue;
                    
                    if (control_obj.gameplay_modifier[14] == false) image_alpha=0.5
                    puertavida-=dmg
                    vida-=dmg
                    if (vida <= 0) zombie_explode();
                }
            }

            
            for (var i = 0; i < ds_list_size(_graves); i++){
                
                with(_graves[| i]){
                    vida-=dmg
                    image_alpha=0.5
                }
            }
        break
    
        case 5: //Poison plants and hipno zombies
            
            for (var i = 0; i < ds_list_size(_plants); i++){
                
                with(_plants[| i]){
                    event_perform(ev_collision,poisontile_obj);
                }
            }
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (!hipno) continue;
                    
                    vida-=10
                    if (gooptime<60*12) gooptime=60*12
                    if (goopstun<60*8) goopstun=60*8
                }
            }
        break
    
        case 6: //Burn plants
            
            for (var i = 0; i < ds_list_size(_plants); i++){
                
                with(_plants[| i]){
                    plant_burned();
                }
            }
        break
    
        case 7: //Poison zombies and hurt graves with config dmg and less time (deadly nightshade)
            
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (object_index == zombiediana_obj) continue;
                    if (hipno) continue;
                        
                    
                    vida-=dmg
                    if (gooptime<60*1.5) gooptime=60*1.5
                }
            }


            for (var i = 0; i < ds_list_size(_graves); i++){
                
                with(_graves[| i]){
                    image_alpha = 0.5;
                    vida-=dmg;
                }
            }
        break
    
        case 8: //Just zombies and graves (area damage by lobbed plants)
            
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){
                    
                    if (hipno) continue;
                    
                    if (control_obj.gameplay_modifier[14] == false) image_alpha=0.5
                    vida-=dmg
                }
            }


            for (var i = 0; i < ds_list_size(_graves); i++){
                
                with(_graves[| i]){
                    image_alpha = 0.5;
                    vida-=dmg;
                }
            }
            
        break
    }
    
    ds_list_destroy(_zombies);
    ds_list_destroy(_graves);
    ds_list_destroy(_plants);
    ds_list_destroy(_vases);
}
