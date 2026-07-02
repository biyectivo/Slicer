// Adults

frame_width = 16;
frame_height = 32;
				// w * number of frames * number of directions
slices_width = [frame_width * 6 * 4, // idle
				frame_width * 6 * 4, // walk
				frame_width * 6 * 1, // sleep
				frame_width * 6 * 2, // sit
				frame_width * 6 * 2, // stand
				frame_width * 12 * 1, // cellphone 4-9 loop
				frame_width * 12 * 1, // book 1-6 loop
				frame_width * 12 * 4, // pick up
				frame_width * 10 * 4 // gift
				];
slices_height = [frame_height,frame_height,frame_height,frame_height,frame_height,frame_height,frame_height,frame_height,frame_height];
slices_left = [0,0,0,0,0,0,0,0,0];
slices_top = [frame_height*1, frame_height*2, frame_height*3, frame_height*4, frame_height*5,	frame_height*6, frame_height*7, frame_height*9, frame_height*10];
prefixes = ["spr_Idle_",
			"spr_Walk_",
			"spr_Sleep_",
			"spr_Sit_",
			"spr_Stand_",
			"spr_Phone_",
			"spr_Book_",
			"spr_PickUp_",
			"spr_Gift_"];

input_paths = [	@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Bodies\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Outfits\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Hairstyles\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Eyes\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Accessories\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Smartphones\16x16",
				@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Books\16x16"]
				
				
output_subdirs = [ @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Bodies",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Outfits",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Hairstyles",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Eyes",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Accessories",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Smartphones",
				   @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Books"];
				   

// Modern exterior ones

//input_paths = [	@"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Exteriors\Modern_Exteriors_16x16\Character_Generator_Addons_16x16"];
//output_subdirs = [ @"C:\Users\biyec\GameMakerProjects\Other Others\Modern Limezu\Modern Exteriors\Modern_Exteriors_16x16\Character_Generator_Addons_16x16\Sliced"];				   



// Kids

//slices_width = [16 * 6 * 4, // idle
//				16 * 6 * 4, // walk
//				16 * 6 * 1, // sleep
//				];
//slices_height = [32,32,32];
//slices_left = [0,0,0];
//slices_top = [32*1, 32*2, 32*3];
//prefixes = ["Idle_",
//			"Walk_",
//			"Sleep_"
//			];

//input_paths = [	@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Bodies_kids\\16x16",
//				@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Outfits_kids\\16x16",
//				@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Hairstyles_kids\\16x16",
//				@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Eyes_kids\\16x16"
//				];
				
				
//output_subdirs = [	@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Bodies_kids",
//					@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Outfits_kids",
//					@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Hairstyles_kids",
//					@"C:\Users\biyec\OneDrive\Documentos\GameMakerStudio2\Other Others\Modern Limezu\Modern Interiors\2_Characters\Character_Generator\Sliced\Eyes_kids"];



//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


var _t = get_timer();
var _m = array_length(slices_width);

var _count = 0;
var _count_ok = 0;

for (var _j=0, _p=array_length(input_paths); _j<_p; _j++) {
	input_path = input_paths[_j];
	output_subdir = output_subdirs[_j];
	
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
		show_debug_message("Processing input dir: "+input_path);
		show_debug_message("Output dir: "+output_subdir);
			
		for (var _k = 0; _k<_m; _k++) {
			slice_width = slices_width[_k];
			slice_height = slices_height[_k];
			slice_left = slices_left[_k];
			slice_top = slices_top[_k];
			prefix = prefixes[_k];
			
			show_debug_message("Processing "+string(_n)+" files and creating slices of "+string(slice_width)+"x"+string(slice_height)+" at ("+string(slice_left)+","+string(slice_top)+")  prefix="+prefix);
			if (!directory_exists(output_subdir)) {
				directory_create(output_subdir);
			}
		
			surface_ref = surface_create(slice_width, slice_height);
			surface_set_target(surface_ref);
			
			for (var _i=0; _i<_n; _i++) {
				_count++;
				try {
					sprite_ref = sprite_add(input_path+"\\"+files[_i], 0, false, false, 0, 0);
					var _w = sprite_get_width(sprite_ref);
					var _h = sprite_get_height(sprite_ref);
					draw_clear_alpha(c_black, 0);
					draw_sprite_part(sprite_ref, 0, slice_left, slice_top, slice_width, slice_height, 0, 0);
					slice_sprite_ref = sprite_create_from_surface(surface_ref, 0, 0, slice_width, slice_height, false, false, 0, 0);
					suffix = string($"_strip{slice_width/frame_width}");
					
					var _file_name = output_subdir+"\\"+prefix+files[_i];
					_file_name = string_replace_all(_file_name, ".png", suffix+".png");
					sprite_save(slice_sprite_ref, 0, _file_name);
					
					show_debug_message(" [OK]"+input_path+"\\"+files[_i]+" ("+string(_w)+"x"+string(_h)+")");
					_count_ok++;
				}
				catch (e) {
					show_debug_message(" [KO]"+input_path+"\\"+files[_i]+" ("+string(_w)+"x"+string(_h)+")");
					show_debug_message(e.stacktrace);
				}
			}
			
			surface_reset_target();
			sprite_delete(sprite_ref)
			surface_free(surface_ref);					
		}
	
		files_processed = true;		
	}
}


_t = (get_timer()-_t)/1000000;
show_debug_message("Processed "+string(_count)+" files: "+string(_count_ok)+" OK ("+string_format(100*_count_ok/_count, 3, 2)+"%)");
show_debug_message(string_format(_t,4,4)+" seconds elapsed.");
game_end();