function zombie_sunbean(_sunmode, _dmg){
    var _sun = _sunmode * floor(_dmg / 2);
    var _am = ceil(_sun / 50);
    
    for (var i = 0; i < _am; i++){
        
        var _cost = (_sun - 50 < 0) ? _sun % 50 : 50;
        _sun -= 50;
        
        create_sun(x + 10*i, y - 30, sol_flower_obj, _cost, 0.25 + 0.75 * (_cost / 50));
    }
}