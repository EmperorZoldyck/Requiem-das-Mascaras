// =============================================================================
// PACKAGE_CRT
// Wrapper de controle para o SittingDuck's Advanced CRT Shader
// Não modifica o shader original. Usa apenas a API pública dele.
// =============================================================================

enum CRT_PRESET {
	NONE,
	SUPER_NINTENDO,
	MEGA_DRIVE,
	PS1,
	ARCADE,
	MONITOR_PVM,
	TV_OLD,
	TV_BROKEN,
	ANALOG_HORROR,
	VHS_HORROR,
	ANOS_80,
	CRT_PREMIUM,
	CRT_CLASSIC
}

#region Inicialização

/// @func crtpkg_init()
/// @desc [AJUSTADO] Inicializa todas as variáveis globais do package e cria a
///       instância do CRT. Deve ser chamado uma única vez, no Create Event do
///       obj_crt_controller (singleton). Agora também inicializa o override
///       explícito de resolução de conteúdo (ver crtpkg_set_content_size).
/// @return {Bool} true se inicializou com sucesso
function crtpkg_init() {

	// --- Estado geral do package ---
	global.crtpkg_enabled          = true;   // Se o efeito está ativo no momento
	global.crtpkg_current_preset   = CRT_PRESET.CRT_CLASSIC; // Preset padrão inicial
	global.crtpkg_previous_preset  = global.crtpkg_current_preset;
	global.crtpkg_instance         = undefined; // Referência ao struct CRT()

	// --- [NOVO] Override explícito de resolução de conteúdo ---
	// 0 = sem override; usa crtpkg_get_content_size() normalmente.
	// Defina via crtpkg_set_content_size(w, h).
	global.crtpkg_content_width    = 0;
	global.crtpkg_content_height   = 0;

	// --- Estado de transição (fade / Analog Horror) ---
	global.crtpkg_transition = {
		active     : false,
		phase      : "none", // "in" | "hold" | "out" | "none"
		timer      : 0,
		dur_in     : 0,
		dur_hold   : 0,
		dur_out    : 0,
		from_data  : undefined, // struct com os valores numéricos de partida
		to_data    : undefined  // struct com os valores numéricos alvo (Analog Horror)
	};

	// --- Cria a instância do CRT com segurança ---
	var _ok = crtpkg_safe_create_instance();

	if (_ok) {
		// Aplica o preset padrão assim que o CRT existir
		crtpkg_set_preset(global.crtpkg_current_preset);
	}

	return _ok;
}


/// @func crtpkg_safe_create_instance()
/// @desc Cria o struct CRT() protegendo o projeto contra a ausência do
///       asset original do shader (evita crash caso o SittingDuck CRT
///       Shader não esteja importado).
/// @return {Bool} true se a instância foi criada com sucesso
function crtpkg_safe_create_instance() {

	try {
		global.crtpkg_instance = new CRT();

		var _size = crtpkg_get_content_size();
		global.crtpkg_instance.configure_geometry({
			content_width  : _size[0],
			content_height : _size[1],
			aspect_ratio   : _size[0] / _size[1]
		});

		return true;

	} catch (_err) {
		// O asset do shader provavelmente não está importado no projeto.
		show_debug_message("[Package_CRT] ERRO: não foi possível criar o CRT. " +
			"Verifique se o asset 'SittingDuck's Advanced CRT Shader' está importado.");
		global.crtpkg_instance = undefined;
		global.crtpkg_enabled  = false;
		return false;
	}
}

#endregion


#region API Pública

/// @func crtpkg_enable()
/// @desc Ativa o efeito CRT.
function crtpkg_enable() {
	global.crtpkg_enabled = true;
}


/// @func crtpkg_disable()
/// @desc Desativa o efeito CRT (o jogo volta a desenhar normalmente).
function crtpkg_disable() {
	global.crtpkg_enabled = false;
}


/// @func crtpkg_toggle()
/// @desc Alterna entre ativado/desativado.
/// @return {Bool} O novo estado (true = ativado)
function crtpkg_toggle() {
	global.crtpkg_enabled = !global.crtpkg_enabled;
	return global.crtpkg_enabled;
}


/// @func crtpkg_is_enabled()
/// @desc Retorna se o CRT está ativado no momento.
/// @return {Bool}
function crtpkg_is_enabled() {
	return global.crtpkg_enabled;
}


/// @func crtpkg_set_enabled(enabled)
/// @desc Define diretamente o estado de ativação do CRT.
/// @param {Bool} enabled
function crtpkg_set_enabled(_enabled) {
	global.crtpkg_enabled = bool(_enabled);
}


