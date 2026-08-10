/// @description
/// Atualiza a posição da caixa na GUI e processa a digitação/avanço de
/// página a cada frame.
/// Depende de: dialog_core.gml, dialog_update.gml.

#region Posição

scr_dialog_get_posicao();

#endregion

#region Atualização

scr_dialog_update_digitacao();

scr_dialog_update_paginas();

#endregion