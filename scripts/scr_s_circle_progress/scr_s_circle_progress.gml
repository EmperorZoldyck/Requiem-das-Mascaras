// =====================================================================
// MODULE_CIRCLEPROGRESS
// -----------------------------------------------------------------
// Modulo generico de progresso circular para GameMaker (LTS 2026).
// Suporta HP, Mana, Escudo, Cooldown, Tempo, Energia, Oxigenio,
// Barra de carregamento, Especial ou qualquer valor entre 0 e um maximo.
//
// Arquitetura 100% baseada em STRUCTS. Sem surfaces, sem shaders.
// Apenas draw_primitive (pr_trianglefan / pr_trianglestrip).
//
// Uso basico:
//
//     progress = circle_progress_create();
//
//     progress.hp = circle_progress_add(progress);
//     circle_progress_set_max(progress.hp, 100);
//     circle_progress_set_value(progress.hp, 100);
//
//     // No Step:
//     circle_progress_update(progress);
//
//     // No Draw / Draw GUI:
//     circle_progress_draw(x, y, progress.hp);
//
// Todas as funcoes publicas usam o prefixo "circle_progress_" para
// nunca conflitar com nomes nativos do GameMaker.
// =====================================================================

#region ENUMS

	// Estilo visual do circulo de progresso.
	enum CIRCLE_PROGRESS_STYLE
	{
		PIE,  // Preenchimento tipo "pizza", do centro ate a borda
		RING  // Anel (contorno) com espessura configuravel
	}

#endregion

#region CREATE

	/// @function circle_progress_create()
	/// @description Cria um "manager" de circulos de progresso. Um manager
	///              guarda a lista de todos os circulos criados com
	///              circle_progress_add() para que circle_progress_update()
	///              consiga atualizar todos eles com uma unica chamada.
	/// @returns {Struct} manager
	function circle_progress_create()
	{
		return {

			// Colecao interna de circulos registrados neste manager.
			collection : []

		};
	}

	/// @function circle_progress_add(_manager)
	/// @description Cria um novo circulo de progresso com configuracao
	///              padrao, registra ele no manager informado e retorna
	///              o struct do circulo para o usuario guardar e configurar.
	/// @param {Struct} _manager  Manager criado com circle_progress_create()
	/// @returns {Struct} circle
	function circle_progress_add(_manager)
	{
		var _circle = {

			//----------------------------------
			// Estado geral
			//----------------------------------

			active   : true,
			visible  : true,

			//----------------------------------
			// Valores
			//----------------------------------

			value     : 0,
			max_value : 100,
			percent   : 0,

			//----------------------------------
			// Delay (barra atrasada / dano-cura)
			//----------------------------------

			delay_enable : true,
			delay_value  : 0,
			delay_speed  : .12,

			//----------------------------------
			// Aparencia / transformacao
			//----------------------------------

			alpha    : 1,
			rotation : 0,
			scale    : 1,
			radius   : 32,

			start_angle : -90,
			clockwise   : true,

			style     : CIRCLE_PROGRESS_STYLE.PIE,
			thickness : 6,
			sections  : 60,

			offset_x : 0,
			offset_y : 0,

			//----------------------------------
			// Cores
			//----------------------------------

			color_front      : c_red,
			color_delay      : c_white,
			color_background : c_black,

			//----------------------------------
			// Fundo (background)
			//----------------------------------

			background_visible : true, // false = nao desenha nenhum fundo
			background_alpha   : 1,    // alpha exclusivo do fundo (cor OU sprite)

			//----------------------------------
			// Sprites (-1 = desativado, usa apenas cor)
			//----------------------------------

			sprite_front      : -1,
			sprite_delay      : -1,
			sprite_background : -1,

			//----------------------------------
			// Icone central
			//----------------------------------

			sprite_center          : -1,
			sprite_center_scale    : 1,
			sprite_center_rotation : 0,
			sprite_center_color    : c_white,
			sprite_center_alpha    : 1,

			center_offset_x : 0, // corrige sprites cujo centro visual nao esta na origem
			center_offset_y : 0,

			hide_center_when_empty : false // true = esconde o icone quando value <= 0

		};

		array_push(_manager.collection, _circle);

		return _circle;
	}

	/// @function circle_progress_copy(_circle, _manager)
	/// @description Cria uma copia independente de um circulo existente,
	///              com todas as configuracoes duplicadas. Util para criar
	///              varios circulos parecidos (ex: mana a partir do hp) sem
	///              precisar configurar tudo de novo. Alteracoes feitas na
	///              copia (ou no original) depois de copiado nao afetam
	///              um ao outro.
	/// @param {Struct} _circle   Circulo a ser copiado
	/// @param {Struct} _manager  Opcional. Se informado, a copia ja e
	///                           registrada neste manager (assim como
	///                           circle_progress_add faz).
	/// @returns {Struct} circle
	function circle_progress_copy(_circle, _manager = undefined)
	{
		var _copy = {

			active   : _circle.active,
			visible  : _circle.visible,

			value     : _circle.value,
			max_value : _circle.max_value,
			percent   : _circle.percent,

			delay_enable : _circle.delay_enable,
			delay_value  : _circle.delay_value,
			delay_speed  : _circle.delay_speed,

			alpha    : _circle.alpha,
			rotation : _circle.rotation,
			scale    : _circle.scale,
			radius   : _circle.radius,

			start_angle : _circle.start_angle,
			clockwise   : _circle.clockwise,

			style     : _circle.style,
			thickness : _circle.thickness,
			sections  : _circle.sections,

			offset_x : _circle.offset_x,
			offset_y : _circle.offset_y,

			color_front      : _circle.color_front,
			color_delay      : _circle.color_delay,
			color_background : _circle.color_background,

			background_visible : _circle.background_visible,
			background_alpha   : _circle.background_alpha,

			sprite_front      : _circle.sprite_front,
			sprite_delay      : _circle.sprite_delay,
			sprite_background : _circle.sprite_background,

			sprite_center          : _circle.sprite_center,
			sprite_center_scale    : _circle.sprite_center_scale,
			sprite_center_rotation : _circle.sprite_center_rotation,
			sprite_center_color    : _circle.sprite_center_color,
			sprite_center_alpha    : _circle.sprite_center_alpha,

			center_offset_x : _circle.center_offset_x,
			center_offset_y : _circle.center_offset_y,

			hide_center_when_empty : _circle.hide_center_when_empty

		};

		if (_manager != undefined) array_push(_manager.collection, _copy);

		return _copy;
	}