/// @func crtpkg_set_preset(preset)
/// @desc Troca instantaneamente para um dos presets do CRT_PRESET.
///       Cancela qualquer transição de Analog Horror em andamento.
/// @param {Real} preset Um valor de CRT_PRESET
/// @return {Bool} true se aplicado com sucesso
function crtpkg_set_preset(_preset) {

	if not crtpkg_ensure_instance() {
		return false;
	}

	// Cancela qualquer fade em andamento para evitar conflito de valores
	global.crtpkg_transition.active = false;
	global.crtpkg_transition.phase  = "none";

	var _data = crtpkg_get_preset_data(_preset);

	if (is_undefined(_data)) {
		show_debug_message("[Package_CRT] Preset desconhecido: " + string(_preset));
		return false;
	}

	crtpkg_apply_preset_data(_data);

	global.crtpkg_previous_preset = global.crtpkg_current_preset;
	global.crtpkg_current_preset  = _preset;

	return true;
}


/// @func crtpkg_reload()
/// @desc Reaplica o preset atual do zero (útil após mudar a resolução de
///       conteúdo, garantindo que geometry.content_width/height estejam
///       corretos). NÃO é necessário chamar isso por causa de resize ou
///       fullscreen — o pipeline de saída já se adapta sozinho a cada frame.
function crtpkg_reload() {

	if not crtpkg_ensure_instance() {
		return;
	}

	var _size = crtpkg_get_content_size();
	global.crtpkg_instance.configure_geometry({
		content_width  : _size[0],
		content_height : _size[1],
		aspect_ratio   : _size[0] / _size[1]
	});

	crtpkg_set_preset(global.crtpkg_current_preset);
}


/// @func crtpkg_reset_defaults()
/// @desc Restaura o preset padrão de fábrica do package (CRT_PREMIUM) e
///       garante que o efeito esteja ativado.
function crtpkg_reset_defaults() {
	global.crtpkg_enabled = true;
	crtpkg_set_preset(CRT_PRESET.CRT_PREMIUM);
}


/// @func crtpkg_update()
/// @desc Deve ser chamado uma vez por Step (já está no Step Event do
///       obj_crt_controller). Atualiza a lógica interna de transição
///       (fade / Analog Horror).
function crtpkg_update() {

	if not crtpkg_ensure_instance() {
		return;
	}

	crtpkg_update_fade();
}


/// @func crtpkg_get_instance()
/// @desc Retorna a referência direta ao struct CRT() original, caso o
///       usuário precise chamar algo avançado da API do SittingDuck
///       manualmente (não recomendado para uso comum).
/// @return {Struct.CRT|undefined}
function crtpkg_get_instance() {
	return global.crtpkg_instance;
}


/// @func crtpkg_get_current_preset()
/// @desc Retorna o preset atualmente ativo (CRT_PRESET.*).
/// @return {Real}
function crtpkg_get_current_preset() {
	return global.crtpkg_current_preset;
}

/// @func crtpkg_get_preset_name()
/// @return {String}
function crtpkg_get_preset_name() {
	return crtpkg_preset_name(global.crtpkg_current_preset);
}

/// @func crtpkg_is_preset(preset)
/// @param preset
/// @return {Bool}
function crtpkg_is_preset(_preset) {
	return global.crtpkg_current_preset == _preset;
}

/// @func crtpkg_get_preset_count()
/// @return {Real}
function crtpkg_get_preset_count()
{
    // Último valor válido do enum
    return CRT_PRESET.CRT_PREMIUM;
}

/// @func crtpkg_cycle_next_preset()
/// @desc Avança para o próximo preset.
/// @return {Real} Preset atual
function crtpkg_cycle_next_preset()
{
    var max_preset = crtpkg_get_preset_count();

    var p = global.crtpkg_current_preset + 1;

    if (p > max_preset)
        p = CRT_PRESET.NONE;

    crtpkg_set_preset(p);

    return p;
}

/// @func crtpkg_cycle_previous_preset()
/// @desc Volta para o preset anterior.
/// @return {Real} Preset atual
function crtpkg_cycle_previous_preset()
{
    var max_preset = crtpkg_get_preset_count();

    var p = global.crtpkg_current_preset - 1;

    if (p < CRT_PRESET.NONE)
        p = max_preset;

    crtpkg_set_preset(p);

    return p;
}

