/obj/item/equip/weapon


	dagger //Может использоваться под водой
		name = "Кинжал"
		weight = 20
		cost = 3
		damage_SM = "1d4"
		damage_L = "1d3"

		class_prof = list("Воин", "Паладин", "Маг", "Друид", "Монах", "Плут", "Ассасин")
		hitMods = list(-3, -3, -1, -1, 0, 0, 1, 2)
		is_penetrate = 1
		is_underwater = 1

		sickle
			name = "Серп"


	hand_axe
		name = "Топорик"
		weight = 50
		cost = 3
		damage_SM = "1d6"
		damage_L = "1d4"

		range = list(10, 20, 30)
		hitMods 		= list(-3, -2, -1, -1,  0,  0,  1,  1)
		hitModsMedium 	= list(-4, -3, -2, -2, -1, -1,  0,  0)
		hitModsLong 	= list(-5, -4, -3, -3, -2, -2, -1, -1)


	mace//Деревяная дубина и посох могут использоваться под водой
		name = "Булава"
		weight = 50
		cost = 5
		damage_SM = "1d6"
		damage_L = "1d4"

		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Ассасин")
		hitMods = list(0, 1, 0, 0, 0, 0, 0, 0)


		club
			name = "Деревянная дубина"
			is_underwater = 1

		quarter_staff
			name = "Боевой посох"
			is_underwater = 1


	hammer
		name = "Молот"
		weight = 50
		cost = 5
		damage_SM = "1d6"
		damage_L = "1d4"

		hitMods = list(0, 1, 0, 1, 0, 0, 0, 0)
		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Ассасин")


	sword
		name = "Длинный меч"
		weight = 50
		cost = 10
		damage_SM = "1d8"
		damage_L = "1d12"

		class_prof = list("Воин", "Паладин", "Монах", "Плут", "Ассасин")
		hitMods = list(-2, -1, 0, 0, 0, 0, 0, 1)
		is_penetrate = 1

		katana
			name = "Катана"

		scimitar
			name = "Скимитар"
			class_prof = list("Воин", "Паладин", "Друид", "Монах", "Ассасин")

		magic
			var/magic_mod = 1
			var/iscursed = 0
			var/alignment = "N"
			var/speach = NOTHING
			var/list/primaryPowers = list()
			var/list/extraPowers



			proc/AddPrimaryPower()
				return 0
			proc/AddLanguage()
				return 0

			//sword
			//	name = "Длинный меч +1"

			//lycan_sword
			//	name = "Гроза оборотней, +1" //+2 против ликантропов




	military_pick
		name = "Клевец"
		weight = 50
		cost = 5
		damage_SM = "1d6"
		damage_L = "1d4"

		hitMods = list(2, 3, 2, 3, 0, 0, 0, 0)
		length_class = 1


	battle_axe
		name = "Секира"
		weight = 100
		cost = 7
		damage_SM = "1d8"
		damage_L = "1d8"

		hitMods = list(-1, 0, 1, 1, 0, 0, 0, 0)
		length_class = 1

	morningstar
		name = "Моргенштерн"
		weight = 100
		cost = 6
		damage_SM = "1d8"
		damage_L = "1d6"

		hitMods = list(0, 0, 1, 2, 1, 1, 2, 2)
		length_class = 2
		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Ассасин")


	flail
		name = "Цеп"
		weight = 100
		cost = 8
		damage_SM = "1d8"
		damage_L = "1d8"

		hitMods = list(2, 2, 1, 2, 1, 1, 1, 1)
		length_class = 3
		class_prof = list("Воин", "Паладин", "Жрец", "Монах", "Ассасин")


	spear//Может использоваться под водой
		name = "Копьё"
		weight = 100
		cost = 1
		damage_SM = "1d6"
		damage_L = "1d8"
		//Против врагов на штурме наносит урон 1d8 / 2d6
		//Против врагов на штурме, если копье было заранее установлено, наносит урон 1d10 / 2d8

		class_prof = list("Воин", "Паладин", "Друид", "Монах", "Ассасин")
		hitMods = list(-2, -1, -1, -1, 0, 0, 0, 0)
		is_penetrate = 1
		var/set_ground = 0//Копье установлено в землю

		proc/SetGround()
			set_ground = !set_ground

		Damage(var/enemy_size, var/enemy_charge = 0)
			if(enemy_charge && set_ground)
				switch(enemy_size)
					if("Малый","Средний")		return roll("1d10")
					if("Большой")				return roll("2d8")
			else if(enemy_charge)
				switch(enemy_size)
					if("Малый","Средний")		return roll("1d8")
					if("Большой")				return roll("2d6")
			else
				switch(enemy_size)
					if("Малый","Средний")		return roll(damage_SM)
					if("Большой")				return roll(damage_L)


	polearms
		name = "Рогатина"
		weight = 150
		cost = 7
		damage_SM = "1d8"
		damage_L = "1d12"

		hitMods = list(-1, 0, 0, 1, 1, 2, 2, 2)
		is_penetrate = 1
		length_class = 4
		slot = "2 Руки"


	halberd
		name = "Алебарда"
		weight = 150
		cost = 7
		damage_SM = "1d10"
		damage_L = "2d6"

		hitMods = list(0, 1, 1, 2, 1, 0, 0, 0)
		is_penetrate = 1
		length_class = 3
		slot = "2 Руки"


	twohanded_sword
		name = "Алебарда"
		weight = 150
		cost = 15
		damage_SM = "1d10"
		damage_L = "3d6"

		hitMods = list(1, 2, 3, 3, 2, 2, 2, 2)
		length_class = 3
		slot = "2 Руки"


	lance
		name = "Кавалерийское копьё"
		weight = 150
		cost = 4
		damage_SM = "1d8"
		damage_L = "2d12"

		hitMods = list(0, 0, 1, 2, 3, 3, 3, 3)


		Damage(var/enemy_size, var/fighter_is_mounted = 0)//Работает только при атаке из седла
			if(fighter_is_mounted)
				switch(enemy_size)
					if("Малый","Средний")		return roll(damage_SM)
					if("Большой")				return roll(damage_L)

			return 0

	pike
		name = "Пика"
		weight = 150
		cost = 5
		damage_SM = "1d8"
		damage_L = "1d12"

		hitMods = list(-1, 0, 0, 0, 0, 0, 0, 0)
		slot = "2 Руки"
		length_class = 4