#endregion

#region UPDATE

	/// @function circle_progress_update(_manager)
	/// @description Atualiza todos os circulos ativos registrados no
	///              manager. Deve ser chamada uma unica vez por Step,
	///              independente de quantos circulos existam.
	/// @param {Struct} _manager
	function circle_progress_update(_manager)
	{
		var _count = array_length(_manager.collection);

		for (var i = 0; i < _count; i++)
		{
			var _circle = _manager.collection[i];

			if (!_circle.active) continue;

			circle_progress_update_circle(_circle);
		}
	}

#endregion

#region DRAW

	/// @function circle_progress_draw(_x, _y, _circle)
	/// @description Desenha um unico circulo de progresso na posicao
	///              informada. Funciona tanto no evento Draw quanto no
	///              Draw GUI, pois utiliza apenas primitives.
	/// @param {Real}   _x       Posicao X do centro do circulo
	/// @param {Real}   _y       Posicao Y do centro do circulo
	/// @param {Struct} _circle  Circulo criado com circle_progress_add()
	function circle_progress_draw(_x, _y, _circle)
	{
		if (!_circle.visible || !_circle.active) return;

		//----------------------------------
		// Seguranca de valores
		//----------------------------------

		var _radius = max(_circle.radius * _circle.scale, 0);

		if (_radius <= 0) return;

		var _sections  = clamp(round(_circle.sections), 3, 360);
		var _thickness = clamp(_circle.thickness, 1, _radius);
		var _safe_max  = max(_circle.max_value, 1);

		var _real_percent  = clamp(_circle.percent, 0, 1);
		var _delay_percent = clamp(_circle.delay_value / _safe_max, 0, 1);

		var _draw_x = _x + _circle.offset_x;
		var _draw_y = _y + _circle.offset_y;

		//----------------------------------
		// Fundo
		//----------------------------------

		if (_circle.background_visible)
		{
			if (_circle.sprite_background != -1 && sprite_exists(_circle.sprite_background))
			{
				draw_sprite_ext(
					_circle.sprite_background,
					0,
					_draw_x,
					_draw_y,
					(_radius * 2) / sprite_get_width(_circle.sprite_background),
					(_radius * 2) / sprite_get_height(_circle.sprite_background),
					_circle.rotation,
					c_white,
					_circle.background_alpha
				);
			}
			else
			{
				// Sem sprite: desenha o fundo solido com color_background,
				// reaproveitando o mesmo helper de arco usado pelas barras
				// (funciona para PIE e RING sem duplicar nenhum codigo de
				// desenho, apenas passando percent = 1).
				circle_progress_draw_piece(
					_draw_x, _draw_y,
					_radius, _thickness,
					1,
					_circle.style,
					_circle.start_angle + _circle.rotation,
					_circle.clockwise,
					_circle.color_background,
					-1,
					_circle.background_alpha,
					_sections
				);
			}
		}

		//----------------------------------
		// Barra atrasada (delay)
		//----------------------------------

		if (_circle.delay_enable)
		{
			circle_progress_draw_piece(
				_draw_x, _draw_y,
				_radius, _thickness,
				_delay_percent,
				_circle.style,
				_circle.start_angle + _circle.rotation,
				_circle.clockwise,
				_circle.color_delay,
				_circle.sprite_delay,
				_circle.alpha,
				_sections
			);
		}

		//----------------------------------
		// Barra principal (frente)
		//----------------------------------

		circle_progress_draw_piece(
			_draw_x, _draw_y,
			_radius, _thickness,
			_real_percent,
			_circle.style,
			_circle.start_angle + _circle.rotation,
			_circle.clockwise,
			_circle.color_front,
			_circle.sprite_front,
			_circle.alpha,
			_sections
		);

		//----------------------------------
		// Icone central
		//----------------------------------

		var _hide_icon = _circle.hide_center_when_empty && (_circle.value <= 0);

		if (!_hide_icon && _circle.sprite_center != -1 && sprite_exists(_circle.sprite_center))
		{
			draw_sprite_ext(
				_circle.sprite_center,
				0,
				_draw_x + _circle.center_offset_x,
				_draw_y + _circle.center_offset_y,
				_circle.sprite_center_scale,
				_circle.sprite_center_scale,
				_circle.sprite_center_rotation,
				_circle.sprite_center_color,
				_circle.sprite_center_alpha
			);
		}
	}