/// @func crtpkg_start_analog_horror([dur_in], [dur_hold], [dur_out])
/// @desc Inicia a transição especial: preset atual -> ANALOG_HORROR -> volta
///       para o preset atual. "Momentos de loucura" mencionados no design.
/// @param {Real} [dur_in]   Frames de transição de entrada (default 30)
/// @param {Real} [dur_hold] Frames segurando o Analog Horror (default 90)
/// @param {Real} [dur_out]  Frames de transição de volta (default 45)
function crtpkg_start_analog_horror(_dur_in=30, _dur_hold=90, _dur_out=45) {

	if not crtpkg_ensure_instance() {
		return;
	}

	// Snapshot dos valores numéricos atuais do CRT (ponto de partida do fade)
	var _from = crtpkg_capture_fade_values();

	// Valores alvo: preset Analog Horror
	var _horror_data = crtpkg_get_preset_data(CRT_PRESET.ANALOG_HORROR);
	var _to = crtpkg_fade_values_from_preset_data(_horror_data);

	global.crtpkg_transition.active    = true;
	global.crtpkg_transition.phase     = "in";
	global.crtpkg_transition.timer     = 0;
	global.crtpkg_transition.dur_in    = max(1, _dur_in);
	global.crtpkg_transition.dur_hold  = max(0, _dur_hold);
	global.crtpkg_transition.dur_out   = max(1, _dur_out);
	global.crtpkg_transition.from_data = _from;
	global.crtpkg_transition.to_data   = _to;
}


/// @func crtpkg_stop_analog_horror()
/// @desc Cancela imediatamente qualquer transição de Analog Horror em
///       andamento e restaura o preset que estava ativo antes dela.
function crtpkg_stop_analog_horror() {

	if not crtpkg_ensure_instance() {
		return;
	}

	global.crtpkg_transition.active = false;
	global.crtpkg_transition.phase  = "none";

	crtpkg_set_preset(global.crtpkg_current_preset);
}

#endregion


#region API Interna

/// @func crtpkg_ensure_instance()
/// @desc Garante que o struct CRT() existe antes de qualquer operação.
///       Tenta recriar a instância uma vez, caso ela tenha sido perdida.
/// @return {Bool} true se há uma instância válida disponível
function crtpkg_ensure_instance() {

	if (is_undefined(global.crtpkg_instance)) {
		return crtpkg_safe_create_instance();
	}

	return true;
}


/// @func crtpkg_post_draw()
/// @desc [CORRIGIDO] Executa o desenho automático do CRT no backbuffer, com
///       todas as proteções necessárias (surface perdida, CRT ausente, CRT
///       desativado, erro no desenho). Esta é a correção da tela preta:
///       qualquer caminho que NÃO termine desenhando via CRT agora reativa
///       explicitamente o desenho automático da application_surface.
function crtpkg_post_draw() {

	// Sem CRT ou desativado: devolve o controle do desenho automático da
	// application_surface para a engine, caso ainda esteja desligado de um
	// frame anterior em que o CRT estava ativo.
	if (!global.crtpkg_enabled) {
		if (!application_surface_is_enabled()) {
			application_surface_draw_enable(true);
		}else{
			var r = global.crtpkg_instance.get_output_rect();

			draw_surface_stretched(
			    application_surface,
			    r.x,
			    r.y,
			    r.w,
			    r.h
			);
		}
		return;
	}

	if not crtpkg_ensure_instance() {
		if (!application_surface_is_enabled()) {
			application_surface_draw_enable(true);
		}
		return;
	}

	// Proteção contra application_surface perdida/inexistente
	if (!surface_exists(application_surface)) {
		return;
	}

	try {
		global.crtpkg_instance.draw_to_backbuffer();
	} catch (_err) {
		show_debug_message("[Package_CRT] Erro ao desenhar o CRT: " + string(_err));
		// Prefere mostrar o jogo sem o efeito a deixar a tela preta.
		if (!application_surface_is_enabled()) {
			application_surface_draw_enable(true);
		}
	}
}


/// @func crtpkg_cleanup()
/// @desc Libera as surfaces internas do CRT. Deve ser chamado no
///       Clean Up Event do obj_crt_controller.
function crtpkg_cleanup() {

	if (!is_undefined(global.crtpkg_instance)) {
		global.crtpkg_instance.cleanup();
		global.crtpkg_instance = undefined;
	}
}


