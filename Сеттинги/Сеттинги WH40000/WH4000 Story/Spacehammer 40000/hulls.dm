/obj/hull
	var/list/desc_stats = list()

	var/SHP		//Structure HP
	var/speed
	var/detection
	var/armor
	var/hull_space
	var/maneuverability
	var/turret_class
	var/start_cost
	var/list/weaponSlots = list()


	transport
		jericho
			name = "Паломническое судно типа «Джерико»"
			desc_stats = list("2.25 км в длину, 0.3 км в ширину", "9 мегатонн", "20000 человек", "1.6g")
			desc = {"Гигантские паломнические корабли типа «Джерико» – это переоборудованные перерабатывающие суда. Их
огромные топливные баки переоборудованы в сотни пассажирских отсеков и один корабль может вместить многие тысячи верующих.
Условия размещения различаются: для тех у кого есть троны, путешествие будет сравнительно приятным, но большинство должно
довольствоваться койками в трюме и пищей из трупов в объёмистых грузовых отсеках. Джерико также может быть переоборудован для доставки
грузов. Эти корабли сами по себе большие, медленные и неповоротливые. Чтобы отпугнуть пиратов, некоторые
выставляют напоказ оружие, но большинство буканиров и так предпочитают находить более богатые цели."}

			speed = 3
			detection = 5
			armor = 12
			hull_space = 45
			maneuverability = -10
			SHP = 50
			turret_class = 1
			start_cost = 20
			weaponSlots = list("Prow", "Port", "Starboard")//Нос, Левый борт, Правый борт

		vagabond
			desc_stats = list("", "", "", "")

		carrack
			desc_stats = list("", "", "", "")
		goliath
			desc_stats = list("", "", "", "")
		universe
			desc_stats = list("", "", "", "")

	raider
		hazeroth
			desc_stats = list("", "", "", "")
		havoc
			desc_stats = list("", "", "", "")
		shrike
			desc_stats = list("", "", "", "")
		iconoclast
			desc_stats = list("", "", "", "")
		viper
			desc_stats = list("", "", "", "")

	frigate
		sword
			desc_stats = list("", "", "", "")
		storm
			desc_stats = list("", "", "", "")
		falchion
			desc_stats = list("", "", "", "")
		claymore
			desc_stats = list("", "", "", "")
		turbulent
			desc_stats = list("", "", "", "")


	light_cruiser
		dauntless
			desc_stats = list("", "", "", "")
		endeavour
			desc_stats = list("", "", "", "")
		defiant
			desc_stats = list("", "", "", "")


	cruiser
		lunar
			desc_stats = list("", "", "", "")
		conquest
			desc_stats = list("", "", "", "")
		ambition
			desc_stats = list("", "", "", "")
		dictator
			desc_stats = list("", "", "", "")


	battlecruiser
		overlord
			desc_stats = list("", "", "", "")
		mars
			desc_stats = list("", "", "", "")
		chalice
			desc_stats = list("", "", "", "")
		armageddon
			desc_stats = list("", "", "", "")

	grand_cruiser
		avenger
			desc_stats = list("", "", "", "")
		rejecting
			desc_stats = list("", "", "", "")
		exorcist
			desc_stats = list("", "", "", "")