function scr_game_db_init(){
	/// @description Inicializa o GameDB.
	///
	/// Deve ser chamado apenas uma vez, no início do jogo.

	global.game_db = {
		
		// Seção tutorial
		tutorial : {
			primeiro_inimigo : false,
			mask_ira : false,
			mask_misericordia : false,
			mask_obsessao : false,
			mask_vinganca : false
		},
		
		// Seção room atual
		room_atual : {
			qtd_inimigos : 0,
			comecou : false,
			terminou: false,
			
			add_inimigos : function(){
				qtd_inimigos++;	
			},
			
			atualizar : function(){
				if(qtd_inimigos <= 0){
					terminou = true;
				}else{
					terminou = false;	
				}
			},
			
			remover_inimigos : function(){
				qtd_inimigos --;	
			},
			
			resetar_inimigos : function(){
				qtd_inimigos = 0;
			}
			
		},
		
		// Seção estatísticas
		estatisticas : {
			
			qtd_ira : 0,
			qtd_misericordia : 0,
			qtd_obsessao : 0,
			qtd_vinganca : 0,
			qtd_mortes_player : 0,
			qtd_mortes_inimigos : 0,
			
			add_ira : function(){
				qtd_ira++;	
			},
			
			add_misericordia : function(){
				qtd_misericordia++;
			},
			
			add_obsessao : function(){
				qtd_obsessao++;	
			},
			
			add_vinganca : function(){
				qtd_vinganca++;	
			},
			
			add_morte_player : function(){
				qtd_mortes_player++;
			},
			
			add_morte_inimigo : function(){
				qtd_mortes_inimigos++;	
			},
			
			resetar_estatisticas : function(){
				qtd_ira = 0;
				qtd_misericordia = 0;
				qtd_obsessao = 0;
				qtd_vinganca = 0;
				qtd_mortes_player = 0;
				qtd_mortes_inimigos = 0;
			}
			
			
		}
		
	}
	
}
/*
	global.game_db =
	{
	    //------------------------------------------------
	    // PLAYER
	    //------------------------------------------------

	    player_db :
	    {
			//----------------------------------------
		    // Dados
		    //----------------------------------------
			
			// Referência corrigida para bater com o método register
			instance_p: noone,
			
			hp_max: 100,
			hp: 100, // CORREÇÃO: Defina o valor direto aqui em vez de puxar de hp_max
			
			//----------------------------------------
		    // Métodos
		    //----------------------------------------
			
			register : function(inst){
		        self.instance_p = inst;
		    },

		    update : function(){
		        if(instance_exists(self.instance_p))
		        {
		            self.hp = self.instance_p.hp;
		            self.hp_max = self.instance_p.hp_max;
		        }
		    },
			
			//----------------------------------------
		    // Comandos (modificam o estado)
		    //----------------------------------------

			damage: function(_amount){
				self.hp = max(0, self.hp - _amount);
			},
			
			heal: function(_amount){
				self.hp = min(self.hp_max, self.hp + _amount);
			},
			
			set_hp: function(_value){
				self.hp = clamp(_value, 0, self.hp_max);
			},

			//----------------------------------------
		    // Consultas (não modificam o estado)
		    //----------------------------------------
			
			get_hp: function(){
				return self.hp;	
			},
			
			get_hp_max: function(){
				return self.hp_max;	
			},
			
			get_hp_percent : function(){
		        return self.hp / self.hp_max;
		    },

			is_dead : function(){
		        return self.hp <= 0;
		    },
			
			is_low_hp : function(){
		        return self.get_hp_percent() <= 0.30;
		    }
	    },

	    //------------------------------------------------
	    // SCORE
	    //------------------------------------------------
	    score_db : {
			update : function(){
			
			}
		},

	    //------------------------------------------------
	    // WORLD
	    //------------------------------------------------
	    world_db : {
			update : function(){
				
			}
		},
		
		//------------------------------------------------
	    // SESSION
	    //------------------------------------------------
	    session_db :
	    {
	        game_over : false,
	        victory : false,
			update : function(){
			
			}
	    },

	    //------------------------------------------------
	    // CONFIG
	    //------------------------------------------------
	    config_db : {
			update : function(){
		
			}
		},
		
		//------------------------------------------------
	    // UPDATE GERAL
	    //------------------------------------------------
		update: function(){
			self.player_db.update();
			self.score_db.update();
			self.world_db.update();
			self.session_db.update();
			self.config_db.update(); 
		}
	};	
}


/*
function scr_game_db_init(){
	/// @description Inicializa o GameDB.
	///
	/// Deve ser chamado apenas uma vez, no início do jogo.

	global.game_db =
	{
	    //------------------------------------------------
	    // PLAYER
	    //------------------------------------------------

	    player_db :
	    {
			
			//----------------------------------------
		    // Dados
		    //----------------------------------------
			
			//ReferÊncia
			instance_p: noone,
			
			hp_max: 100,
			hp: hp_max,
			
			//----------------------------------------
		    // Métodos
		    //----------------------------------------
			
			//Registrando a instância
			register : function(inst){
		        instance = inst;
		    },

			//Atualizando os dados dessa instância
		    update : function(){
		        if(instance_exists(instance))
		        {
		            hp = instance.hp;
		            hp_max = instance.hp_max;
		        }
		    },
			
			
			//----------------------------------------
		    // Comandos (modificam o estado)
		    //----------------------------------------

			damage: function(_amount){
				hp = max(0, hp - _amount);
			},
			
			heal: function(_amount){
				hp = min(hp_max, hp + _amount);
			},
			
			set_hp: function(_value){
				hp = clamp(_value, 0, hp_max);
			},

			//----------------------------------------
		    // Consultas (não modificam o estado)
		    //----------------------------------------
			
			get_hp: function(){
				return hp;	
			},
			
			get_hp_max: function(){
				return hp_max	
			},
			
			get_hp_percent : function(){
		        return hp / hp_max;
		    },

			is_dead : function(){
		        return hp <= 0;
		    },
			
			is_low_hp : function(){
		        return get_hp_percent() <= 0.30;
		    }
			
	    },

	    //------------------------------------------------
	    // SCORE
	    //------------------------------------------------

	    score_db :
	    {
			update : function(){
				
			}
	    },

	    //------------------------------------------------
	    // WORLD
	    //------------------------------------------------

	    world_db :
	    {
			update : function(){
				
			}
	    },
		
		//------------------------------------------------
	    // SESSION
	    //------------------------------------------------

	    session_db :
	    {
	        game_over : false,

	        victory : false,
			
			update : function(){
				
			}
			
	    },



	    //------------------------------------------------
	    // CONFIG
	    //------------------------------------------------

	    config_db :
	    {

			update : function(){
				
			}

	    },
		
		//------------------------------------------------
	    // UPDATE GERAL
	    //------------------------------------------------
		update: function(){
			player_db.update();
			
			score_db.update();
			
			world_db.update();
			
			session_db.update();
			
			config_db.update();
			
			config_db.update();
		}
		
	};	
}