/// @func crtpkg_apply_preset_data(data)
/// @desc Aplica um struct de configuração (geometry/lines/mask/bloom/ntsc)
///       na instância atual do CRT, usando exclusivamente a API pública
///       do SittingDuck (configure_*). content_width/height/aspect_ratio
///       são sempre recalculados dinamicamente, nunca hardcoded no preset.
/// @param {Struct} data
function crtpkg_apply_preset_data(_data) {

	if not crtpkg_ensure_instance() {
		return;
	}

	var _crt  = global.crtpkg_instance;
	var _size = crtpkg_get_content_size();

	// --- Geometry (mescla o tamanho de conteúdo atual com os dados do preset) ---
	var _geom = variable_struct_exists(_data, "geometry") ? _data.geometry : {};
	_geom[$ "content_width"]  = _size[0];
	_geom[$ "content_height"] = _size[1];
	_geom[$ "aspect_ratio"]   = _geom[$ "aspect_ratio"] ?? (_size[0] / _size[1]);
	_crt.configure_geometry(_geom);

	// --- Lines ---
	if (variable_struct_exists(_data, "lines")) {
		_crt.configure_lines(_data.lines);
	}

	// --- Mask ---
	if (variable_struct_exists(_data, "mask")) {
		_crt.configure_mask(_data.mask);
	}

	// --- Bloom ---
	if (variable_struct_exists(_data, "bloom")) {
		var _bloom_enable = _data.bloom[$ "enabled"] ?? true;
		_crt.configure_bloom(_bloom_enable, _data.bloom);
	}

	// --- NTSC ---
	if (variable_struct_exists(_data, "ntsc")) {
		var _ntsc_enable = _data.ntsc[$ "enabled"] ?? true;
		_crt.configure_ntsc(_ntsc_enable, _data.ntsc);
	}

	_crt.update_uniforms();
}

#endregion


#region Presets

