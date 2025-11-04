#define SPACE /turf/space
#define WALL /turf/wall
#define WINDOW /turf/window
#define FLOOR /turf/floor
#define SPACE_AREA /area
#define ROOM_AREA /area

var/list/datum/map_tile/MAP
var/max_X
var/max_Y
var/seed_chance = 4
var/line_frequency = 5

/datum/map_tile
	var/symbol = ""//Пока не сравнится с остальными - никаких символов. Иначе очень сложно предовратить конфликты
	var/turf = "/space"
	var/area  = ""
	var/turf_options = ""
	var/area_options = ""
	var/x
	var/y

	New(var/X, var/Y)
		x = X
		y = Y


	proc/mapline() //Универсальная функция записи данных о тайле в текстовую линию для файла
		var/data = "/turf[turf]"
		if(turf_options)
			data += "{[turf_options]}"
		data += ",/area[area]"
		if(area_options)
			data += "{[area_options]}"
		return "= ([data])\n"


	proc/near_same_places()
		var/list/datum/map_tile/near_places = list()
		var/list/datum/map_tile/proc_places = list(src)

		while(proc_places.len)	//Пока на очереди есть необработанные клетки (В алгоритме поиска соседних) - происходит рекурсия на их основе
			for(var/datum/map_tile/MT in proc_places)
				var/datum/map_tile/west  = (x>1) 	? MAP[x-1][y] : null
				var/datum/map_tile/east  = (x<max_X) ? MAP[x+1][y] : null
				var/datum/map_tile/south = (y>1) 	? MAP[x][y-1] : null
				var/datum/map_tile/north = (y<max_Y) ? MAP[x][y+1] : null

				proc_places -= MT
				near_places += MT
				if(west && !(west in near_places) && west.turf==turf)		proc_places += west
				if(east && !(east in near_places) && east.turf==turf)		proc_places += east
				if(south && !(south in near_places) && south.turf==turf)	proc_places += south
				if(north && !(north in near_places) && north.turf==turf)	proc_places += north

		return near_places


/datum/room
	var/list/datum/map_tile/tiles = list()
	var/dir//Направления прорисовки, когда рисование прямоугольниками станет невозможным

	New(var/datum/map_tile/MT)
		tiles += MT


proc/GenerateMap()
	//Сперва создам массив для карты.
	MAP = new/list(max_X,max_Y)
	for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
		MAP[x][y] = new/datum/map_tile(x, y)
	var/lines = rand(2, 10)//Дальше определим количество многоугольников, определяющих чертеж станции
	var/hmborder = min(round(min(max_X, max_Y)/3), 8)//Половинчатое значение самой узкой границы, определяющее максимальный шаг при черчении
	for(var/line=1, line<=lines, line++)
		var/counter = line_frequency*max(max_X, max_Y)//Чем больше карта, тем больше требуется поворотов при черчении
		var/last_x = rand(1, max_X) //Определяем стартовое положение чертящей линии
		var/last_y = rand(1, max_Y)
		//Пока не кончится счетчик или не достигнется дальняя граница карты - продолжать черчение
		while(counter!=0 && !(sqrt(last_x*last_x+last_y*last_y)>hmborder && (abs(last_x-max_X)<3 || abs(last_y-max_Y)<3) )  )
			counter--
			var/old_x = last_x
			var/old_y = last_y
			last_x = rand(max(2, last_x-hmborder), min(max_X-1, last_x+hmborder))
			last_y = rand(max(2, last_y-hmborder), min(max_Y-1, last_y+hmborder))
			for(var/x=min(last_x, old_x), x<=max(last_x, old_x), x++)
				for(var/y=min(last_y, old_y), y<=max(last_y, old_y), y++)
					var/datum/map_tile/MT = MAP[x][y]
					MT.turf = "/floor"

proc/near_places(var/X, var/Y, var/range=1, var/mod="all")//Функция выводит список рядом находящихся тайлов карты, включая указанный
	var/list/datum/map_tile/LOCS = list()
	for(var/Xc=max(1, X-range), Xc<=min(max_X, X+range), Xc++)	for(var/Yc=max(1, Y-range), Yc<=min(max_Y, Y+range), Yc++)
		LOCS += MAP[Xc][Yc]
		if(findtext(mod, "plus"))//В данном режиме диагональные клетки не добавляются
			if(!((Xc==X && Yc!=Y) || (Xc!=X && Yc==Y)))
				LOCS -= MAP[Xc][Yc]
	if(findtext(mod, "around"))//В данном режиме центр не добавляется
		LOCS -= MAP[X][Y]
	return LOCS


