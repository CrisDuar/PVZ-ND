function multiply_colors(_c1, _c2){

    var _r, _g, _b;
    
    _r = (color_get_red(_c1)/255) * (color_get_red(_c2)/255)
    _g = (color_get_green(_c1)/255) * (color_get_green(_c2)/255)
    _b = (color_get_blue(_c1)/255) * (color_get_blue(_c2)/255)
    
    return make_color_rgb(_r * 255, _g * 255, _b * 255)
}