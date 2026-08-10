if (!blood_enabled)
{
    exit;
}

if (surface_exists(surface_blood))
{
    draw_surface(
        surface_blood,
        0,
        0
    );
}