proc/borders(var/datum/map_tile/MT) //Функция нахождения цельной зоны одних и тех же тайлов
	var/access_list[max_X][max_Y]
	access_list[MT.x][MT.y] = 1
	var/list/actual_places = list(MT)
	while(actual_places.len)
		for(var/datum/map_tile/LOC in actual_places)
			for(var/datum/map_tile/near_L in near_places(LOC.x, LOC.y))
				if(!(near_L in actual_places) && !access_list[near_L.x][near_L.y] && near_L.turf != "/space")
					access_list[near_L.x][near_L.y] = 1
					actual_places += near_L
			actual_places.Remove(LOC)

	var/list/border_map = list()

	for(var/x=1, x<=max_X, x++)	for(var/y=1, y<=max_Y, y++)
		if(access_list[x][y])	border_map += MAP[x][y]

	return border_map


/datum/area_list
	var/list/content = list()

	New(var/list/L)
		content = L

proc/hypotenuse(var/x1, var/y1, var/x2, var/y2)
	return sqrt(abs(x1-x2)*abs(x1-x2)+abs(y1-y2)*abs(y1-y2))//Теорема Пифагора, основанная на координатах

proc/CheckConnects()
	//Вернусь сюда после проработки зон
	var/list/areas = list()
	var/list/datum/map_tile/proc_tiles = list()
	for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
		var/datum/map_tile/MT = MAP[x][y]
		if(MT.turf != "/space")
			proc_tiles += MT
	while(proc_tiles.len)
		var/datum/map_tile/MT = pick(proc_tiles)
		var/list/area = borders(MT)//Будем заполнять зону по одной
		proc_tiles -= area
		areas += new/datum/area_list(area)

	while(areas.len>1)
		world.log << "has_few_zone!"
		var/datum/area_list/AL = pick(areas)//Берем одну из случайных зон
		//Составляем список обрабатываемых тайлов НЕ в этой зоне
		proc_tiles = list()
		var/list/near_tile[3]//Расстояние, обьект, ближайший обьект в зоне

		sleep(20)
		world.log << 1
		for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
			var/datum/map_tile/MT = MAP[x][y]
			if(MT.turf != "/space" && !(MT in AL.content))
				proc_tiles += MT
		sleep(20)
		world.log << 2
		for(var/datum/map_tile/MT in proc_tiles)
			for(var/datum/map_tile/ALO in AL.content)//Сверяется расстояние между каждым обьектом из обрабатываемой зоны и текущим
				if((ALO.x==MT.x || ALO.y==MT.y) && (!near_tile[2] || hypotenuse(ALO.x, ALO.y, MT.x, MT.y)<near_tile[1]))
					near_tile[1] = hypotenuse(ALO.x, ALO.y, MT.x, MT.y)
					near_tile[2] = MT
					near_tile[3] = ALO

		if(near_tile[2])//Если удалось найти путь по прямой
			var/datum/map_tile/MT = near_tile[2]//Соседний тайл не из нашей зоны
			var/datum/map_tile/ALO = near_tile[3]//Тайл из обрабатываемой зоны
			for(var/x=min(MT.x, ALO.x), x<=max(MT.x, ALO.x), x++)
				for(var/y=min(MT.y, ALO.y), y<=max(MT.y, ALO.y), y++)//Рисуем "прямоугольник"
					var/datum/map_tile/proc_tile = MAP[x][y]
					if(proc_tile != MT && proc_tile != ALO)
						proc_tile.turf = "/floor"
						AL.content += proc_tile
						proc_tiles -= proc_tile

		else //Иначе ищем хоть какой нибудь путь хотя бы по диагонали
			for(var/datum/map_tile/MT in proc_tiles)
				for(var/datum/map_tile/ALO in AL.content)//Сверяется расстояние между каждым обьектом из обрабатываемой зоны и текущим
					if(!near_tile[2] || hypotenuse(ALO.x, ALO.y, MT.x, MT.y)<near_tile[1])
						near_tile[1] = hypotenuse(ALO.x, ALO.y, MT.x, MT.y)
						near_tile[2] = MT
						near_tile[3] = ALO

			//И дальше прямым углом рисуем коридор
			var/datum/map_tile/MT = near_tile[2]//Соседний тайл не из нашей зоны
			var/datum/map_tile/ALO = near_tile[3]//Тайл из обрабатываемой зоны
			for(var/x=min(MT.x, ALO.x), x<=max(MT.x, ALO.x), x++)
				var/datum/map_tile/proc_tile = MAP[x][ALO.y]
				if(proc_tile != MT && proc_tile != ALO)
					proc_tile.turf = "/floor"
					AL.content += proc_tile
					proc_tiles -= proc_tile
			for(var/y=min(MT.y, ALO.y), y<=max(MT.y, ALO.y), y++)
				var/datum/map_tile/proc_tile = MAP[ALO.x][y]
				if(proc_tile != MT && proc_tile != ALO)
					proc_tile.turf = "/floor"
					AL.content += proc_tile
					proc_tiles -= proc_tile

		//Дальше обьединяем зону в одну
		for(var/datum/area_list/useless_AL in areas-AL)
			var/datum/map_tile/MT = near_tile[2]
			if(MT in useless_AL.content)
				AL.content += useless_AL.content
				areas -= useless_AL



