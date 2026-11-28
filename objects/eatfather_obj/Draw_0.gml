draw_sprite_part_ext(sprite_index, image_index, 0, 0, abs(sprite_width), sprite_height-y_wtr-yy-23*sign(y_wtr), x-sprite_xoffset+irandom_range(-shake, shake), y-sprite_yoffset+y_wtr+yy, image_xscale, image_yscale, image_blend, image_alpha*lph_mod);

if electro=true{
draw_sprite_part_ext(electrozom_spr, electroimg, 0, 0, abs(sprite_width), sprite_height-y_wtr-yy-23*sign(y_wtr), x-sprite_xoffset+irandom_range(-shake, shake), y-sprite_yoffset+y_wtr+yy, image_xscale, image_yscale, c_white, 1);
}

if control_obj.invisible==false and water==true draw_sprite(agua2_spr,image_index,x,y)

if frozenstop>0 and canfreeze=true and water==false and congelado==true{
    dropice=true
    draw_sprite_ext(hielo_spr,0,x,y+5,image_xscale,1,0,c_white,1)
}