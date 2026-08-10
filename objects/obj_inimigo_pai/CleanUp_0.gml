knockback_on_step = undefined;
knockback_on_end = undefined;
knockback_on_start = undefined;


if (ds_exists(lista_colisao, ds_type_list))
{
    ds_list_destroy(lista_colisao);
}


if (ds_exists(lista_knockback, ds_type_list))
{
    ds_list_destroy(lista_knockback);
}