proc/MakeRooms()
	//Для скорости чтения переводим всю карту в несколько взаимосависимых массивов переменных-координат
	var/list/proc_tiles = list()

	//Садим семена и учитываем все клетки НЕкосмоса
	for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
		var/datum/map_tile/MT = MAP[x][y]
		if(MT.turf != "/space")//И заодно избавимся от клеток космоса, чтобы их не обрабатывать в дальнейшем
			proc_tiles += MT
	var/seed_count = 28
	var/list/datum/room/rooms = list()
	for(var/datum/map_tile/MT in proc_tiles)
		if(seed_count && prob(seed_chance))
			seed_count--
			MT.area_options = "alpha=[rand(10, 240)]"//Не в игре из параметров тайла визуально меняется только альфа
			MT.turf = "/floor/seed"
			var/has_same = 0 //Ищем похожие параметры в списке комнат и при отсутствии соответствий - добавляем туда
			for(var/datum/room/R in rooms)
				var/datum/map_tile/R_tile = pick(R.tiles)
				if(R_tile.area_options == MT.area_options)
					has_same = 1
					break
			if(!has_same)
				rooms += new/datum/room(MT)
				proc_tiles -= MT
			else
				MT.area_options = ""

	//А дальше, собственно, алгоритм закрашивания постеночно от самой широкой стены
	//Как происходит распространение прямоугольников-комнат?
