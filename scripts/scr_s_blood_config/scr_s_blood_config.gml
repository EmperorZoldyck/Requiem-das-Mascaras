///==================================================
/// Ativa ou desativa o sistema de sangue
///==================================================

function blood_enable(_enable)
{
    if (!instance_exists(obj_blood_manager))
        exit;

    with (obj_blood_manager)
    {
        blood_enabled = _enable;
    }
}

///==================================================
/// Define a qualidade do sangue
///
/// @param quality BLOOD_QUALITY
///==================================================

function blood_set_quality(_quality)
{
    if (!instance_exists(obj_blood_manager))
        exit;

    with (obj_blood_manager)
    {
        quality = _quality;

        blood_apply_quality();
    }
}

///==================================================
/// scr_blood_clear()
///==================================================

function scr_blood_clear()
{
    if (instance_exists(obj_blood_manager))
    {
        with (obj_blood_manager)
        {
            if (surface_exists(surface_blood))
            {
                surface_set_target(surface_blood);

                draw_clear_alpha(c_black, 0);

                surface_reset_target();
            }
        }
    }
}