/// @func crtpkg_get_preset_data(preset)
/// @desc Retorna o struct de configuração (geometry/lines/mask/bloom/ntsc)
///       correspondente a um CRT_PRESET. Não inclui content_width/height,
///       que são sempre resolvidos dinamicamente por crtpkg_apply_preset_data().
/// @param {Real} preset
/// @return {Struct|undefined}
function crtpkg_get_preset_data(_preset) {

	switch (_preset) {

		case CRT_PRESET.NONE:
			return {
				geometry: {
					curvature: 0.0,
					zoom: 1.0,
					border_width: 0.0,
					border_brightness: 0.0
				},

				lines: {
					brightness: 1.0,
					image_softness: 0.0,
					min_sigma: 0.50,
					max_sigma: 0.50,
					deconvergence: 0.0,
					do_interlace: false
				},

				mask: {
					strength: 0.0,
					slot_strength: 0.0,
					bright_fade: 0.0
				},

				bloom: {
					enabled: false,
					strength: 0.0,
					passes: 1
				},

				ntsc: {
					enabled: false,
					cable_noise: 0.0,
					chroma_smear: 0.0,
					chroma_delay: 0.0,
					hsync_failure: 0.0,
					vsync_failure: 0.0,
					color_saturation: 1.0,
					color_temperature: 0.0,
					notch_filter_scale: 1.0,
					temporal_aa: 0.0
				}
			};

		case CRT_PRESET.TV_OLD:
			// "TV Muito Velha"
			return {
				geometry: { curvature: 0.28, zoom: 1.05, border_width: 0.22, border_brightness: 0.45 },
				lines:    { brightness: 3.0, image_softness: 1.0, min_sigma: 0.28, max_sigma: 0.70, deconvergence: 0.40 },
				mask:     { strength: 1.0, scale: 1.0, slot_strength: 1.0, bright_fade: 0.75},
				bloom:    { enabled: true, strength: 0.55, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.08, chroma_smear: 14, color_saturation: 0.85,
				            color_temperature: -0.25, notch_filter_scale: 1.5, temporal_aa: 1.0 }
			};

		case CRT_PRESET.SUPER_NINTENDO:
			return {
				geometry: { curvature: 0.08, zoom: 1.01, border_width: 0.10, border_brightness: 0.20 },
				lines:    { brightness: 2.2, image_softness: 0.80, min_sigma: 0.20, max_sigma: 0.48, deconvergence: 0.10 },
				mask:     { strength: 0.95, scale: 1.0, slot_strength: 0.9 },
				bloom:    { enabled: true, strength: 0.18, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.01, chroma_smear: 4, color_saturation: 1.15,
				            color_temperature: 0.05, notch_filter_scale: 1.0, temporal_aa: 1.0 }
			};

		case CRT_PRESET.MEGA_DRIVE:
			return {
				geometry: { curvature: 0.10, zoom: 1.02, border_width: 0.12, border_brightness: 0.25 },
				lines:    { brightness: 2.6, image_softness: 0.75, min_sigma: 0.22, max_sigma: 0.55, deconvergence: 0.18 },
				mask:     { strength: 1.0, scale: 1.0, slot_strength: 1.0 },
				bloom:    { enabled: true, strength: 0.12, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.02, chroma_smear: 6, color_saturation: 1.25,
				            color_temperature: -0.05, notch_filter_scale: 1.2, temporal_aa: 1.0 }
			};

		case CRT_PRESET.PS1:
			return {
				geometry: { curvature: 0.15, zoom: 1.03, border_width: 0.15, border_brightness: 0.30 },
				lines:    { brightness: 2.8, image_softness: 1.0, min_sigma: 0.24, max_sigma: 0.60, deconvergence: 0.45 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.30, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.04, chroma_smear: 10, color_saturation: 0.90,
				            color_temperature: -0.10, notch_filter_scale: 1.30, temporal_aa: 1 }
			};

		case CRT_PRESET.VHS_HORROR:
			return {
				geometry: { curvature: 0.22, zoom: 1.04, border_width: 0.20, border_brightness: 0.45 },
				lines:    { brightness: 3.0, image_softness: 1.0, min_sigma: 0.30, max_sigma: 0.75, deconvergence: 0.55 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.60, passes: 4 },
				ntsc:     { enabled: true, cable_noise: 0.10, hsync_failure: 0.08, vsync_failure: 0.05,
				            chroma_smear: 14, color_saturation: 0.75, color_temperature: -0.40,
				            notch_filter_scale: 1.6, temporal_aa: 1 }
			};

		case CRT_PRESET.ARCADE:
			return {
				geometry: { curvature: 0.05, zoom: 1.00, border_width: 0.08, border_brightness: 0.15 },
				lines:    { brightness: 3.2, image_softness: 0.70, min_sigma: 0.18, max_sigma: 0.45, deconvergence: 0.12 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.35, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.01, chroma_smear: 2, color_saturation: 1.20,
				            color_temperature: 0.00, notch_filter_scale: 1.00, temporal_aa: 1 }
			};

		case CRT_PRESET.ANOS_80:
			return {
				geometry: { curvature: 0.20, zoom: 1.05, border_width: 0.22, border_brightness: 0.45 },
				lines:    { brightness: 2.8, image_softness: 0.95, min_sigma: 0.26, max_sigma: 0.65, deconvergence: 0.30 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.40, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.05, chroma_smear: 12, color_saturation: 0.90,
				            color_temperature: -0.20, notch_filter_scale: 1.40, temporal_aa: 1 }
			};

		case CRT_PRESET.MONITOR_PVM:
			return {
				geometry: { curvature: 0.02, zoom: 1.00, border_width: 0.05, border_brightness: 0.10 },
				lines:    { brightness: 2.0, image_softness: 0.45, min_sigma: 0.18, max_sigma: 0.42, deconvergence: 0.05 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.08, passes: 2 },
				ntsc:     { enabled: true, cable_noise: 0, chroma_smear: 0, color_saturation: 1.05,
				            color_temperature: 0, notch_filter_scale: 1, temporal_aa: 1 }
			};

		case CRT_PRESET.TV_BROKEN:
			// "TV Quebrada"
			return {
				geometry: { curvature: 0.30, zoom: 1.06, border_width: 0.24, border_brightness: 0.50 },
				lines:    { brightness: 3.2, image_softness: 1, min_sigma: 0.30, max_sigma: 0.80, deconvergence: 0.60 },
				mask:     { strength: 1, scale: 1, slot_strength: 1 },
				bloom:    { enabled: true, strength: 0.70, passes: 4 },
				ntsc:     { enabled: true, cable_noise: 0.15, hsync_failure: 0.12, vsync_failure: 0.08,
				            chroma_smear: 16, color_saturation: 0.70, color_temperature: -0.50,
				            notch_filter_scale: 1.80, temporal_aa: 1 }
			};

		case CRT_PRESET.CRT_PREMIUM:
			return {
				geometry: { curvature: 0.10, zoom: 1.015, border_width: 0.12, border_brightness: 0.22 },
				lines:    { brightness: 2.35, image_softness: 0.82, min_sigma: 0.22, max_sigma: 0.55, deconvergence: 0.14 },
				mask:     { strength: 1.0, scale: 1.0, slot_strength: 1.0 },
				bloom:    { enabled: true, strength: 0.22, passes: 3 },
				ntsc:     { enabled: true, cable_noise: 0.012, chroma_smear: 5, color_saturation: 1.10,
				            color_temperature: -0.05, notch_filter_scale: 1.10, temporal_aa: 1.0 }
			};
			
		case CRT_PRESET.CRT_CLASSIC:
			// "TV de Tubo Clássica - Pixel Art SNES"
			return {
				geometry: {
					curvature: 0.08, // Antes: 0.18
					zoom: 1.025,
					border_width: 0.10,
					border_brightness: 0.18
				},

				lines: {
					brightness: 1.55,
					image_softness: 0.25, // Antes: 0.35
					min_sigma: 0.35,
					max_sigma: 0.50,
					deconvergence: 0.15, // Antes: 0.05
					do_interlace: false
				},

				mask: {
					strength: 0.30, // Antes: 0.45
					scale: 1.0,
					slot_strength: 0.30,
					bright_fade: 0.20
				},

				bloom: {
					enabled: true,
					strength: 0.16,
					passes: 2
				},

				ntsc: {
					enabled: true,
					cable_noise: 0.005,
					chroma_smear: 2,
					chroma_delay: 0.15,
					hsync_failure: 0.0,
					vsync_failure: 0.0,
					color_saturation: 1.05,
					color_temperature: -0.08,
					notch_filter_scale: 1.05,
					temporal_aa: 0.75
				}
			};



		case CRT_PRESET.ANALOG_HORROR:
			// Preset intencionalmente extremo, usado apenas em transições
			// via crtpkg_start_analog_horror(). Ajuste os valores abaixo se
			// quiser suavizar o efeito ("ficou muito forte" — reduza os
			// campos de cable_noise / hsync_failure / vsync_failure /
			// chroma_smear / deconvergence primeiro).
			return {
				geometry: { curvature: 0.45, zoom: 1.10, border_width: 0.30, border_brightness: 0.60 },
				lines:    { brightness: 3.6, image_softness: 1.0, min_sigma: 0.35, max_sigma: 1.0, deconvergence: 0.85 },
				mask:     { strength: 1.0, scale: 1.0, slot_strength: 1.0 },
				bloom:    { enabled: true, strength: 0.90, passes: 5 },
				ntsc:     { enabled: true, cable_noise: 0.30, hsync_failure: 0.35, vsync_failure: 0.25,
				            chroma_smear: 16, chroma_delay: 3.0, color_saturation: 0.55,
				            color_temperature: -0.70, notch_filter_scale: 2.0, temporal_aa: 0.2 }
			};
	}

	return undefined;
}

