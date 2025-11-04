/obj/room
	name = "Пространство (Коридор или комната) в подземелье, которое заполняется сокровищами"

	var/nest
	var/list/treasure = list()
	var/level = 1

	var/list/monsters = list()
	var/datum/treasure/treasure


	New()
		..()
		level = z
		treasure = new/datum/treasure


	proc/monsterSpawn()
		var/defaultMonstersByType/bestiary = new/datum/defaultMonstersByType

		if(roll("1d6") <= 2) //Монстр есть
			var/monster_difficulcy = roll("1d6")//Предварительная оценка сложности моба
			var/monster_type

			switch(level)
				if(1)
					switch(monster_difficulcy)
						if(1,2)			monster_type = pick(bestiary.difficult1)
						if(3,4)			monster_type = pick(bestiary.difficult2)
						if(5)			monster_type = pick(bestiary.difficult3)
						if(6)			monster_type = pick(bestiary.difficult4)
				if(2)
					switch(monster_difficulcy)
						if(1)			monster_type = pick(bestiary.difficult1)
						if(2)			monster_type = pick(bestiary.difficult2)
						if(3,4)			monster_type = pick(bestiary.difficult3)
						if(5)			monster_type = pick(bestiary.difficult4)
						if(6)			monster_type = pick(bestiary.difficult5)
				if(3)
					switch(monster_difficulcy)
						if(1)			monster_type = pick(bestiary.difficult2)
						if(2)			monster_type = pick(bestiary.difficult3)
						if(3,4)			monster_type = pick(bestiary.difficult4)
						if(5)			monster_type = pick(bestiary.difficult5)
						if(6)			monster_type = pick(bestiary.difficult6)
				if(4,5)
					switch(monster_difficulcy)
						if(1)			monster_type = pick(bestiary.difficult3)
						if(2,3)			monster_type = pick(bestiary.difficult4)
						if(4,5)			monster_type = pick(bestiary.difficult5)
						if(6)			monster_type = pick(bestiary.difficult6)
				if(6,7)
					switch(monster_difficulcy)
						if(1)			monster_type = pick(bestiary.difficult4)
						if(2 to 4)		monster_type = pick(bestiary.difficult5)
						if(5,6)			monster_type = pick(bestiary.difficult6)
				if(8,9)
					switch(monster_difficulcy)
						if(1,2)			monster_type = pick(bestiary.difficult5)
						if(3 to 6)		monster_type = pick(bestiary.difficult6)
				if(10 to 12)
					switch(monster_difficulcy)
						if(1)			monster_type = pick(bestiary.difficult5)
						if(2 to 6)		monster_type = pick(bestiary.difficult6)
				if(13 to 255)
					monster_type = pick(bestiary.difficult6)


			var/mob/first_monster = new monster_type
			monsters.Add(first_monster)
			nest = prob(first_monster.nestspawn)



	proc/treasureSpawn()
		if(roll("1d6") <= (monsters.length ? 3 : 1))//Если есть монстры, то сокровища спавнятся с шансом в 50%, иначе в 1/6
			var/list/jewel_probs = list(5,10,10,20,20,30,30,40,40,50)
			var/list/magic_probs = list(5,5,5,10,10,15,15,20,20,25,25,25,30)
			var/list/silver_by_level = list(100,100,100,1000,1000,2000,2000,5000,5000,5000,5000,5000,10000)
			var/list/gold_by_level = list(10,100,100,200,200,500,500,1000,1000,2000,2000,2000,50000)


			treasure.addSilver(roll(  (level==2||level==3)? "1d10": "1d6"  ) * silver_by_level[min(level, silver_by_level.length)])


			treasure.addGold(roll("1d6")*gold_by_level[min(level, gold_by_level.length)])

			if(prob(magic_probs[min(level, magic_probs.length)]))
				treasure.artifacts 		+= anymagic()

			for(var/gem_count in 1 to roll( (level>7) ? "1d10": "1d6"))
				if(prob(prob(jewel_probs[min(level, jewel_probs.length)])))
					treasure.addGem()

			for(var/jewel_count in 1 to roll( (level>7) ? "1d10": "1d6"))
				if(prob(prob(jewel_probs[min(level, jewel_probs.length)])))
					treasure.addJewel()

