/obj/item/ammo
	var/slot
	var/damage_SM
	var/damage_L

	arrow//Скорей всего, стрелы придется продавать по принципу "1/5/10/FULL"
		name = "Стрелы"
		damage_SM = "1d6"
		damage_L = "1d6"

		slot = "Колчан"
		cost = 0.25//2 серебряных и 3 медяка

	silver_arrow//Скорей всего, стрелы придется продавать по принципу "1/5/10/FULL"
		name = "Серебряные стрелы"
		damage_SM = "1d6"
		damage_L = "1d6"

		slot = "Колчан"
		cost = 5//Наносит полный урон существам с магической защитой

	quarrel
		name = "Болты"
		damage_SM = "1d6"
		damage_L = "1d6"

		slot = "Футляр для болтов"
		cost = 0.166667//1 серебряный и 4 медяка

	stone
		name = "Камни"
		damage_SM = "1d4"
		damage_L = "1d6"

		slot = "Мешочек"

	bullet
		name = "Пули"
		damage_SM = "666d1"
		damage_L = "666d1"

		slot = "Мешочек"



/obj/item/equip/weapon/range
	short_bow
		name = "Короткий лук"
		cost = 25
		ammo_type = list(/obj/item/ammo/arrow, /obj/item/ammo/silver_arrow)

		hitMods 		= list(-3, -2,  0,  0, 1, 2, 2, 2)
		hitModsMedium 	= list(-5, -3, -1,  0, 0, 1, 1, 1)
		hitModsLong 	= list(-7, -5, -2, -1, 0, 0, 0, 0)
		range = list(50, 100, 150)


	horse_bow
		name = "Конный лук"
		ammo_type = list(/obj/item/ammo/arrow, /obj/item/ammo/silver_arrow)

		hitMods 		= list(-3, -2,  0,  0, 1, 2, 2, 3)
		hitModsMedium 	= list(-4, -3, -1,  0, 0, 1, 1, 2)
		hitModsLong 	= list(-7, -5, -2, -1, 0, 0, 0, 1)
		range = list(60, 120, 180)


	longbow
		name = "Длинный лук"
		cost = 40
		ammo_type = list(/obj/item/ammo/arrow, /obj/item/ammo/silver_arrow)

		hitMods 		= list(-2,  0,  0, 2, 3, 3, 3, 3)
		hitModsMedium 	= list(-3, -2,  0, 1, 2, 2, 2, 2)
		hitModsLong 	= list(-5, -4, -1, 0, 1, 1, 1, 1)
		range = list(70, 140, 210)


	composite_bow
		name = "Композитный лук"
		cost = 50
		ammo_type = list(/obj/item/ammo/arrow, /obj/item/ammo/silver_arrow)

		hitMods 		= list(-3,  0,  0,  2, 3, 3, 3, 3)
		hitModsMedium 	= list(-4, -3, -1,  0, 1, 2, 2, 2)
		hitModsLong 	= list(-5, -4, -2, -1, 0, 1, 1, 1)
		range = list(80, 160, 240)


	light_crossbow
		name = "Легкий арбалет"
		cost = 15
		ammo_type = list(/obj/item/ammo/quarrel)

		hitMods 		= list(-3, -2,  0,  0, 2, 3, 3, 3)
		hitModsMedium 	= list(-5, -3, -1,  0, 1, 1, 1, 2)
		hitModsLong 	= list(-7, -5, -4, -1, 0, 0, 0, 1)
		range = list(60, 120, 180)


	heavy_crossbow
		name = "Тяжёлый арбалет"
		cost = 25
		ammo_type = list(/obj/item/ammo/quarrel)

		hitMods 		= list(-1,  0,  1, 2, 3, 4, 4, 4)
		hitModsMedium 	= list(-2, -1,  0, 0, 1, 2, 2, 3)
		hitModsLong 	= list(-3, -3, -1, 0, 0, 1, 1, 2)
		range = list(80, 160, 240)


	arquebus
		name = "Аркебуза"
		ammo_type = list(/obj/item/ammo/bullet)

		hitMods 		= list( 0,  1, 2, 2, 3, 3, 3, 3)
		hitModsMedium 	= list(-1,  0, 0, 1, 2, 2, 2, 2)
		hitModsLong 	= list(-3, -1, 0, 0, 0, 0, 0, 0)
		range = list(60, 120, 180)

	sling
		name = "Праща"
		ammo_type = list(/obj/item/ammo/stone)
		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Друид", "Ассасин")
		range = list(40, 80, 120)

	vial_throw
		name = "Бросок зелья"
		ammo_type = (/obj/item/liquid_container/vial)
		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Друид", "Ассасин")