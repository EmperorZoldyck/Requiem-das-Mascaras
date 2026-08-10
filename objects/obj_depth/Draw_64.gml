/// @description PACKAGE_DEPTH - DRAW GUI

if (!global.depth_debug)
{
	exit;
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(
	16,
	16,
	"DEPTH DEBUG: ON"
);