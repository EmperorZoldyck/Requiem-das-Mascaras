/// @description Insert description here
// You can write your code in this editor

//Deixando a tela escura SE ainda não troquei de room
if(alpha > 0){
	alpha -= 0.1
}else if(alpha <= 0){
	instance_destroy()
}