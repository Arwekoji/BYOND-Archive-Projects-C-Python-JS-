/datum/atributes
	//Каждый моб имеет атрибуты. В основном они средние, а уровень монстра равен его HD(Первой части)
	var	STR = 10
	var/STR_extra = 0
	var INT = 10
	var	WIS = 10
	var	CON = 10
	var DEX = 10
	var CHA = 10

	var/class = "Воин"//ака Паладин
	var/level = 1


	proc/GenerateAtributes(var/strength, var/strength_extra, var/intelligence, var/wisdom, var/constitution, var/dexterity, var/charisma)
		STR = strength ? strength : roll("3d6")
		if(STR == 18 && (class == "Воин" || class == "Паладин"))
			STR_extra = strength_extra ? strength_extra : roll("1d100")
		INT = intelligence ? intelligence : roll("3d6")
		WIS = wisdom ? wisdom : roll("3d6")
		CON = constitution ? constitution : roll("3d6")
		DEX = dexterity ? dexterity : roll("3d6")
		CHA = charisma ? charisma : roll("3d6")

	proc/GenerateAtributesByClass(var/target_class)
		var/nice_atributes = FALSE

		while(!nice_atributes)
			GenerateAtributes()
			switch(target_class)
				if("Воин")
					if(STR >= INT && STR >= WIS)//Ловкость может быть важна всем
						nice_atributes = TRUE
				if("Паладин")
					if(CHA >= 17)
						nice_atributes = TRUE
				if("Маг")
					if(INT >= STR && INT >= WIS)
						nice_atributes = TRUE
				if("Жрец")
					if(WIS >= STR && WIS >= INT)
						nice_atributes = TRUE
				if("Монах")
					if(WIS >= 15 && STR >= 12 && DEX >= 15)
						nice_atributes = TRUE
				if("Друид")
					if(WIS >= 12 && CHA >= 14)
						nice_atributes = TRUE
				if("Плут")
					if(DEX >= WIS && DEX >= INT) //Плутам может пригодиться сила
						nice_atributes = TRUE
				if("Ассасин")
					if(STR >= 12 && DEX >= 12 && INT >= 12)
						nice_atributes = TRUE

	proc/LyricDesc(var/ATR)
		switch(ATR)
			if(0)			return "Вы мертвы! Несовместимый с жизнью"
			if(1 to 2)		return "Возможно, для вас всё кончено. Ужасный"
			if(3 to 6)		return "Очень плохой"
			if(7 to 8)		return "Плохой"
			if(9 to 12)		return "Обычный"
			if(13 to 14)	return "Хороший"
			if(15)			return "Профессиональный"
			if(16)			return "Отличный"
			if(17)			return "Превосходный"
			if(18)			return "Идеальный"
			if(19)			return "Сверхчеловеческий"
			if(20)			return "Легендарный"
			if(21 to 100)	return "Вы практически уникальны! Божественный"



	proc/ExpMod()
		var/primary_atribute = WIS
		switch(class)
			if("Воин", "Паладин")		primary_atribute = STR
			if("Маг")					primary_atribute = INT
			if("Плут", "Ассасин")		primary_atribute = DEX

		switch(primary_atribute)
			if(0 to 6)		return 0.8
			if(7 to 8)		return 0.9
			if(9 to 12)		return 1
			if(13 to 14)	return 1.05
			else			return 1.1


	proc/HitMod()
		switch(STR)
			if(3 to 4)
				return -2
			if(5 to 6)
				return -1
			if(7 to 12)
				return 0
			if(13 to 16)
				return 1
			if(17 to 100)
				if(STR_extra == 100 || STR >= 19)
					return 4
				if(STR==18 && (STR_extra >= 51 || STR_extra <= 99))
					return 3
				return 2

	proc/DamMod()
		switch(STR)
			if(3 to 4)
				return -1
			if(5 to 15)
				return 0
			if(16)
				return 1
			if(17)
				return 2
			if(18 to 100)
				if(STR_extra == 100 || STR >= 19)
					return 6
				if(STR_extra >= 91 || STR_extra <= 99)
					return 5
				if(STR_extra >= 76 || STR_extra <= 90)
					return 4
				return 3

	proc/CarryingMod()
		switch(STR)
			if(3 to 4)
				return -100
			if(5 to 6)
				return -50
			if(7 to 9)
				return 0
			if(10 to 12)
				return 50
			if(13 to 15)
				return 100
			if(16)
				return 150
			if(17)
				return 300
			if(18 to 100)
				if(STR_extra == 100 || STR >= 19)
					return 1200
				if(STR_extra >= 91 || STR_extra <= 99)
					return 900
				if(STR_extra >= 76 || STR_extra <= 90)
					return 700
				if(STR_extra >= 51 || STR_extra <= 75)
					return 600
				return 500

	proc/OpenDoor()
		switch(STR)
			if(3 to 6)
				return 1
			if(7 to 15)
				return 2
			if(16)
				return 3
			if(17)
				return 4
			if(18 to 100)
				if(STR_extra >= 76 || STR >= 19)
					return 6
				return 5

	proc/OpenMagicDoor()
		if(STR >= 18)
			if(STR >= 19 || STR_extra == 100)
				return 3
			if(STR_extra >= 91)
				return 2
			if(STR_extra >= 76)
				return 1
		return 0


	proc/ChanceLearnSpell()
		switch(INT)
			if(3 to 4)
				return 20
			if(5 to 7)
				return 30
			if(8 to 9)
				return 40
			if(10 to 12)
				return 50
			if(13 to 14)
				return 65
			if(15 to 16)
				return 75
			if(17)
				return 85
			if(18 to 100)
				return 95

	proc/FirstLevelSpells()
		switch(INT)
			if(3 to 7)
				return 2
			if(8 to 9)
				return 3
			if(10 to 12)
				return 4
			if(13 to 14)
				return 5
			if(15 to 16)
				return 6
			if(17)
				return 7
			if(18 to 100)
				return 8

	proc/MaximumSpellsPerCharLevel()
		switch(INT)
			if(3 to 4)
				return 3
			if(5 to 7)
				return 4
			if(8 to 9)
				return 5
			if(10 to 12)
				return 6
			if(13 to 14)
				return 8
			if(15 to 16)
				return 10
			if(17 to 100)
				return 999

	proc/MaximumSpellLevel()
		switch(INT)
			if(11 to 12)
				return 6
			if(13 to 14)
				return 7
			if(15 to 16)
				return 8
			if(17 to 100)
				return 9
			else return 5

	proc/HitDiceMod()//На каждом уровне всегда получается МИНИМУМ +1 ХП
		switch(CON)
			if(3 to 6)
				return -1
			if(7 to 14)
				return 0
			if(15 to 16)
				return 1
			if(17)
				return 2
			if(18 to 100)
				return 3

	proc/RessurectionSurviveChance()//Только для заклинания воскрешения. Прочие не требуют проверки
		switch(CON)
			if(3 to 6)
				return 30
			if(7 to 10)
				return 50
			if(11 to 12)
				return 75
			if(13 to 14)
				return 85
			if(15)
				return 90
			if(16)
				return 95
			if(17)
				return 98
			if(18 to 100)
				return 99


	proc/SpellSurviveChance()
		switch(CON)
			if(3 to 6)
				return 35
			if(7 to 10)
				return 55
			if(11 to 12)
				return 80
			if(13 to 14)
				return 90
			if(15)
				return 95
			if(16)
				return 98
			if(17)
				return 99
			if(18 to 100)
				return 100


	proc/FighterDexAC()
		if(class == "Воин" || class == "Паладин")
			if(DEX >= 15)
				return DEX-14

		return 0

	proc/RangeHitMod()
		if(DEX <= 8)		return -1
		if(DEX >= 13)		return 1
		return 0



	proc/MaxNPC()
		switch(CHA)
			if(3 to 4)
				return 1
			if(5 to 6)
				return 2
			if(7 to 9)
				return 3
			if(10 to 12)
				return 4
			if(13 to 15)
				return 5
			if(16 to 17)
				return 6
			if(18 to 100)
				return 12

	proc/LoyaltyMod()
		switch(CHA)
			if(3 to 4)
				return -2
			if(5 to 6)
				return -1
			if(7 to 12)
				return 0
			if(13 to 15)
				return 1
			if(16 to 17)
				return 2
			if(18 to 100)
				return 4