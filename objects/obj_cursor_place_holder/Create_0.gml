// Registrar
cursor_set_interaction(CURSOR_CONTEXT.LOADING);

// Callbacks
cursor_on_enter = function() { show_message("Entrou") };
cursor_on_exit = function() { show_message("Saiu") };
cursor_on_hover = function() { show_debug_message("Estou aqui...") };
cursor_on_left_click = function() { show_message("Clicou") };
cursor_on_right_click = function() { show_message("Clicou, direito") };