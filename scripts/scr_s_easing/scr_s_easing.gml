#region Easing

/// @function scr_ease(_value, _target, _amount)
/// @description Aproxima um valor do alvo utilizando interpolação linear. Praticamente um lerp, mas protegido
///
/// @param _value
/// @param _target
/// @param _amount (0~1)
function scr_ease(_value, _target, _amount){

	_amount = clamp(_amount, 0, 1);

	return lerp(_value, _target, _amount);

}

/// @function scr_ease_in(_value, _target, _amount)
/// @description Ease In. Começa lento e depois acelera
///
/// @param _value
/// @param _target
/// @param _amount (0~1)
function scr_ease_in(_value,_target,_amount){

	_amount = clamp(_amount,0,1);

	_amount *= _amount;

	return lerp(_value,_target,_amount);

}

/// @function scr_ease_out(_value, _target, _amount)
/// @description Ease Out. Começa rápido e termina suave
///
/// @param _value
/// @param _target
/// @param _amount (0~1)
function scr_ease_out(_value,_target,_amount){

	_amount = clamp(_amount,0,1);

	_amount = 1 - sqr(1 - _amount);

	return lerp(_value,_target,_amount);

}

/// @function scr_ease_in_out(_value, _target, _amount)
/// @description Ease In Out. Começa suave, acelera e depois desacelera
///
/// @param _value
/// @param _target
/// @param _amount (0~1)
function scr_ease_in_out(_value,_target,_amount){

	_amount = clamp(_amount,0,1);

	if(_amount < .5){
		_amount = 2 * _amount * _amount;
	}else{
		_amount = 1 - power(-2 * _amount + 2,2) / 2;
	}

	return lerp(_value,_target,_amount);

}

/// @function scr_smoothstep(_value, _target, _amount)
/// @description Aproxima um valor utilizando Smoothstep.
///
/// @param _value
/// @param _target
/// @param _amount (0~1)
function scr_smoothstep(_value, _target, _amount){

	_amount = clamp(_amount,0,1);

	_amount = _amount * _amount * (3 - 2 * _amount);

	return lerp(_value,_target,_amount);

}

/// @function scr_damp(_value, _target, _smooth)
/// @description Aproxima um valor de forma amortecida.
///
/// @param _value
/// @param _target
/// @param _smooth
function scr_damp(_value,_target,_smooth){

	_smooth = max(_smooth,0);

	return lerp(_value,_target,1-exp(-_smooth));

}


#endregion