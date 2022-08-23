slice_width = 16 * 40;
slice_height = 32;
slice_left = 0;
slice_top = 32 * 10;
input_path = "C:\\Users\\biyec\\OneDrive\\Documentos\\GameMakerStudio2\\games\\Ice Cream Tycoon\\assets\\art\\Modern_Interiors\\2_Characters\\Character_Generator\\Bodies\\16x16";
output_subdir = "C:\\Users\\biyec\\OneDrive\\Documentos\\GameMakerStudio2\\games\\Ice Cream Tycoon\\assets\\art\\export";
prefix = "Human_Gift_";



files_processed = false;
files = [];
var _file = file_find_first(input_path+"\\*.png", 0);
if (_file != "") {
	array_push(files, _file);
	show_debug_message("Found "+_file);
}

do {
	_file = file_find_next();
	if (_file != "") {
		array_push(files, _file);
		show_debug_message("Found "+_file);
	}
}
until (_file == "");

file_find_close();

var _n = array_length(files);
if (!files_processed && _n > 0) {
	show_debug_message("Processing "+string(_n)+" files and creating slices of "+string(slice_width)+"x"+string(slice_height)+" at ("+string(slice_left)+","+string(slice_top)+")...");
	if (!directory_exists(output_subdir)) {
		directory_create(output_subdir);
	}
	
	for (var _i=0; _i<_n; _i++) {
		try {
			sprite_ref = sprite_add(input_path+"\\"+files[_i], 0, false, false, 0, 0);
		}
		catch (e) {
			show_debug_message(e.stacktrace);
		}
		
		var _w = sprite_get_width(sprite_ref);
		var _h = sprite_get_height(sprite_ref);
		show_debug_message("Processing: "+input_path+"\\"+files[_i]+" ("+string(_w)+"x"+string(_h)+")");
		surface_ref = surface_create(slice_width, slice_height);
		surface_set_target(surface_ref);
		draw_sprite_part(sprite_ref, 0, slice_left, slice_top, slice_width, slice_height, 0, 0);
		slice_sprite_ref = sprite_create_from_surface(surface_ref, 0, 0, slice_width, slice_height, false, false, 0, 0);
		sprite_save(slice_sprite_ref, 0, output_subdir+"\\"+prefix+files[_i]);
		surface_reset_target();
		sprite_delete(sprite_ref)
		surface_free(surface_ref);
	}
	
	
	files_processed = true;
	game_end();
}