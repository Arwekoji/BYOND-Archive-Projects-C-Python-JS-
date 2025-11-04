var/cache_path = "C:/Users/User/Documents/BYOND/cache"
/world/New()
	..()
	if(fexists("cache_path.txt"))
		cache_path = file2text("cache_path.txt")
		cache_path = copytext(cache_path, 1, lentext(cache_path))

/mob/Login()
	world << "<b>ВНИМАНИЕ!</b> ДлЯ удобства работы с программой рекомендуетсЯ запускать её, используЯ Dream Daemon."
	world << "Иногда, конечные файлы ломаютсЯ по неизвестной причине. Если это случилось, просто нажмите на функцию еще раз."
	world << "\nТекущий путь к BYOND кэшу: [cache_path]. \n<b>ВероЯтно, вам потребуетсЯ исправить его.</b>\n\n"

/mob/verb/choose_cache_path()
	cache_path = input("Пожалуйста, введите путь к вашей папке BYOND кэша, в такой же форме, как в примере в чате.",
	"Choose BYOND cache path",
	cache_path)
	fdel("cache_path.txt")
	text2file(cache_path, "cache_path.txt")
	world << "Текущий путь к BYOND кэшу: [cache_path]\n\n"

/mob/verb/cut_dmi_to_png(target_file as icon)
	var/iter = 0
	for(var/ps in icon_states(target_file))
		iter++
		var/icon/I_south = new(target_file, ps, SOUTH)
		var/icon/I_west  = new(target_file, ps, WEST)
		var/icon/I_east  = new(target_file, ps, EAST)
		var/icon/I_north = new(target_file, ps, NORTH)

		usr << browse_rsc(I_south,"cut_[ps]-south.png")
		usr << browse_rsc(I_west,"cut_[ps]-west.png")
		usr << browse_rsc(I_east,"cut_[ps]-east.png")
		usr << browse_rsc(I_north,"cut_[ps]-north.png")

		if(!fexists("[cache_path]/cut_[ps]-south.png"))
			world << "[ps] не найден. Пожалуйста, проверьте ваш путь к кэшу."

		var/subiter = 0
		for(var/d in list("south", "north", "east", "west"))
			subiter++
			if(fexists("cut_icons/[iter] - [ps]/[subiter] - [d].png"))
				fdel("cut_icons/[iter] - [ps]/[subiter] - [d].png")
			fcopy("[cache_path]/cut_[ps]-[d].png", "cut_icons/[iter] - [ps]/[subiter] - [d].png")
			fdel("[cache_path]/cut_[ps]-[d].png")

	usr << "Cut is done!"
/*

Задача: Создать файл со спрайтами одежды для пони,
используя за основу спрайты человеческой одежды

Предпочтительный метод: С помощью verb'a
В потенциале можно использовать это для изменения спрайтов прямо во время игры

*/

/turf/T1

/turf/T2

/datum/sprite_coordinate
	var/color
	var/base_x
	var/base_y


proc/cloth_trans_H2P(var/icon/I, var/direction)
	var/icon/human_pattern = new('H2P_patterns.dmi', "human", direction)
	var/icon/pony_pattern = new('H2P_patterns.dmi', "pony", direction)
	var/human_coordinates[32][32]
	var/pony_coordinates[32][32]


	//В следующих двух циклах мы преобразуем цвета в попарно связанные координаты
	for(var/x=1, x<=32, x++) for(var/y=1, y<=32, y++)
		var/datum/sprite_coordinate/C = new/datum/sprite_coordinate
		C.color = human_pattern.GetPixel(x, y)
		human_coordinates[x][y] = C


	//Тут сравниваются цвета
	for(var/x=1, x<=32, x++) for(var/y=1, y<=32, y++)
		var/datum/sprite_coordinate/C = new/datum/sprite_coordinate
		C.color = pony_pattern.GetPixel(x, y)
		for(var/i=1, i<=32, i++) for(var/j=1, j<=32, j++)
			var/datum/sprite_coordinate/HC = human_coordinates[i][j]
			if(C.color == HC.color)
				C.base_x = i
				C.base_y = j
		pony_coordinates[x][y] = C

	//Тут мы уже переносим цвета на указанные координаты
	var/icon/new_I = new('H2P_patterns.dmi', "blank")
	for(var/x=1, x<=32, x++) for(var/y=1, y<=32, y++)
		var/datum/sprite_coordinate/PC = pony_coordinates[x][y]
		new_I.DrawBox(I.GetPixel(PC.base_x, PC.base_y),x,y)

	return new_I


/mob/verb/SpriteClothingH2P(target_icons as icon)
	alert("Новые спрайты будут сохранены в корне сборки в папке \"New icons\". \n\nВ конце истинного названиЯ спрайта приписаны его направление и расширение в виде \"-s.png\".\n\nВставьте данные изображениЯ в редактор изображения DM, используЯ импорт ctrl+I.\n\nВНИМАНИЕ: ФункциЯ не расчитана на анимированные обьекты")
	var/list/states = icon_states(target_icons)

	fdel("old_icons.dmi")
	//Теперь нужно сохранить все старые иконки на всякий случай
	fcopy(target_icons, "old_icons.dmi")

	//Создаем вместилище для преобразованных спрайтов
	//var/icon/target_file = new('new_icons.dmi')

	//Тут уже идет обработка каждого спрайта
	for(var/ps in states)
		var/icon/I_south = new(target_icons, ps, SOUTH)
		var/icon/I_west  = new(target_icons, ps, WEST)
		var/icon/I_east  = new(target_icons, ps, EAST)
		var/icon/I_north = new(target_icons, ps, NORTH)


		//Каждая сторона спрайта преобразовывается
		I_south = cloth_trans_H2P(I_south, SOUTH)
		I_west  = cloth_trans_H2P(I_west, WEST)
		I_east  = cloth_trans_H2P(I_east, EAST)
		I_north = cloth_trans_H2P(I_north, NORTH)

		//Теперь добавляем иконки в файл
		usr << browse_rsc(I_south,"[ps]-s.png")
		usr << browse_rsc(I_west,"[ps]-w.png")
		usr << browse_rsc(I_east,"[ps]-e.png")
		usr << browse_rsc(I_north,"[ps]-n.png")

		if(!fexists("[cache_path]/[ps]-s.png"))
			world << "[ps] не найден. Пожалуйста, проверьте ваш путь к кэшу."

		for(var/d in list("s", "w", "e", "n"))
			if(fexists("new_icons/[ps]-[d].png"))
				fdel("new_icons/[ps]-[d].png")
			fcopy("[cache_path]/[ps]-[d].png", "new_icons/[ps]-[d].png")
			fdel("[cache_path]/[ps]-[d].png")
		//target_file.Insert(I_south, ps)//, SOUTH, 1)
		//target_file.Insert(I_west, ps, WEST, 1)
		//target_file.Insert(I_east, ps, EAST, 1)
		//target_file.Insert(I_north, ps, NORTH, 1)

	world << "Done!"