#endregion

#region HELPERS

	// Funcoes de conveniencia para configurar um circulo sem precisar
	// escrever dezenas de parametros ou acessar os campos manualmente.
	// Todas recebem o struct do circulo como primeiro argumento.

	/// @function circle_progress_set_value(_circle, _value)
	/// @description Define o valor atual do circulo (ex: HP atual).
	function circle_progress_set_value(_circle, _value)
	{
		_circle.value = max(_value, 0);
	}

	/// @function circle_progress_set_max(_circle, _max_value)
	/// @description Define o valor maximo do circulo (ex: HP maximo).
	function circle_progress_set_max(_circle, _max_value)
	{
		_circle.max_value = max(_max_value, 1);
	}

	/// @function circle_progress_set_percent(_circle, _percent)
	/// @description Define o progresso diretamente por percentual (0.0 a
	///              1.0), atualizando value e percent de forma coerente
	///              com o max_value atual. Ideal para barras de loading,
	///              timers, animacoes e cooldowns onde e mais facil
	///              pensar em "0% a 100%" do que em valores absolutos.
	/// @param {Real} _percent  0.0 = vazio, 1.0 = cheio
	function circle_progress_set_percent(_circle, _percent)
	{
		_percent = clamp(_percent, 0, 1);

		var _safe_max = max(_circle.max_value, 1);

		_circle.value   = _percent * _safe_max;
		_circle.percent = _percent;
	}

	/// @function circle_progress_set_delay(_circle, _enable, _speed)
	/// @description Ativa/desativa a barra de atraso e define a velocidade.
	function circle_progress_set_delay(_circle, _enable, _speed = _circle.delay_speed)
	{
		_circle.delay_enable = _enable;
		_circle.delay_speed  = max(_speed, 0);
	}

	/// @function circle_progress_set_style(_circle, _style, _thickness)
	/// @description Define o estilo (PIE ou RING) e a espessura do anel.
	function circle_progress_set_style(_circle, _style, _thickness = _circle.thickness)
	{
		_circle.style     = _style;
		_circle.thickness = max(_thickness, 1);
	}

	/// @function circle_progress_set_angle(_circle, _start_angle, _clockwise)
	/// @description Define o angulo inicial e o sentido de preenchimento.
	function circle_progress_set_angle(_circle, _start_angle, _clockwise = _circle.clockwise)
	{
		_circle.start_angle = _start_angle;
		_circle.clockwise   = _clockwise;
	}

	/// @function circle_progress_set_colors(_circle, _front, _delay, _background)
	/// @description Define as cores de frente, atraso e fundo.
	function circle_progress_set_colors(_circle, _front = _circle.color_front, _delay = _circle.color_delay, _background = _circle.color_background)
	{
		_circle.color_front      = _front;
		_circle.color_delay      = _delay;
		_circle.color_background = _background;
	}

	/// @function circle_progress_set_sprites(_circle, _front, _delay, _background)
	/// @description Define os sprites de frente, atraso e fundo (-1 = nenhum).
	function circle_progress_set_sprites(_circle, _front = -1, _delay = -1, _background = -1)
	{
		_circle.sprite_front      = _front;
		_circle.sprite_delay      = _delay;
		_circle.sprite_background = _background;
	}

	/// @function circle_progress_set_background(_circle, _visible, _alpha)
	/// @description Controla a visibilidade e o alpha do fundo, sem
	///              precisar trocar cor ou sprite. Util para esconder o
	///              fundo por completo (ex: desenhar so o progresso ou
	///              so o delay) ou deixa-lo mais transparente que a
	///              barra principal.
	/// @param {Bool} _visible  false = nao desenha nenhum fundo
	/// @param {Real} _alpha    alpha exclusivo do fundo (0~1)
	function circle_progress_set_background(_circle, _visible = _circle.background_visible, _alpha = _circle.background_alpha)
	{
		_circle.background_visible = _visible;
		_circle.background_alpha   = _alpha;
	}

	/// @function circle_progress_set_center_icon(_circle, _sprite, _scale, _rotation, _color, _alpha)
	/// @description Define o icone central desenhado sobre o circulo.
	function circle_progress_set_center_icon(_circle, _sprite = -1, _scale = 1, _rotation = 0, _color = c_white, _alpha = 1)
	{
		_circle.sprite_center          = _sprite;
		_circle.sprite_center_scale    = _scale;
		_circle.sprite_center_rotation = _rotation;
		_circle.sprite_center_color    = _color;
		_circle.sprite_center_alpha    = _alpha;
	}

	/// @function circle_progress_set_center_offset(_circle, _offset_x, _offset_y)
	/// @description Corrige a posicao do icone central quando o centro
	///              visual do sprite nao esta exatamente na origem.
	function circle_progress_set_center_offset(_circle, _offset_x, _offset_y)
	{
		_circle.center_offset_x = _offset_x;
		_circle.center_offset_y = _offset_y;
	}

	/// @function circle_progress_set_hide_center_when_empty(_circle, _hide)
	/// @description Se true, o icone central deixa de ser desenhado
	///              automaticamente quando value <= 0. Muito util para
	///              HP, Mana, Energia, etc.
	function circle_progress_set_hide_center_when_empty(_circle, _hide)
	{
		_circle.hide_center_when_empty = _hide;
	}

	/// @function circle_progress_set_transform(_circle, _radius, _scale, _rotation, _offset_x, _offset_y)
	/// @description Define radius, escala, rotacao e offset do circulo.
	function circle_progress_set_transform(_circle, _radius = _circle.radius, _scale = _circle.scale, _rotation = _circle.rotation, _offset_x = _circle.offset_x, _offset_y = _circle.offset_y)
	{
		_circle.radius   = max(_radius, 1);
		_circle.scale    = max(_scale, 0);
		_circle.rotation = _rotation;
		_circle.offset_x = _offset_x;
		_circle.offset_y = _offset_y;
	}

	/// @function circle_progress_set_active(_circle, _active)
	/// @description Ativa/desativa o circulo (para de ser atualizado quando inativo).
	function circle_progress_set_active(_circle, _active)
	{
		_circle.active = _active;
	}

	/// @function circle_progress_set_visible(_circle, _visible)
	/// @description Mostra/esconde o circulo (continua sendo atualizado).
	function circle_progress_set_visible(_circle, _visible)
	{
		_circle.visible = _visible;
	}

	/// @function circle_progress_reset(_circle)
	/// @description Zera o valor e o delay do circulo instantaneamente.
	function circle_progress_reset(_circle)
	{
		_circle.value       = 0;
		_circle.delay_value = 0;
		_circle.percent     = 0;
	}

	/// @function circle_progress_remove(_manager, _circle)
	/// @description Remove um circulo do manager, parando de atualiza-lo.
	///              O struct do circulo continua valido e pode ainda ser
	///              desenhado manualmente se o usuario guardou a referencia.
	function circle_progress_remove(_manager, _circle)
	{
		var _count = array_length(_manager.collection);

		for (var i = 0; i < _count; i++)
		{
			if (_manager.collection[i] == _circle)
			{
				array_delete(_manager.collection, i, 1);
				return;
			}
		}
	}