#endregion


#region Helpers

/// @func crtpkg_get_content_size()
/// @desc [CORRIGIDO / PADRONIZADO] ÚNICA fonte da verdade para a resolução
///       interna de CONTEÚDO (geometry.content_width/height) do CRT. Essa
///       resolução representa o "tubo" simulado (ex: 320x240) e é
///       INDEPENDENTE do tamanho da janela, fullscreen ou monitor — ela só
///       deve mudar quando o PRÓPRIO JOGO decide mudar a resolução de
///       design (via crtpkg_set_content_size()), nunca por causa de
///       resize/fullscreen.
///
///       Ordem de prioridade:
///       1) global.crtpkg_content_width/height   (override explícito)
///       2) global.largura_camera / altura_camera (convenção já usada no projeto)
///       3) camera_get_view_width/height da view 0 da room atual
///       4) room_width / room_height (último recurso)
///
///       Importante: esta função NUNCA usa window_get_width/height,
///       display_get_width/height ou surface_get_width(application_surface)
///       como fonte — esses valores descrevem a SAÍDA (onde desenhar), não
///       o CONTEÚDO (o que desenhar). Ver CRT.get_output_rect() para a
///       fonte da verdade da saída.
/// @return {Array<Real>} [largura, altura]
function crtpkg_get_content_size() {

	// 1) Override explícito, se o jogo tiver chamado crtpkg_set_content_size()
	if (variable_global_exists("crtpkg_content_width") && variable_global_exists("crtpkg_content_height")) {
		if (global.crtpkg_content_width > 0 && global.crtpkg_content_height > 0) {
			return [global.crtpkg_content_width, global.crtpkg_content_height];
		}
	}

	// 2) Compatibilidade com o padrão de globais já usado no projeto
	if (variable_global_exists("largura_camera") && variable_global_exists("altura_camera")) {
		if (global.largura_camera > 0 && global.altura_camera > 0) {
			return [global.largura_camera, global.altura_camera];
		}
	}

	// 3) View/câmera 0 da room atual, se estiver configurada
	if (view_enabled && view_visible[0]) {
		var _vw = camera_get_view_width(view_camera[0]);
		var _vh = camera_get_view_height(view_camera[0]);
		if (_vw > 0 && _vh > 0) {
			return [_vw, _vh];
		}
	}

	// 4) Último recurso: dimensões da room
	return [max(1, room_width), max(1, room_height)];
}


/// @func crtpkg_set_content_size(width, height)
/// @desc [NOVO] Define explicitamente a resolução interna de conteúdo
///       (design resolution) que o CRT deve emular, e força a reaplicação
///       da geometria/preset de acordo. Use isso ao invés de deixar
///       resize/fullscreen alterarem o conteúdo — a resolução interna do
///       CRT é uma escolha de design do jogo, não do monitor.
/// @param {Real} width
/// @param {Real} height
function crtpkg_set_content_size(_width, _height) {

	global.crtpkg_content_width  = max(1, round(_width));
	global.crtpkg_content_height = max(1, round(_height));

	crtpkg_reload();
}


