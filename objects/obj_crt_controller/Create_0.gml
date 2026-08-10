/*
	obj_crt_controller - Create Event

	Garante singleton e inicializa o package.
*/

// --- Proteção de instância única (singleton) ---
if (instance_number(obj_crt_controller) > 1) {
	instance_destroy();
	exit;
}

depth = -999999;

// --- Inicializa o package (cria o CRT, aplica preset padrão) ---
crtpkg_init();

//crtpkg_set_preset(CRT_PRESET.TV_OLD);

var _crt = global.crtpkg_instance;

show_debug_message("========== CRT DUMP 01 ==========");

//--------------------------------
// GEOMETRY
//--------------------------------

show_debug_message("GEOMETRY");
show_debug_message("content_width      = " + string(_crt.geometry.content_width));
show_debug_message("content_height     = " + string(_crt.geometry.content_height));
show_debug_message("aspect_ratio       = " + string(_crt.geometry.aspect_ratio));
show_debug_message("zoom               = " + string(_crt.geometry.zoom));
show_debug_message("curvature          = " + string(_crt.geometry.curvature));
show_debug_message("offset_x           = " + string(_crt.geometry.offset_x));
show_debug_message("offset_y           = " + string(_crt.geometry.offset_y));
show_debug_message("do_int_scale       = " + string(_crt.geometry.do_int_scale));
show_debug_message("border_width       = " + string(_crt.geometry.border_width));
show_debug_message("border_brightness  = " + string(_crt.geometry.border_brightness));

show_debug_message("");

//--------------------------------
// LINES
//--------------------------------

show_debug_message("LINES");
show_debug_message("image_softness     = " + string(_crt.lines.image_softness));
show_debug_message("do_tate            = " + string(_crt.lines.do_tate));
show_debug_message("min_sigma          = " + string(_crt.lines.min_sigma));
show_debug_message("max_sigma          = " + string(_crt.lines.max_sigma));
show_debug_message("brightness         = " + string(_crt.lines.brightness));
show_debug_message("deconvergence      = " + string(_crt.lines.deconvergence));
show_debug_message("gamma              = " + string(_crt.lines.gamma));
show_debug_message("do_interlace       = " + string(_crt.lines.do_interlace));

show_debug_message("");

//--------------------------------
// MASK
//--------------------------------

show_debug_message("MASK");
show_debug_message("strength           = " + string(_crt.mask.strength));
show_debug_message("scale              = " + string(_crt.mask.scale));
show_debug_message("slot_strength      = " + string(_crt.mask.slot_strength));
show_debug_message("slot_height        = " + string(_crt.mask.slot_height));
show_debug_message("bright_fade        = " + string(_crt.mask.bright_fade));
show_debug_message("do_mirror          = " + string(_crt.mask.do_mirror));
show_debug_message("do_shadow          = " + string(_crt.mask.do_shadow));
show_debug_message("rgbx_repeat        = " + string(_crt.mask.rgbx_repeat_on_threes));

show_debug_message("");

//--------------------------------
// BLOOM
//--------------------------------

show_debug_message("BLOOM");
show_debug_message("enabled            = " + string(_crt.bloom.enabled));
show_debug_message("strength           = " + string(_crt.bloom.strength));
show_debug_message("passes             = " + string(_crt.bloom.passes));

show_debug_message("");

//--------------------------------
// NTSC
//--------------------------------

show_debug_message("NTSC");
show_debug_message("enabled            = " + string(_crt.ntsc.enabled));
show_debug_message("bandwidth          = " + string(_crt.ntsc.bandwidth));
show_debug_message("phase_line         = " + string(_crt.ntsc.phase_offset_per_line));
show_debug_message("phase_frame        = " + string(_crt.ntsc.phase_offset_per_frame));
show_debug_message("cable_noise        = " + string(_crt.ntsc.cable_noise));
show_debug_message("temporal_aa        = " + string(_crt.ntsc.temporal_aa));
show_debug_message("hsync_failure      = " + string(_crt.ntsc.hsync_failure));
show_debug_message("vsync_offset       = " + string(_crt.ntsc.vsync_offset));
show_debug_message("chroma_smear       = " + string(_crt.ntsc.chroma_smear));
show_debug_message("chroma_delay       = " + string(_crt.ntsc.chroma_delay));
show_debug_message("color_saturation   = " + string(_crt.ntsc.color_saturation));
show_debug_message("notch_filter_scale = " + string(_crt.ntsc.notch_filter_scale));
show_debug_message("color_temperature  = " + string(_crt.ntsc.color_temperature));
show_debug_message("sim_hz             = " + string(_crt.ntsc.sim_hz));

show_debug_message("========== END ==========");