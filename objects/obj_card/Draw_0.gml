//https://www.reddit.com/r/gamemaker/comments/1gxwdnx/cant_seem_to_get_3d_card_effect_right/ if this works holy lifesaver


// Direction in angles between the card's origin and the mouse pointer
var _angle = point_direction(x ,y, mouse_x, mouse_y);
var _angle_x = dcos(_angle);
var _angle_y = dsin(_angle);

// Distance between the origin and the mouse pointer
var _dist_x = clamp(abs(x - mouse_x)/10, 0, 15);
var _dist_y = clamp(abs(y - mouse_y)/10, 0, 15);
var _dist = clamp(point_distance(x ,y, mouse_x, mouse_y)/10, 0, 10);

// Draw the sprite
draw_sprite_pos(sprite_index, -1,

  // Top left corner 
  bbox_left + _dist_y*_angle_y + _dist_x * abs(_angle_x), 
  bbox_top + _dist_y*abs(_angle_y) - _dist_x * _angle_x,

  // Top right corner
  bbox_right - _dist_y*_angle_y - _dist_x * abs(_angle_x), 
  bbox_top + _dist_y*abs(_angle_y) + _dist_x * _angle_x,

  // Bottom right corner
  bbox_right + _dist_y*_angle_y - _dist_x * abs(_angle_x), 
  bbox_bottom - _dist_y*abs(_angle_y) - _dist_x * _angle_x,

  // Bottom left corner
  bbox_left - _dist_y*_angle_y + _dist_x * abs(_angle_x), 
  bbox_bottom - _dist_y*abs(_angle_y) + _dist_x * _angle_x,

  1
);
//it worked i love the internet



//hey yoyogames js add a draw_text_pos already
var _surf=surface_create(sprite_width,sprite_height);
surface_set_target(_surf);
draw_clear_alpha(c_black,0);
draw_set_font(fnt_card)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);


draw_text_color(40,8,name,c_black,c_black,c_black,c_black,1);


draw_set_valign(fa_top);
draw_text_ext_color(40,50,description,8,75,c_black,c_black,c_black,c_black,1);

draw_text_ext_color(40,100,stats,8,75,c_black,c_black,c_black,c_black,1);



draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_sprite(upgrade,-1,16,16);

surface_reset_target();

var sprite = sprite_create_from_surface(_surf,0,0,surface_get_width(_surf),surface_get_height(_surf),false,false,40,60);

draw_sprite_pos(sprite,-1, 

  // Top left corner 
  bbox_left + _dist_y*_angle_y + _dist_x * abs(_angle_x), 
  bbox_top + _dist_y*abs(_angle_y) - _dist_x * _angle_x,

  // Top right corner
  bbox_right - _dist_y*_angle_y - _dist_x * abs(_angle_x), 
  bbox_top + _dist_y*abs(_angle_y) + _dist_x * _angle_x,

  // Bottom right corner
  bbox_right + _dist_y*_angle_y - _dist_x * abs(_angle_x), 
  bbox_bottom - _dist_y*abs(_angle_y) - _dist_x * _angle_x,

  // Bottom left corner
  bbox_left - _dist_y*_angle_y + _dist_x * abs(_angle_x), 
  bbox_bottom - _dist_y*abs(_angle_y) + _dist_x * _angle_x,

  1);
  
  
surface_free(_surf);