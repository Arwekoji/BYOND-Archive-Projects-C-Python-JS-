//datum/landlord
//	fighter
//	paladin
//	cleric


/datum/class
	var/name = "NPC"
	var/HD = 8 											// Размер хитдайса
	var/HD_max_level = 100 								// До какого уровня применяется хитдайс
	var/HD_mod = 0 										// Бонус хитдайса на каждом уровне, либо прирост ХП после max_level
	var/HD_mod_ishalf = 0								// Каждый Х уровень HD_mod добавляется

	var/list/ranks = list()								// Уровень именуется согласно номеру в массиве
	var/list/expBorders = list(-1, 0)					// Число опыта, которое необходимо достичь для N+1 уровня. После последней границы опыт просто удваивается
	var/max_level = 100									// Формально можно достичь любого уровня, но боги имеют уже 30, а бессмертные не больше 40
	var/exp = 0										//

	var/STR_min = 0
	var/INT_min = 0
	var/WIS_min = 0
	var/CON_min = 0
	var/DEX_min = 0
	var/CHA_min = 0



/*						Блок функций для классов персонажей					*/

	New()
		..()
		ranks = list("Мертвец", "Крестьянин")+ranks 	// На случаи понижения уровня и обычных крестьян
		expBorders = list(-1, 0)+expBorders			// Число опыта, которое необходимо достичь для N+1 уровня

	proc/Level()
		var/class_level = -1
		for(var/exp_border in expBorders)
			if(exp >= exp_border)
				class_level++

		while(exp >= expBorders[expBorders.len]+((class_level+1)-expBorders.len)*(expBorders[expBorders.len]-expBorders[expBorders.len-1]))
			class_level++

		return class_level

	proc/Rank()
		if(Level() <= ranks.len+2)
			return ranks[Level()+2]
		else
			return "[ranks[ranks.len]], [Level()] уровень"


	proc/NewHP(var/CON_HD_mod=0)
		if(exp < -1)	return 0 //Труп
		if(exp == -1)	return max(1+CON_HD_mod, 1) //Тычковый крестьянин

		var/HP = 0
		for(var/char_level in 1 to Level())
			if(char_level > max_level)	break
			var/HD_roll = (!HD_mod_ishalf || Parity(Level())) * HD_mod
			if(Level() <= HD_max_level)
				HD_roll += roll("1d[HD]") + CON_HD_mod
			HP += max(HD_roll, 1)

		return HP

	proc/LevelHP(var/CON_HD_mod=0)
		if(Level() > max_level)		return 0

		var/HP = (!HD_mod_ishalf || Parity(Level())) * HD_mod
		if(Level()==1)	HP--
		if(Level() <= HD_max_level)
			HP += roll("1d[HD]") + CON_HD_mod

		return max(HP, 1)


	proc/SaveRoll()
		if(exp < -1)	return FAIL
		if(exp == -1)	return (roll("1d20")==20)

	proc/THAC0()
		if(exp <= -1)	return 19