/*
1. Каждое семя-зона распространяется в большую сторону из числа тех, в которых не идёт столкновение с другой зоной, а так же со стенами
2. Дальше, когда возможность этого кончается, идет другой цикл:
3. Прокручивается каждая зона и выбирается та, у которой идет больший сдвиг
4. И так до тех пор, пока не закончатся свободные клетки



*/
//Вполне возможно, что proc_tiles показывает даже космос
	var/has_free_dir = 1 //На основе данной переменной будет выбираться один из двух циклов
	while(proc_tiles.len)//Пока есть свободные клетки

		if(has_free_dir)
			has_free_dir = 0
			for(var/datum/room/proc_room in rooms) //Идет обработка каждой из зон по очереди для прорисовки в большем СВОБОДНОМ направлении
				var/future_count_west=0//Просчитываем потенциальное количество добавленных клеток при выбранном направлении
				var/future_count_east=0
				var/future_count_north=0
				var/future_count_south=0

				var/north_wall
				var/south_wall
				var/east_wall
				var/west_wall

				//Условия неправильные. Но пока продолжну писать для понимания
				for(var/datum/map_tile/MT in proc_room.tiles)//Просчитывается каждая клетка взятой зоны
					if(!north_wall && MT.y<max_Y && MAP[MT.x][MT.y+1] in proc_tiles)
						//Если клетка выше свободна - это учитывается счетчиком большей стороны
						future_count_north++
					else if(MT.y==max_Y || !(MAP[MT.x][MT.y+1] in proc_room.tiles) && !(MAP[MT.x][MT.y+1] in proc_tiles))
						//Учитывая, что это первый цикл: Если это граница или там препятствие, то направление не обрабатывается
						north_wall = 1
						future_count_north = 0//В необрабатываемом направлении счетчик должен быть равен нулю
						break
					if(!south_wall && MT.y>1 && MAP[MT.x][MT.y-1] in proc_tiles)
						future_count_south++
					else if(MT.y==1 || !(MAP[MT.x][MT.y-1] in proc_room.tiles) && !(MAP[MT.x][MT.y-1] in proc_tiles))
						south_wall = 1
						future_count_south = 0
						break
					if(!east_wall && MT.x<max_X && MAP[MT.x+1][MT.y] in proc_tiles)
						future_count_east++
					else if(MT.x==max_X || !(MAP[MT.x+1][MT.y] in proc_room.tiles) && !(MAP[MT.x+1][MT.y] in proc_tiles))
						east_wall = 1
						future_count_east = 0
						break
					if(!west_wall && MT.x>1 && MAP[MT.x-1][MT.y] in proc_tiles)
						future_count_west++
					else if(MT.x==1 || !(MAP[MT.x-1][MT.y] in proc_room.tiles) && !(MAP[MT.x-1][MT.y] in proc_tiles))
						west_wall = 1
						future_count_west = 0
						break

				//А потом это направление прорисовывается на один слой
				var/max_count = max(future_count_west, future_count_east, future_count_north, future_count_south)
				if(max_count)	for(var/datum/map_tile/MT in proc_room.tiles)
					if(max_count==future_count_north)
						if(MT.y<max_Y && MAP[MT.x][MT.y+1] in proc_tiles)
							var/datum/map_tile/new_proc_tile = MAP[MT.x][MT.y+1]
							new_proc_tile.area_options = MT.area_options
							proc_tiles -= new_proc_tile
							proc_room.tiles += new_proc_tile
					if(max_count==future_count_south)
						if(MT.y>1	  && MAP[MT.x][MT.y-1] in proc_tiles)
							var/datum/map_tile/new_proc_tile = MAP[MT.x][MT.y-1]
							new_proc_tile.area_options = MT.area_options
							proc_tiles -= new_proc_tile
							proc_room.tiles += new_proc_tile
					if(max_count==future_count_east)
						if(MT.x<max_X && MAP[MT.x+1][MT.y] in proc_tiles)
							var/datum/map_tile/new_proc_tile = MAP[MT.x+1][MT.y]
							new_proc_tile.area_options = MT.area_options
							proc_tiles -= new_proc_tile
							proc_room.tiles += new_proc_tile
					if(max_count==future_count_west)
						if(MT.x>1 	  && MAP[MT.x-1][MT.y] in proc_tiles)
							var/datum/map_tile/new_proc_tile = MAP[MT.x-1][MT.y]
							new_proc_tile.area_options = MT.area_options
							proc_tiles -= new_proc_tile
							proc_room.tiles += new_proc_tile
					has_free_dir = 1//Если какая нибудь из итераций будет видеть свободное направление - первый цикл продолжается


		else//Если свободных направлений нет - второй цикл
			var/list/max_count_room[3]//В первой ячейке хранится число, а во второй ссылка на сам датум зоны, в третьей - направление прорисовки
			for(var/datum/room/proc_room in rooms)
				var/future_count_west=0//Просчитываем потенциальное количество добавленных клеток при выбранном направлении
				var/future_count_east=0
				var/future_count_north=0
				var/future_count_south=0

				for(var/datum/map_tile/MT in proc_room.tiles)//Просчитывается каждая клетка взятой зоны
					if(MT.y<max_Y && MAP[MT.x][MT.y+1] in proc_tiles)
						future_count_north++
					if(MT.y>1 && MAP[MT.x][MT.y-1] in proc_tiles)
						future_count_south++
					if(MT.x<max_X && MAP[MT.x+1][MT.y] in proc_tiles)
						future_count_east++
					if(MT.x>1 && MAP[MT.x-1][MT.y] in proc_tiles)
						future_count_west++

				var/max_count = max(future_count_west, future_count_east, future_count_north, future_count_south)
				if(max_count > max_count_room[1])
					max_count_room[1] = max_count
					max_count_room[2] = proc_room
					if(max_count == future_count_west)
						max_count_room[3] = "w"
					if(max_count == future_count_east)
						max_count_room[3] = "e"
					if(max_count == future_count_north)
						max_count_room[3] = "n"
					if(max_count == future_count_south)
						max_count_room[3] = "s"

			//Дальше идет прорисовка данной комнаты на один слой
			var/datum/room/big_room = max_count_room[2]
			if(max_count_room[2])	for(var/datum/map_tile/MT in big_room.tiles)
				if(max_count_room[3] == "n")
					if(MT.y<max_Y && MAP[MT.x][MT.y+1] in proc_tiles)
						var/datum/map_tile/new_proc_tile = MAP[MT.x][MT.y+1]
						new_proc_tile.area_options = MT.area_options
						proc_tiles -= new_proc_tile
						big_room.tiles += new_proc_tile
				if(max_count_room[3] == "s")
					if(MT.y>1 && MAP[MT.x][MT.y-1] in proc_tiles)
						var/datum/map_tile/new_proc_tile = MAP[MT.x][MT.y-1]
						new_proc_tile.area_options = MT.area_options
						proc_tiles -= new_proc_tile
						big_room.tiles += new_proc_tile
				if(max_count_room[3] == "e")
					if(MT.x<max_X && MAP[MT.x+1][MT.y] in proc_tiles)
						var/datum/map_tile/new_proc_tile = MAP[MT.x+1][MT.y]
						new_proc_tile.area_options = MT.area_options
						proc_tiles -= new_proc_tile
						big_room.tiles += new_proc_tile
				if(max_count_room[3] == "w")
					if(MT.x>1 	  && MAP[MT.x-1][MT.y] in proc_tiles)
						var/datum/map_tile/new_proc_tile = MAP[MT.x-1][MT.y]
						new_proc_tile.area_options = MT.area_options
						proc_tiles -= new_proc_tile
						big_room.tiles += new_proc_tile


