/*
	These are simple defaults for your project.
 */
#define FALSE 	0
#define NOTHING	0
#define FAIL	0
#define TRUE	1
#define EXIST	1
#define SUCCESS	1


//Правила написания кода:
//Все функции пишутся слитно и с большой буквы
//Все листы пишутся слитно, но первая буква строчная
//Все переменные пишутся слитно через "_"




world
	fps = 25		// 25 frames per second
	icon_size = 32	// 32x32 icon size by default

	view = 6		// show up to 6 tiles outward from center (13x13 view)


var/party_medium_level = 2

proc/Floor(var/number)
	return round(number)

proc/Ceil(var/number)
	if(number-Floor(number)==0)
		return number
	else return Floor(number+1)


proc/Parity(var/number)
	if( (number/2) - Floor(number/2) == 0)
		return 1
	return 0


// Make objects move 8 pixels per tick when walking

mob
	step_size = 8

obj
	step_size = 8