/*						Блок классов персонажей					*/

	fighter
		name = "Воин"
		HD = 8
		HD_mod = 2
		HD_max_level = 9
		ranks = list("Ветеран", "Воитель", "Фехтовальщик", "Герой", "Головорез", "Мирмидонец", "Чемпион", "Супергерой", "Лорд")
		expBorders = list(2000, 4000, 8000, 16000, 32000, 64000, 120000, 240000, 360000)

		paladin
			name = "Паладин"
			CHA_min = 17

			SaveRoll(var/from_attack, var/save_mod=0)
				..(from_attack, save_mod+2)

		SaveRoll(var/from_attack, var/save_mod=0)
			..()

			switch(from_attack)
				if("Смерть", "Яд")
					switch(Level())
						if(1 to 3)		return (roll("1d20")+save_mod >= 12)
						if(4 to 6)		return (roll("1d20")+save_mod >= 10)
						if(7 to 9)		return (roll("1d20")+save_mod >= 8)
						if(10 to 12)	return (roll("1d20")+save_mod >= 6)
						else			return (roll("1d20")+save_mod >= 4)
				if("Волшебная Палочка")
					switch(Level())
						if(1 to 3)		return (roll("1d20")+save_mod >= 13)
						if(4 to 6)		return (roll("1d20")+save_mod >= 11)
						if(7 to 9)		return (roll("1d20")+save_mod >= 9)
						if(10 to 12)	return (roll("1d20")+save_mod >= 7)
						else			return (roll("1d20")+save_mod >= 5)
				if("Окаменение")
					switch(Level())
						if(1 to 3)		return (roll("1d20")+save_mod >= 14)
						if(4 to 6)		return (roll("1d20")+save_mod >= 12)
						if(7 to 9)		return (roll("1d20")+save_mod >= 10)
						if(10 to 12)	return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 5)
				if("Дыхание")
					switch(Level())
						if(1 to 3)		return (roll("1d20")+save_mod >= 15)
						if(4 to 6)		return (roll("1d20")+save_mod >= 13)
						if(7 to 9)		return (roll("1d20")+save_mod >= 10)
						if(10 to 12)	return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 5)
				if("Волшебный Посох", "Заклинание")
					switch(Level())
						if(1 to 3)		return (roll("1d20")+save_mod >= 16)
						if(4 to 6)		return (roll("1d20")+save_mod >= 14)
						if(7 to 9)		return (roll("1d20")+save_mod >= 12)
						if(10 to 12)	return (roll("1d20")+save_mod >= 10)
						else			return (roll("1d20")+save_mod >= 8)


		THAC0()
			..()
			switch(Level())
				if(1 to 3)		return 19
				if(4 to 6)		return 17
				if(7 to 9)		return 14
				if(10 to 12)	return 12
				if(13 to 15)	return 10
				else			return 7

	wizard
		name = "Маг"
		HD = 4
		HD_mod = 1
		HD_max_level = 11
		ranks = list("Медиум", "Ясновидец", "Кудесник", "Теург", "Тауматург", "Заклинатель", "Чародей", "Чернокнижник", "Колдун", "Волшебник")
		expBorders = list(2500, 5000, 10000, 20000, 35000, 50000, 75000, 100000, 200000, 300000)

		SaveRoll(var/from_attack, var/save_mod=0)
			..()

			switch(from_attack)
				if("Смерть", "Яд", "Окаменение")
					switch(Level())
						if(1 to 5)		return (roll("1d20")+save_mod >= 13)
						if(6 to 10)		return (roll("1d20")+save_mod >= 11)
						if(11 to 15)	return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 5)
				if("Волшебная Палочка")
					switch(Level())
						if(1 to 5)		return (roll("1d20")+save_mod >= 14)
						if(6 to 10)		return (roll("1d20")+save_mod >= 12)
						if(11 to 15)	return (roll("1d20")+save_mod >= 9)
						else			return (roll("1d20")+save_mod >= 6)
				if("Дыхание")
					switch(Level())
						if(1 to 5)		return (roll("1d20")+save_mod >= 16)
						if(6 to 10)		return (roll("1d20")+save_mod >= 14)
						if(11 to 15)	return (roll("1d20")+save_mod >= 11)
						else			return (roll("1d20")+save_mod >= 8)
				if("Волшебный Посох", "Заклинание")
					switch(Level())
						if(1 to 5)		return (roll("1d20")+save_mod >= 15)
						if(6 to 10)		return (roll("1d20")+save_mod >= 12)
						if(11 to 15)	return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 3)

		THAC0()
			..()
			switch(Level())
				if(1 to 5)		return 19
				if(6 to 10)		return 17
				if(11 to 15)	return 14
				else			return 12

	cleric
		name = "Жрец"
		HD = 6
		HD_mod = 1
		HD_mod_ishalf = 1
		HD_max_level = 8
		ranks = list("Аколит", "Адепт", "Деревенский священник", "Викарий", "Приходской священник", "Епископ", "Лама", "Патриарх")
		expBorders = list(1500, 3000, 6000, 12000, 25000, 50000, 100000)

		druid
			name = "Друид"
			max_level = 16
			HD = 6
			HD_mod = 0
			HD_max_level = 16
			ranks = list("Искатель", "Посвящённый, 1 круг", "Посвящённый, 2 круг", "Посвящённый, 3 круг", "Посвящённый, 4 круг", "Посвящённый, 5 круг", "Посвящённый, 6 круг", "Посвящённый, 7 круг", "Посвящённый, 8 круг", "Посвящённый, 9 круг", "Друид", "Архидруид", "Великий друид")
			expBorders = list(2000, 4000, 7500, 12000, 20000, 40000, 60000, 90000, 125000, 200000, 400000, 800000)


			WIS_min = 12
			CHA_min = 14


			NewHP(var/CON_HD_mod=0)
				if(exp < -1)	return 0 //Труп
				if(exp == -1)	return max(1+CON_HD_mod, 1) //Тычковый крестьянин

				var/HP = 0
				for(var/char_level in 1 to Level())
					if(char_level > max_level)	break
					if(char_level==4 || char_level==9)
						HP += max(1+CON_HD_mod, 1)
						continue
					HP += max(roll("1d[HD]") + CON_HD_mod, 1)
				return HP

			LevelHP(var/CON_HD_mod=0)
				if(Level() > max_level)			return 0
				if(Level()==1)	return max(roll("1d[HD]") + CON_HD_mod, 1)
				if(Level()==4 || Level()==9)	return max(1, 1+CON_HD_mod)

				return max(roll("1d[HD]") + CON_HD_mod, 1)


		monk
			name = "Монах"
			max_level = 16
			HD = 4
			HD_mod = 0
			HD_max_level = 16

			ranks = list("Послушник", "Посвящённый", "Ученик", "Неприкасаемый", "Мастер", "Великий мастер", "Великий Мастер Драконов", "Великий Мастер Северного Ветра", "Великий Мастер Западного Ветра", "Великий Мастер Южного Ветра", "Великий Мастер Восточного Ветра", "Великий Мастер Зимы", "Великий Мастер Осени", "Великий Мастер Лета", "Великий Мастер Весны", "Великий Мастер Цветов")
			expBorders = list(2500, 5000, 10000, 25000, 50000, 100000, 200000, 300000, 450000, 600000, 850000, 1100000, 1400000, 1750000, 2500000)

			STR_min = 12
			WIS_min = 15
			DEX_min = 15


		SaveRoll(var/from_attack, var/save_mod=0)
			..()

			switch(from_attack)
				if("Смерть", "Яд")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 11)
						if(5 to 8)		return (roll("1d20")+save_mod >= 9)
						if(9 to 12)		return (roll("1d20")+save_mod >= 6)
						else			return (roll("1d20")+save_mod >= 3)
				if("Волшебная Палочка")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 12)
						if(5 to 8)		return (roll("1d20")+save_mod >= 10)
						if(9 to 12)		return (roll("1d20")+save_mod >= 7)
						else			return (roll("1d20")+save_mod >= 5)
				if("Окаменение")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 14)
						if(5 to 8)		return (roll("1d20")+save_mod >= 12)
						if(9 to 12)		return (roll("1d20")+save_mod >= 9)
						else			return (roll("1d20")+save_mod >= 7)
				if("Дыхание")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 16)
						if(5 to 8)		return (roll("1d20")+save_mod >= 14)
						if(9 to 12)		return (roll("1d20")+save_mod >= 11)
						else			return (roll("1d20")+save_mod >= 8)
				if("Волшебный Посох", "Заклинание")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 15)
						if(5 to 8)		return (roll("1d20")+save_mod >= 12)
						if(9 to 12)		return (roll("1d20")+save_mod >= 9)
						else			return (roll("1d20")+save_mod >= 7)

		THAC0()
			..()
			switch(Level())
				if(1 to 4)		return 19
				if(5 to 8)		return 17
				if(9 to 12)		return 14
				else			return 12


	rogue
		name = "Плут"
		HD = 4
		HD_mod = 1
		HD_mod_ishalf = 1
		HD_max_level = 10
		ranks = list("Подмастерье", "Разбойник", "Грабитель", "Домушник", "Карманник", "Шулер", "Жулик", "Мошенник", "Вор", "Мастер-Вор")
		expBorders = list(1200, 2400, 4800, 9600, 20000, 40000, 60000, 90000, 125000)


		assasin
			name = "Ассасин"
			max_level = 13
			ranks = list("Подмастерье", "Киллер", "Убийца", "Истребитель", "Головорез", "Бандит", "Громила", "Палач", "Ассасин", "Старший Ассасин", "Ассасин-Эксперт", "Ведущий Ассасин", "Мастер Ассасин")
			expBorders = list(1500, 3000, 6000, 12000, 24000, 48000, 100000, 175000, 275000, 400000, 750000)
			STR_min = 12
			INT_min = 12
			DEX_min = 12



		SaveRoll(var/from_attack, var/save_mod=0)
			..()

			switch(from_attack)
				if("Смерть", "Яд", "Окаменение")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 13)
						if(5 to 8)		return (roll("1d20")+save_mod >= 11)
						if(9 to 12)		return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 5)
				if("Волшебная Палочка")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 14)
						if(5 to 8)		return (roll("1d20")+save_mod >= 12)
						if(9 to 12)		return (roll("1d20")+save_mod >= 9)
						else			return (roll("1d20")+save_mod >= 6)
				if("Дыхание")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 16)
						if(5 to 8)		return (roll("1d20")+save_mod >= 14)
						if(9 to 12)		return (roll("1d20")+save_mod >= 11)
						else			return (roll("1d20")+save_mod >= 8)
				if("Волшебный Посох", "Заклинание")
					switch(Level())
						if(1 to 4)		return (roll("1d20")+save_mod >= 15)
						if(5 to 8)		return (roll("1d20")+save_mod >= 12)
						if(9 to 12)		return (roll("1d20")+save_mod >= 8)
						else			return (roll("1d20")+save_mod >= 3)

		THAC0()
			..()
			switch(Level())
				if(1 to 4)		return 19
				if(5 to 8)		return 17
				if(9 to 12)		return 14
				else			return 12