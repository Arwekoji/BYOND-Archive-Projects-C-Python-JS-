mob
	var/number = 1//Количество для отображения
	var/list/land_army = list(30, 10) //30d10
	var/nestspawn = 0

	//Данные для генерации каждого
	var/list/HD = list(1, 8, 0) //1d8+0

	var/AC = 9
	var/speed = 120
	var/list/attack_slot = list()



	//var/list/tags = list()
	var/datum/atributes/atributes
	var/datum/class/class






	New()
		..()
		atributes = new/datum/atributes
		class = new/datum/class

	proc/Treasure()

	proc/IsPlayer()
		return istype(src, /mob/humanoid/human/player)

	proc/IsHumanoid()
		return istype(src, /mob/humanoid)