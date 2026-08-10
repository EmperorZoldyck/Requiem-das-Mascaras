/// @description PACKAGE_DEPTH - CLEAN UP

//------------------------------------------------
// Destrói a grid ao fechar o jogo
//------------------------------------------------

if (ds_exists(global.depth_grid, ds_type_grid))
{
	ds_grid_destroy(global.depth_grid);
}