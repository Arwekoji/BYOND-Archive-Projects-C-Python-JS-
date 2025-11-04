/datum/treasure
	var/coppercoins   = 0	//1:50 gp
	var/silvercoins   = 0	//1:10 gp
	var/electrumcoins = 0	//1:2  gp
	var/goldencoins   = 0
	var/platinumcoins = 0	//5:1  gp

	var/list/jewels = list()
	var/list/artifacts = list()


	proc/GenerateTreasureByClass(var/list/treasureTypes, var/creature_quantity = 1, var/level = 1)
		for(var/treasure_class in treasureTypes)
			switch(treasure_class)
				if("A_land")
					if(prob(25))	AddCopper(roll("1d6")*1000)
					if(prob(30))	AddSilver(roll("1d6")*1000)
					if(prob(35))	AddGold(roll("2d6")*1000)
					if(prob(50))
						for(var/i in 1 to roll("6d6"))
							AddGem()
					if(prob(50))
						for(var/i in 1 to roll("6d6"))
							AddJewel()
					if(prob(40))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
				if("A_desert")
					if(prob(20))	AddCopper(roll("1d4")*1000)
					if(prob(25))	AddSilver(roll("1d4")*1000)
					if(prob(30))	AddGold(roll("1d6")*1000)
					if(prob(50))
						for(var/i in 1 to roll("10d4"))
							AddGem()
					if(prob(50))
						for(var/i in 1 to roll("10d4"))
							AddJewel()
					if(prob(60))
						artifacts.Add(RandomMagic())
						artifacts.Add(RandomMagic())
						artifacts.Add(RandomMagic())
				if("A_sea")
					if(prob(60))	AddGold(roll("5d6")*1000)
					if(prob(60))
						for(var/i in 1 to roll("10d6"))
							AddGem()
					if(prob(60))
						for(var/i in 1 to roll("10d6"))
							AddJewel()
					if(prob(50))
						artifacts.Add(RandomMap())
				if("B")
					if(prob(50))	AddCopper(roll("1d8")*1000)
					if(prob(25))	AddSilver(roll("1d6")*1000)
					if(prob(25))	AddGold(roll("1d3")*1000)
					if(prob(25))
						for(var/i in 1 to roll("1d6"))
							AddGem()
					if(prob(25))
						for(var/i in 1 to roll("1d6"))
							AddJewel()
					if(prob(10))
						artifacts += pick(RandomSword(), RandomArmor(), RandomMiscWeapon())
				if("C")
					if(prob(20))	AddCopper(roll("1d12")*1000)
					if(prob(30))	AddSilver(roll("1d4")*1000)
					if(prob(25))
						for(var/i in 1 to roll("1d4"))
							AddGem()
					if(prob(25))
						for(var/i in 1 to roll("1d4"))
							AddJewel()
					if(prob(10))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
				if("D")
					if(prob(10))	AddCopper(roll("1d8")*1000)
					if(prob(15))	AddSilver(roll("1d12")*1000)
					if(prob(60))	AddGold(roll("1d6")*1000)
					if(prob(30))
						for(var/i in 1 to roll("1d8"))
							AddGem()
					if(prob(30))
						for(var/i in 1 to roll("1d8"))
							AddJewel()
					if(prob(20))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(RandomPotion())
				if("E")
					if(prob(5))		AddCopper(roll("1d10")*1000)
					if(prob(30))	AddSilver(roll("1d12")*1000)
					if(prob(25))	AddGold(roll("1d8")*1000)
					if(prob(10))
						for(var/i in 1 to roll("1d10"))
							AddGem()
					if(prob(10))
						for(var/i in 1 to roll("1d10"))
							AddJewel()
					if(prob(30))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(RandomScroll())
				if("F")
					if(prob(10))	AddSilver(roll("2d10")*1000)
					if(prob(45))	AddGold(roll("1d12")*1000)
					if(prob(20))
						for(var/i in 1 to roll("2d12"))
							AddGem()
					if(prob(20))
						for(var/i in 1 to roll("2d12"))
							AddJewel()
					if(prob(35))
						artifacts += pick(RandomScroll(), RandomArmor(), RandomMap(), RandomPotion(), RandomRing(), RandomWand(), RandomMiscMagic())
						artifacts += pick(RandomScroll(), RandomArmor(), RandomMap(), RandomPotion(), RandomRing(), RandomWand(), RandomMiscMagic())
						artifacts += pick(RandomScroll(), RandomArmor(), RandomMap(), RandomPotion(), RandomRing(), RandomWand(), RandomMiscMagic())
						artifacts.Add(RandomScroll())
						artifacts.Add(RandomPotion())
				if("G")
					if(prob(75))	AddGold(roll("10d4")*1000)
					if(prob(25))
						for(var/i in 1 to roll("3d6"))
							AddGem()
					if(prob(25))
						for(var/i in 1 to roll("1d10"))
							AddJewel()
					if(prob(40))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(RandomScroll())
				if("H")
					if(prob(25))	AddCopper(roll("3d8")*1000)
					if(prob(50))	AddSilver(roll("1d100")*1000)
					if(prob(75))	AddGold(roll("10d6")*1000)
					if(prob(50))
						for(var/i in 1 to roll("1d100"))
							AddGem()
					if(prob(50))
						for(var/i in 1 to roll("10d4"))
							AddJewel()
					if(prob(20))
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(AnyMagic())
						artifacts.Add(RandomScroll())
						artifacts.Add(RandomPotion())
				if("I")
					if(prob(50))
						for(var/i in 1 to roll("2d8"))
							AddGem()
					if(prob(50))
						for(var/i in 1 to roll("2d8"))
							AddJewel()
					if(prob(20))
						artifacts.Add(AnyMagic())
				if("1d6per")
					for(var/i in 1 to creature_quantity)
						AddGold(roll("1d6"))
				if("1000gp")		AddGold(1000, level)
				if("5000gp")		AddGold(1000, level)
				if("DMchoose")
					var/warning_DM_choose_treasure
					return




	proc/AddCopper(var/coins)
		coppercoins += coins

	proc/AddSilver(var/coins, var/level=1)
		var/p = 5*min(level, 13)
		if(prob(p))		electrumcoins += coins/5//Опциональное превращение серебра в электрум
		else			silvercoins += coins

	proc/AddGold(var/coins, var/level=1)
		//if(prob(50))	return //С 50% шансом золото не спавнится

		var/p = 3*min(level, 13)
		if(prob(p))		platinumcoins += round(coins/5)//Опциональное превращение золота в платину
		else			goldencoins += coins

	proc/AddGem()

		var/cost_level
		switch(roll("1d100"))
			if(1 to 10)		cost_level = 1
			if(11 to 25)	cost_level = 2
			if(26 to 75)	cost_level = 3
			if(76 to 90)	cost_level = 4
			if(91 to 100)	cost_level = 5

		while(roll("1d6")==1 && cost_level < 11)
			cost_level++

		var/obj/item/gem/new_gem = new/obj/item/gem

		switch(cost_level)
			if(1)
				new_gem.cost = 10
				new_gem.name = pick("Азурит", "Бирюза", "Гематит", "Глазчатый агат", "Голубой кварц", "Лазурит", "Малахит", "Моховый агат", "", "Обсидиан", "Полосчатый агат", "Родохрозит", "Тигровый глаз")
			if(2)
				new_gem.cost = 50
				new_gem.name = pick("Яшма", "Цитрин", "Циркон", "Хризопраз", "Халцедон", "Сердолик", "Сардоникс", "Оникс", "Лунный камень", "Кварц", "Звёздчатый розовый кварц", "Гелиотроп")
			if(3)
				new_gem.cost = 100
				new_gem.name = pick("Янтарь", "Шпинель", "Хризоберилл", "Турмалин", "Нефрит", "Коралл", "Жемчуг", "Гранат", "Гагат", "Аметист")
			if(4)
				new_gem.cost = 500
				new_gem.name = pick("Аквамарин", "Александрит", "Синяя шпинель", "Топаз", "Хризолит", "Чёрный жемчуг")
			if(5)
				new_gem.cost = 1000
				new_gem.name = pick("Голубой сапфир", "Жёлтый сапфир", "Звёздчатый рубин", "Звёздчатый сапфир", "Изумруд", "Огненный опал", "Опал", "Чёрный опал")
			if(6)
				new_gem.cost = 5000
				new_gem.name = pick("Алмаз", "Гиацинт", "Рубин", "Чёрный сапфир")
			if(7)
				new_gem.cost = 10000
				new_gem.name = pick("Безупречный топаз", "Безупречный жемчуг")
			if(8)
				new_gem.cost = 25000
				new_gem.name = pick("Жадеит", "Безупречный сапфир", "Безупречный изумруд")
			if(9)
				new_gem.cost = 50000
				new_gem.name = pick("Розовый сапфир", "Безупречный бриллиант", "Безупречный рубин")
			if(10)
				new_gem.cost = 100000
				new_gem.name = pick("Грандидьерит")
			if(11)
				new_gem.cost = 500000
				new_gem.name = pick("Алый алмаз")


		jewels.Add(new_gem)

	proc/AddJewel()
		var/obj/item/jewel/new_jewel = new/obj/item/jewel

		switch(roll("1d100"))
			if(1 to 20)		new_jewel.cost = roll("3d6")*100
			if(21 to 80)	new_jewel.cost = roll("1d6")*1000
			if(81 to 100)	new_jewel.cost = roll("1d10")*1000


		if(new_jewel.cost >= 7000)
			new_jewel.desc = pick("Инкрустированная золотая корона", "Инкрустированное платиновое кольцо", "Золотая статуэтка с рубинами", "Золотой кубок с изумрудами", "Золотая шкатулка", "Нефритовая игральная доска", "Инкрустированный рог из слоновьей кости")
		else if(new_jewel.cost >= 2000)
			new_jewel.desc = pick("Инкрустированный золотой браслет", "Золотая цепочка с опалом", "Платиновый браслет", "Инкрустированные платиновые ножны")
		else if(new_jewel.cost >= 700)
			new_jewel.desc = pick("", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
		else
			new_jewel.desc = pick("", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")


		jewels.Add(new_jewel)


	proc/AnyMagic()
		if(prob(75))	return RandomMagic()
		else			return RandomMap()

	proc/RandomMap()
		return 0

	proc/RandomMagic()
		switch(roll("1d100"))
			if(1 to 20)		return RandomSword()
			if(21 to 35)	return RandomArmor()
			if(36 to 40)	return RandomMiscWeapon()
			if(41 to 65)	return RandomPotion()
			if(66 to 85)	return RandomScroll()
			if(86 to 90)	return RandomRing()
			if(91 to 95)	return RandomWand()//палочки или посохи
			if(96 to 100)	return RandomMiscMagic()

	proc/RandomSword(var/dice_result)	//НЕ ДОДЕЛАНО!
		var/obj/item/equip/weapon/sword/magic/sword = new/obj/item/equip/weapon/sword/magic

		switch(roll("1d100"))
			if(1 to 65)
				sword.alignment = "L"
				if(dice_result==83) //Для мечей-пожирателей жизненной силы инвертируется
					sword.alignment = "C"
			if(66 to 90)	sword.alignment = "N"
			if(91 to 100)
				sword.alignment = "C"
				if(dice_result==83)
					sword.alignment = "L"

		var/dice = roll("1d12")
		if(dice>=7 && dice<=12)
			sword.AddPrimaryPower()
			sword.speach = "Эмпатия"//Без эмпатии или голоса владелец не узнает о наличии магических сил
		if(dice>=8 && dice<=12)
			sword.AddPrimaryPower()
		if(dice>=9 && dice<=12)
			sword.AddPrimaryPower()
		if(dice>=10 && dice<=12)
			sword.speach = "Голос"
			for(var/num_lang in 1 to roll("1d6"))
				sword.AddLanguage()
		if(dice>=11 && dice<=12)
			sword.speach = "Голос"
		if(dice==12)
			sword.speach = "Телепатия"

	proc/RandomArmor()
		return 0

	proc/RandomMiscWeapon()
		return 0

	proc/RandomPotion()
		return 0

	proc/RandomScroll()
		return 0

	proc/RandomRing()
		return 0

	proc/RandomWand()
		return 0

	proc/RandomMiscMagic()