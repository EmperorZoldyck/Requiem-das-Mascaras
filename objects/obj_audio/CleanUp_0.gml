/// ================================================
/// PACKAGE AUDIO CLEAN UP
/// ================================================

if(ds_exists(
    cooldown_map,
    ds_type_map
))
{
    ds_map_destroy(
        cooldown_map
    );
}