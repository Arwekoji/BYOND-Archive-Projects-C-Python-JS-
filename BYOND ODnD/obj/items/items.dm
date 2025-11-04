obj/item
	var/weight = -1 //Если -1, значит будет в 80 единицах "прочего". Всего можно до -80
	var/cost = 0   //Цена неизвестна, а потому вряд ли появится по рандому в игре

	proc/SetDesc(new_desc as text)
		desc = new_desc



	New(var/c)
		..()
		cost = c


	coins
		var/platina = 0
		var/gold = 0
		var/electrum = 0
		var/silver = 0
		var/copper = 0

		proc/Weight()
			return platina+gold+electrum+silver+copper

		proc/GoldEquivalent()
			return round(platina*5 + gold + electrum/2 + silver/10 + copper/50)


	gem
		weight = 1
		cost = 10




	jewel
		weight = 20
		cost = 300
		var/status = "OK"

		New(var/c)
			..()
			cost = c

		proc/Melt()
			switch(rand(1,100))
				if(1 to 10)
					cost = 0
					weight = 0
					status = "уничтожено"

				if(11 to 35)
					if(status == "OK")
						cost = round(cost*0.75)
						status = "расплавлено"


	equip
		var/slot
		var/list/class_prof = list("Воин", "Паладин", "Маг", "Жрец", "Монах", "Друид", "Плут", "Ассасин")

		armor
			var/AC = 0 //Базовый АС, на основе которого рассматривается эффект оружия
			var/extra_AC = 0 //Модификатор для магической брони и шлемов, который не влияет на попадание от оружия
			slot = "Торс"

		weapon
			var/damage_SM
			var/damage_L
			var/list/hitMods = list(0, 0, 0, 0, 0, 0, 0, 0) //AC2... AC9
			class_prof = list("Воин", "Паладин", "Монах", "Ассасин")
			//Расчет идет для базового АС. Для монстров считается также, а для превышающих расчет идет как для АС2

			slot = "1 Рука"			//Если вдруг будет заклинание увеличения, просто можно будет держать двуручное оружие одной рукой без лишних расчетов

			var/is_penetrate = 0	//Для спешенных и лежащих врагов
			var/is_underwater = 0	//На случай сражения под водой
			var/length_class = 0

			var/list/hitModsMedium = list(0, 0, 0, 0, 0, 0, 0, 0)
			var/list/hitModsLong = list(0, 0, 0, 0, 0, 0, 0, 0)
			var/list/range = list(10, 20, 30)
			//1 - Оружие не может использоваться, если в той же клетке есть другие герои,
			//2 - Оружие не может использоваться, если в двух смежных сторонах нет свободных клеток
			//3 - Оружие не может использоваться, если нет трёх свободных сторон, либо только двух смежных, но S атакующих не больше 4, M не больше двух
			//4 - Оружие не может использоваться в подземелье

			//При желании можно подстраивать имена под расу-класс


			proc/Damage(var/enemy_size)
				switch(enemy_size)
					if("Малый","Средний")		return roll(damage_SM)
					if("Большой")				return roll(damage_L)

			range
				weight = 50
				var/list/ammo_type// = /obj/item/ammo/arrow
				slot = "Дальнее оружие"

		container
			var/max_treasure_volume = 300//Монеты, ювелирные украшения и драгоценные камни
			var/max_per_character = 1//без учета тех, что лежат в запасе или в руках
			var/list/

			slot = "Контейнер"//Игроки сами вправе могут определить где лежат их мешочки. Экстрамешочки всегда можно взять в руки в количестве двух штук
			//Сделать альтернативный слот для боеприпасов, куда, если положить мешочек, можно будет складывать только боеприпасы одного типа

			backpack
				name = "Кожаный рюкзак"
				cost = 5
				//Его статы указаны выше

			sack
				name = "Мешок"
				cost = 3
				max_per_character = 6

			little_sack
				name = "Мешочек"
				cost = 1
				max_treasure_volume = 50
				max_per_character = 20


			quarrel_case
				name = "Футляр для болтов"
				cost = 5
				max_treasure_volume = 30//Альтернатива мешочкам при отсутствии боеприпасов

			quiver
				name = "Колчан"
				cost = 5
				max_treasure_volume = 20


			//Телега или фургон вмещает любое количество вещей

		light_source
			weight = -1
			var/light_range
			var/lifetime
			var/max_lifetime
			var/empty_name


			torch//Можно использовать как оружие для отпугивания диких зверей
				name = "Факел"
				cost = 0.166667//1 серебряный и 4 медяка
				light_range	= 4
				lifetime = 60
				max_lifetime = 60
				empty_name = "Огарок факела"


			lamp
				name = "Фонарь"
				cost = 10
				light_range	= 8//6 В режиме "вокруг"
				lifetime = 0
				max_lifetime = 360
				empty_name = "Пустой фонарь"


	liquid_container
		weight = -1//Если есть содержимое, то равно ему по весу
		var/content = null

		wineskin
			name = "Бурдюк"
			cost = 1

		vial//После использования исчезает
			name = "Бутыль"



	chalice
		name = "Кубок"
		weight = 50

	flagon
		name = "Графин"
		weight = 50

	potion
		name = "Зелье"
		weight = 30

	scroll
		name = "Свиток"
		weight = 20
		var/spell_level = 1
		var/cursed = 0

	rope
		name = "Верёвка, 50 футов"
		cost = 1

	spikes
		name = "Мешочек с 12 калтропами"// (Чеснок)
		cost = 1

	pole
		name = "Шест, 10 футов"
		cost = 1


	iron_stick
		name = "Железный кол"
		cost = 1

	aspen_stake
		name = "Осиновый кол"
		cost = 1

	mirror
		name = "Стальное зеркало"
		cost = 5

		silver
			name = "Серебряное зеркало"
			cost = 15

	holy_symbol
		name = "Деревянный крест"
		cost = 2

		silver
			name = "Серебрянный крест"
			cost = 25

	plant
		var/unit_name = "связка"
		garlic
			name = "Чеснок"
			unit_name = "головка"
			cost = 5

		wolfbane
			name = "Волчья трава"
			cost = 10

		belladonna
			name = "Беладонна"
			cost = 10


	food
		land
			name = "Рацион"
			cost = 0.7142857//1 электрумовая, 1 серебрянная и 1 медная

		dungeon
			name = "Железный рацион"
			cost = 2.1428571//2 зм, 8 мм

	liquid
		weight = 30

		water
			name = "Вода"

		holy_water
			name = "Святая вода"
			cost = 25

		wine
			name = "Вино"
			cost = 1

		oil
			name = "Масло"
			cost = 2

		poison
			name = "Яд"

			death
				name = "Яд ассасинов"


