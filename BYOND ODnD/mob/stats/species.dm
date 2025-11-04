/datum/species
	var/name
	var/size = "Средний"

	var/list/classList = list("Воин", "Паладин", "Маг", "Жрец", "Монах", "Друид", "Плут", "Ассасин")
	var/levelcap_fighter = 100//Если сила 17 и 18 соответственно, то левелкап повысится на 2
	var/levelcap_wizard = 100
	var/levelcap_cleric = 100

	var/is_strength = 0//Если 1, то: Если сила 17 или 18, то левелкап повысится на 1 и 2 соответственно
	var/is_smart = 0 //Если 1, то при интеллекте 18 левелкап повысится на +1

	var/list/extraLanguages = list()
	var/speed_walk = 120
	var/speed_fly = 0

	human
		name = "Человек"

	human_psionic
		name = "Человек-псионик"

	dwarf
		name = "Дварф"
		size = "Малый"
		classList = list("Воин","Плут")
		levelcap_fighter = 6
		is_strength = 1
		extraLanguages = list("Дварфийский", "Гномий", "Гоблинский", "Кобольдский")

	halfling
		name = "Полурослик"
		size = "Малый"
		classList = list("Воин","Плут")
		levelcap_fighter = 4
		extraLanguages = list("Полуросличий")

	elf
		name = "Эльф"
		classList = list("Воин","Плут", "Жрец", "Маг")
		levelcap_fighter = 4
		levelcap_wizard = 8
		levelcap_cleric = 6
		is_strength = 1
		is_smart = 1
		extraLanguages = list("Эльфийский", "Хобгоблинский", "Гноллий", "Орочий")

	half_elf
		name = "Полуэльф"
		classList = list("Воин","Плут", "Жрец", "Маг")
		levelcap_fighter = 6
		levelcap_wizard = 6
		levelcap_cleric = 4
		is_strength = 1
		is_smart = 2//Если 17, то +1 левелкап, если 2, то +2 левелкап
		extraLanguages = list("Эльфийский", "Хобгоблинский", "Гноллий", "Орочий")

	aarakocra
		name = "Ааракокра"
		classList = list("Воин","Плут")
		levelcap_fighter = 5
		extraLanguages = list("Ааракокра")
		speed_fly = 360