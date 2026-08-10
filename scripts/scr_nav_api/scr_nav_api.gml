
function scr_nav_build_facade(_owner)
{
	scr_navigator_require();
	
    var _facade = {
        __nav_owner : _owner,

        // ----- Movimento -----
        goto : function(_x, _y, _loop_mode = NAV_LOOP_MODE.NAV_LOOP_NONE)
        {
            scr_nav_goto(self.__nav_owner, _x, _y, _loop_mode);
        },

        stop : function()
        {
            scr_nav_stop(self.__nav_owner);
        },

        pause : function()
        {
            scr_nav_pause(self.__nav_owner);
        },

        resume : function()
        {
            scr_nav_resume(self.__nav_owner);
        },

        recalculate : function()
        {
            scr_nav_recalculate(self.__nav_owner);
        },

        restart : function()
        {
            scr_nav_path_restart(self.__nav_owner);
        },

        // ----- Consultas -----
        has_path : function()
        {
            return scr_nav_has_path(self.__nav_owner);
        },

        has_destination : function()
        {
            return scr_nav_has_destination(self.__nav_owner);
        },

        is_arrived : function()
        {
            return scr_nav_is_arrived(self.__nav_owner);
        },

        is_following : function()
        {
            return scr_nav_is_following(self.__nav_owner);
        },

        remaining_distance : function()
        {
            return scr_nav_remaining_distance(self.__nav_owner);
        },

        remaining_nodes : function()
        {
            return scr_nav_remaining_nodes(self.__nav_owner);
        },

        state : function()
        {
            return scr_nav_state(self.__nav_owner);
        },

        state_name : function()
        {
            return scr_nav_state_name(scr_nav_state(self.__nav_owner));
        },

        // ----- Configuração -----
        set_speed : function(_speed)
        {
            scr_nav_agent_set_speed(self.__nav_owner, _speed);
        },

        set_arrival_distance : function(_distance)
        {
            scr_nav_agent_set_arrival_distance(self.__nav_owner, _distance);
        },

        set_update_policy : function(_policy, _interval = 1)
        {
            scr_nav_agent_set_update_policy(self.__nav_owner, _policy, _interval);
        },

        update_manual : function()
        {
            scr_nav_agent_update_manual(self.__nav_owner);
        },

        // ----- Callbacks -----
        on : function(_event_name, _method)
        {
            scr_nav_callback_set(self.__nav_owner, _event_name, _method);
        },

        // ----- Ciclo de vida -----
        destroy : function()
        {
            scr_nav_agent_destroy(self.__nav_owner);
        }
    };

    return _facade;
}