proc/MakeOutsideWalls()
	var/list/datum/map_tile/proc_tiles = list()
	for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
		var/datum/map_tile/MT = MAP[x][y]
		if(MT.turf == "/space")//И заодно избавимся от клеток космоса, чтобы их не обрабатывать в дальнейшем
			for(var/datum/map_tile/near_tile in near_places(MT.x, MT.y, mod="all-around"))
				if(near_tile.turf != "/space")
					proc_tiles += MT
					break
	for(var/datum/map_tile/MT in proc_tiles)
		var/has_plus_wall = 0 //1 - есть стена, 8 - есть окно
		var/has_plus_floor = 0
		for(var/datum/map_tile/near_tile in near_places(MT.x, MT.y, mod="plus-around"))
			if(findtext(near_tile.turf, "/floor"))	has_plus_floor = 1
			if(near_tile.turf == "/wall")	has_plus_wall = 1
			if(near_tile.turf != "/window")	has_plus_wall = 8
		MT.turf = "/wall"
		if(prob(5*has_plus_wall*has_plus_floor))
			MT.turf = "/window"


/datum/list_data
	var/char
	var/mapline

	New(var/m)
		mapline = m

proc/NewMap()
	max_X = rand(10, 20)
	max_Y = rand(10, 20)
	GenerateMap()//Этап генерации турфов
	CheckConnects()//Этап соединения всех турфов в единую картину
	MakeRooms()//Этап деления на зоны
	MakeOutsideWalls()//Рисуются стены вокруг

	var/list/datum/list_data/map_lines = list()
	var/count=96

	for(var/y=1, y<=max_Y, y++)	for(var/x=1, x<=max_X, x++)
		var/datum/map_tile/MT = MAP[x][y]
		var/datum/list_data/LD = new/datum/list_data(MT.mapline())
		var/has_same = 0
		for(var/datum/list_data/LDG in map_lines)
			if(LDG.mapline == LD.mapline)
				MT.symbol = ascii2text(LDG.char)
				has_same = 1
				break
		if(!has_same)
			count++
			switch(count)
				if(123) count = 65
			LD.char = count
			map_lines += LD
			MT.symbol = ascii2text(count)
	var/map_data
	for(var/datum/list_data/LD in map_lines)
		map_data += "\"[ascii2text(LD.char)]\" [LD.mapline]"
	map_data += "\n(1,1,1) = {\"\n"


	for(var/y=max_Y, y>=1, y--)
		for(var/x=1, x<=max_X, x++)
			var/datum/map_tile/MT = MAP[x][y]
			for(var/datum/list_data/LDG in map_lines)
				if(MT.mapline() == LDG.mapline)
					map_data += MT.symbol
					break
		map_data += "\n"
	map_data += "\"}"
	//world.log << map_data

	fdel("maps/map.dmm")
	text2file("[map_data]", "maps/map.dmm")


/world/New()
	..()
	NewMap()

