function scr_approach(_value, _target, _amount)
{
    _amount = abs(_amount);

    if(_value < _target)
    {
        return min(_value + _amount, _target);
    }

    if(_value > _target)
    {
        return max(_value - _amount, _target);
    }

    return _target;
}

function scr_clamp01(_value)
{
    return clamp(_value, 0, 1);
}