/// @func crtpkg_preset_name(preset)
/// @desc Retorna o nome legível (string) de um CRT_PRESET, útil para debug
///       ou UI de seleção de preset.
/// @param {Real} preset
/// @return {String}
function crtpkg_preset_name(_preset) {

	switch (_preset) {
		case CRT_PRESET.NONE: return "Sem efeito";
		case CRT_PRESET.SUPER_NINTENDO: return "Super Nintendo";
		case CRT_PRESET.MEGA_DRIVE:     return "Mega Drive";
		case CRT_PRESET.PS1:            return "PS1";
		case CRT_PRESET.ARCADE:         return "Arcade";
		case CRT_PRESET.MONITOR_PVM:    return "Monitor PVM (Sony)";
		case CRT_PRESET.TV_OLD:         return "TV Muito Velha";
		case CRT_PRESET.TV_BROKEN:      return "TV Quebrada";
		case CRT_PRESET.ANALOG_HORROR:  return "Analog Horror";
		case CRT_PRESET.VHS_HORROR:     return "VHS Horror";
		case CRT_PRESET.ANOS_80:        return "Anos 80";
		case CRT_PRESET.CRT_PREMIUM:    return "CRT Premium";
		case CRT_PRESET.CRT_CLASSIC:    return "CRT Classic";
	}

	return "Desconhecido";
}

#endregion


#region Fade

/// @func crtpkg_capture_fade_values()
/// @desc Captura os valores numéricos atuais do CRT que participam do fade
///       de Analog Horror (curvature, noise, bloom, temperature,
///       deconvergence, smear...).
/// @return {Struct}
function crtpkg_capture_fade_values() {

	var _crt = global.crtpkg_instance;

	return {
		curvature       : _crt.geometry.curvature,
		cable_noise     : _crt.ntsc.cable_noise,
		hsync_failure   : _crt.ntsc.hsync_failure,
		vsync_failure   : _crt.ntsc.vsync_offset,
		bloom_strength  : _crt.bloom.strength,
		color_temp      : _crt.ntsc.color_temperature,
		color_sat       : _crt.ntsc.color_saturation,
		deconvergence   : _crt.lines.deconvergence,
		chroma_smear    : _crt.ntsc.chroma_smear,
		notch_scale     : _crt.ntsc.notch_filter_scale
	};
}


/// @func crtpkg_fade_values_from_preset_data(data)
/// @desc Extrai, de um struct de preset (geometry/lines/mask/bloom/ntsc),
///       apenas os campos usados no fade de Analog Horror, com defaults
///       seguros caso o preset não defina algum deles.
/// @param {Struct} data
/// @return {Struct}
function crtpkg_fade_values_from_preset_data(_data) {

	var _geom  = _data[$ "geometry"] ?? {};
	var _lines = _data[$ "lines"]    ?? {};
	var _bloom = _data[$ "bloom"]    ?? {};
	var _ntsc  = _data[$ "ntsc"]     ?? {};

	return {
		curvature       : _geom[$ "curvature"]           ?? 0.1,
		cable_noise     : _ntsc[$ "cable_noise"]         ?? 0.0,
		hsync_failure   : _ntsc[$ "hsync_failure"]       ?? 0.0,
		vsync_failure   : _ntsc[$ "vsync_failure"]       ?? 0.0,
		bloom_strength  : _bloom[$ "strength"]           ?? 0.2,
		color_temp      : _ntsc[$ "color_temperature"]   ?? 0.0,
		color_sat       : _ntsc[$ "color_saturation"]    ?? 1.0,
		deconvergence   : _lines[$ "deconvergence"]      ?? 0.2,
		chroma_smear    : _ntsc[$ "chroma_smear"]        ?? 4,
		notch_scale     : _ntsc[$ "notch_filter_scale"]  ?? 1.0
	};
}


/// @func crtpkg_apply_fade_values(values)
/// @desc Aplica um struct de valores intermediários (gerado por
///       crtpkg_capture_fade_values / lerp) diretamente no CRT, via API
///       pública configure_*.
/// @param {Struct} values
function crtpkg_apply_fade_values(_values) {

	var _crt = global.crtpkg_instance;

	_crt.configure_geometry({ curvature: _values.curvature });

	_crt.configure_ntsc(true, {
		cable_noise        : _values.cable_noise,
		hsync_failure      : _values.hsync_failure,
		vsync_failure      : _values.vsync_failure,
		color_temperature  : _values.color_temp,
		color_saturation   : _values.color_sat,
		chroma_smear       : _values.chroma_smear,
		notch_filter_scale : _values.notch_scale
	});

	_crt.configure_lines({ deconvergence: _values.deconvergence });

	_crt.configure_bloom(true, { strength: _values.bloom_strength });
}