#endregion

#region INTERNAL

	// Funcoes internas de uso exclusivo do modulo. Nao devem ser chamadas
	// diretamente fora do modulo, exceto circle_progress_update_circle,
	// que pode ser util caso o usuario queira atualizar um circulo avulso
	// sem usar um manager.

	/// @function circle_progress_update_circle(_circle)
	/// @description Atualiza o percentual e o delay de um unico circulo.
	/// @param {Struct} _circle
	function circle_progress_update_circle(_circle)
	{
		var _safe_max = max(_circle.max_value, 1);

		_circle.percent = clamp(_circle.value / _safe_max, 0, 1);

		//----------------------------------
		// Sem delay: acompanha o valor direto
		//----------------------------------

		if (!_circle.delay_enable)
		{
			_circle.delay_value = _circle.value;
			return;
		}

		//----------------------------------
		// Cura: some instantaneamente
		//----------------------------------

		if (_circle.delay_value < _circle.value)
		{
			_circle.delay_value = _circle.value;
			return;
		}

		//----------------------------------
		// Dano: desce suavemente
		//----------------------------------

		_circle.delay_value = circle_progress_damp(
			_circle.delay_value,
			_circle.value,
			_circle.delay_speed
		);
		
		if (_circle.value <= 0 && _circle.delay_value < 0.05)
		{
		    _circle.delay_value = 0;
		}
	}

	/// @function circle_progress_damp(_value, _target, _smooth)
	/// @description Aproxima um valor do alvo de forma amortecida
	///              (equivalente ao scr_damp do modulo de easing, mas
	///              prefixado para o modulo funcionar sozinho, sem
	///              depender de nenhum outro script existir no projeto).
	/// @param {Real} _value
	/// @param {Real} _target
	/// @param {Real} _smooth  (0~1, quanto maior mais rapido)
	function circle_progress_damp(_value, _target, _smooth)
	{
		_smooth = max(_smooth, 0);

		return lerp(_value, _target, 1 - exp(-_smooth));
	}

	/// @function circle_progress_draw_piece(...)
	/// @description Desenha um "pedaco" de progresso (PIE ou RING), com
	///              ou sem sprite, usando um unico draw_primitive.
	///              Nao cria arrays nem structs temporarios: seguro para
	///              ser chamado todo frame sem custo extra de memoria.
	/// @param {Real}   _x
	/// @param {Real}   _y
	/// @param {Real}   _outer_radius
	/// @param {Real}   _thickness
	/// @param {Real}   _percent       (0~1)
	/// @param {Real}   _style         CIRCLE_PROGRESS_STYLE.PIE ou .RING
	/// @param {Real}   _start_angle
	/// @param {Bool}   _clockwise
	/// @param {Color}  _color
	/// @param {Sprite} _sprite        -1 para desenhar apenas com cor
	/// @param {Real}   _alpha
	/// @param {Real}   _sections
	function circle_progress_draw_piece(
		_x, _y,
		_outer_radius, _thickness,
		_percent,
		_style,
		_start_angle,
		_clockwise,
		_color,
		_sprite,
		_alpha,
		_sections
	)
	{
		if (_percent <= 0)      return;
		if (_outer_radius <= 0) return;

		//----------------------------------
		// Configuracao do arco
		//----------------------------------

		var _direction = _clockwise ? 1 : -1;
		var _step  = (360 / _sections) * _direction;
		var _count = max(1, floor(_percent * _sections));

		var _inner_radius = (_style == CIRCLE_PROGRESS_STYLE.RING)
			? clamp(_outer_radius - _thickness, 0, _outer_radius)
			: 0;

		var _use_sprite = (_sprite != -1) && sprite_exists(_sprite);
		var _texture    = _use_sprite ? sprite_get_texture(_sprite, 0) : -1;
		var _is_ring    = (_style == CIRCLE_PROGRESS_STYLE.RING);

		//----------------------------------
		// Inicio do primitive
		//----------------------------------

		if (_use_sprite)
		{
			draw_primitive_begin_texture(_is_ring ? pr_trianglestrip : pr_trianglefan, _texture);
		}
		else
		{
			draw_set_color(_color);
			draw_primitive_begin(_is_ring ? pr_trianglestrip : pr_trianglefan);
		}

		draw_set_alpha(_alpha);

		//----------------------------------
		// PIE: leque a partir do centro
		//----------------------------------

		if (!_is_ring)
		{
			if (_use_sprite)
			{
				draw_vertex_texture_color(_x, _y, .5, .5, _color, _alpha);
			}
			else
			{
				draw_vertex(_x, _y);
			}

			for (var i = 0; i <= _count; i++)
			{
				var _ang = _start_angle + (_step * i);

				var _vx = _x + lengthdir_x(_outer_radius, _ang);
				var _vy = _y + lengthdir_y(_outer_radius, _ang);

				if (_use_sprite)
				{
					var _u = .5 + lengthdir_x(.5, _ang);
					var _v = .5 - lengthdir_y(.5, _ang);

					draw_vertex_texture_color(_vx, _vy, _u, _v, _color, _alpha);
				}
				else
				{
					draw_vertex(_vx, _vy);
				}
			}
		}

		//----------------------------------
		// RING: tira de triangulos (fora + dentro)
		//----------------------------------

		else
		{
			var _uv_scale = (_outer_radius > 0) ? (_inner_radius / _outer_radius) : 0;

			for (var i = 0; i <= _count; i++)
			{
				var _ang = _start_angle + (_step * i);

				var _ox = _x + lengthdir_x(_outer_radius, _ang);
				var _oy = _y + lengthdir_y(_outer_radius, _ang);

				var _ix = _x + lengthdir_x(_inner_radius, _ang);
				var _iy = _y + lengthdir_y(_inner_radius, _ang);

				if (_use_sprite)
				{
					var _ou = .5 + lengthdir_x(.5, _ang);
					var _ov = .5 - lengthdir_y(.5, _ang);

					var _iu = .5 + lengthdir_x(.5 * _uv_scale, _ang);
					var _iv = .5 - lengthdir_y(.5 * _uv_scale, _ang);

					draw_vertex_texture_color(_ox, _oy, _ou, _ov, _color, _alpha);
					draw_vertex_texture_color(_ix, _iy, _iu, _iv, _color, _alpha);
				}
				else
				{
					draw_vertex(_ox, _oy);
					draw_vertex(_ix, _iy);
				}
			}
		}

		draw_primitive_end();

		//----------------------------------
		// Limpeza de estado
		//----------------------------------

		if (!_use_sprite) draw_set_color(c_white);

		draw_set_alpha(1);
	}

#endregion