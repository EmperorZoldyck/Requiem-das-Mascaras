#region Estado

state = SCENE_STATE.OPENING;

scene_transition = SCENE_TRANSITION.FADE;

#endregion

#region Timeline

scene_total = 0;

scene_index = 0;

#endregion

#region Dados da cena

scene_sprite[0] = -1;

scene_target_x[0] = 0;
scene_target_y[0] = 0;

scene_target_scale_x[0] = 1;
scene_target_scale_y[0] = 1;

scene_angle[0] = 0;

scene_alpha_max[0] = 1;

scene_target_index = 0;

#endregion

#region Valores desenhados

scene_draw_x = 0;
scene_draw_y = 0;

scene_draw_scale_x = 1;
scene_draw_scale_y = 1;

scene_draw_angle = 0;

#endregion

#region Alpha

scene_alpha = 0;

scene_alpha_target = 1;

scene_alpha_speed = 0.08;

#endregion

#region Controle

scene_id = "";

scene_ready = false;

scene_busy = false;

#endregion

#region Callback

scene_finish_callback = noone;

#endregion

