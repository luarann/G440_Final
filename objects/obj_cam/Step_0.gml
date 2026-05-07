if !instance_exists(obj_player) exit;

var _camw = camera_get_view_width(view_camera[0]);
var _camh = camera_get_view_height(view_camera[0]);


var _camx = obj_player.x - _camw/2;
var _camy = obj_player.y -_camh/2;


_camx = clamp(_camx, 0, room_width - _camw);
_camy = clamp(_camy, 0, room_height - _camh);


camera_set_view_pos(view_camera[0], _camx, _camy);