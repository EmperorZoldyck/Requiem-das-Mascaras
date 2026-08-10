///==================================================
/// Reconstrói a Surface
///==================================================

if (!surface_exists(surface_blood))
{
    blood_surface_create();
}

///==================================================
/// Processa novos desenhos
///==================================================

process_stamp_buffer();

// Estatísticas
stats_particles =
instance_number(obj_part_blood);

stats_buffer =
array_length(stamp_buffer);