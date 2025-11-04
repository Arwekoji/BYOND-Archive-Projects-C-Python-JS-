/mob/unit
	name = "Космический корабль"

	//Параметры от корпуса
	var/maxSHP
	var/SHP		//Structure HP
	var/speed
	var/detection
	var/armor
	var/hull_space
	var/maneuverability
	var/turret_class
	var/start_cost
	var/list/weaponSlots = list()

	var/obj/hull/Hull



client
	var/mob/unit/current_ship

	New()
		..()
		current_ship = new/mob/unit

	proc/