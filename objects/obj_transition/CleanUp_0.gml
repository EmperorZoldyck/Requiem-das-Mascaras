/// @description Libera qualquer recurso alocado dinamicamente por
/// esta instância antes dela ser destruída.

scr_transition_free_grid_resources(self);

// Arrays não precisam ser destruídos.
// O Garbage Collector do GameMaker libera
// automaticamente quando a instância morre.