/// @func crtpkg_lerp_fade_values(a, b, t)
/// @desc Interpola linearmente entre dois structs de valores de fade.
/// @param {Struct} a
/// @param {Struct} b
/// @param {Real} t 0.0 a 1.0
/// @return {Struct}
function crtpkg_lerp_fade_values(_a, _b, _t) {

	return {
		curvature      : lerp(_a.curvature,      _b.curvature,      _t),
		cable_noise    : lerp(_a.cable_noise,    _b.cable_noise,    _t),
		hsync_failure  : lerp(_a.hsync_failure,  _b.hsync_failure,  _t),
		vsync_failure  : lerp(_a.vsync_failure,  _b.vsync_failure,  _t),
		bloom_strength : lerp(_a.bloom_strength, _b.bloom_strength, _t),
		color_temp     : lerp(_a.color_temp,     _b.color_temp,     _t),
		color_sat      : lerp(_a.color_sat,      _b.color_sat,      _t),
		deconvergence  : lerp(_a.deconvergence,  _b.deconvergence,  _t),
		chroma_smear   : lerp(_a.chroma_smear,    _b.chroma_smear,   _t),
		notch_scale    : lerp(_a.notch_scale,    _b.notch_scale,    _t)
	};
}


/// @func crtpkg_update_fade()
/// @desc Avança a máquina de estados da transição de Analog Horror
///       (in -> hold -> out). Chamado a cada Step por crtpkg_update().
function crtpkg_update_fade() {

	var _tr = global.crtpkg_transition;

	if (!_tr.active) {
		return;
	}

	_tr.timer++;

	switch (_tr.phase) {

		case "in": {
			var _t = clamp(_tr.timer / _tr.dur_in, 0, 1);
			var _values = crtpkg_lerp_fade_values(_tr.from_data, _tr.to_data, _t);
			crtpkg_apply_fade_values(_values);

			if (_tr.timer >= _tr.dur_in) {
				_tr.phase = (_tr.dur_hold > 0) ? "hold" : "out";
				_tr.timer = 0;
			}
			break;
		}

		case "hold": {
			// Mantém os valores do Analog Horror, com uma leve variação de
			// ruído para reforçar a sensação de instabilidade.
			var _flicker = {
				curvature      : _tr.to_data.curvature,
				cable_noise    : _tr.to_data.cable_noise + (random(0.05) - 0.025),
				hsync_failure  : _tr.to_data.hsync_failure,
				vsync_failure  : _tr.to_data.vsync_failure,
				bloom_strength : _tr.to_data.bloom_strength,
				color_temp     : _tr.to_data.color_temp,
				color_sat      : _tr.to_data.color_sat,
				deconvergence  : _tr.to_data.deconvergence,
				chroma_smear   : _tr.to_data.chroma_smear,
				notch_scale    : _tr.to_data.notch_scale
			};
			crtpkg_apply_fade_values(_flicker);

			if (_tr.timer >= _tr.dur_hold) {
				_tr.phase = "out";
				_tr.timer = 0;
			}
			break;
		}

		case "out": {
			var _t2 = clamp(_tr.timer / _tr.dur_out, 0, 1);
			var _values2 = crtpkg_lerp_fade_values(_tr.to_data, _tr.from_data, _t2);
			crtpkg_apply_fade_values(_values2);

			if (_tr.timer >= _tr.dur_out) {
				_tr.active = false;
				_tr.phase  = "none";
				// Reaplica o preset original "limpo" para eliminar qualquer
				// resíduo de interpolação nos campos não cobertos pelo fade.
				crtpkg_set_preset(global.crtpkg_current_preset);
			}
			break;
		}
	}
}

#endregion


#region Utilidades

/// @func crtpkg_debug_print()
/// @desc Imprime no console de debug o estado atual do package. Útil
///       durante o desenvolvimento.
function crtpkg_debug_print() {

	show_debug_message(
		"[Package_CRT] enabled=" + string(global.crtpkg_enabled) +
		" | preset=" + crtpkg_preset_name(global.crtpkg_current_preset) +
		" | transition_active=" + string(global.crtpkg_transition.active) +
		" | transition_phase=" + string(global.crtpkg_transition.phase)
	);
}


/// @func crtpkg_get_mouse()
/// @desc Atalho para global.crtpkg_instance.get_mouse(), já protegido
///       contra ausência de instância.
/// @return {Struct|undefined} { x, y, valid, view_index } ou undefined
function crtpkg_get_mouse() {

	if not crtpkg_ensure_instance() {
		return undefined;
	}

	return global.crtpkg_instance.get_mouse();
}

#endregion