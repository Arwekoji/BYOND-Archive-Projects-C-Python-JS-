#define TINY "tiny"
#define SMALL "small"
#define MEDIUM "medium"
#define LARGE "large"
#define GIANT "giant"

#define USUAL "Обычный"
#define UNUSUAL "<font color=green>Необычный</font>"
#define RARE "<font color=yellow>Редкий</font>"
#define VERYRARE "<font color=orange>Очень редкий</font>"
#define LEGENDARY "<font color=red>Легендарный</font>"
#define ARTIFACT "<font color=purple>Артефакт</font>"


/datum/inventory_object
	var name = ""
	var desc = ""
	var weight = 0
	var cost = "???"
	var rareness = USUAL

	proc
		EditName(new_name as text)
			name = new_name
		EditDesc(new_desc as text)
			desc = new_desc
		EditWeight(new_weight as num)
			weight = new_weight
		EditCost(new_cost as text)
			cost = new_cost
		EditRareness(new_rareness in list("Usual", "Unusual", "Rare", "Very Rare", "Legendary", "Artifact"))
			switch(new_rareness)
				if("Usual")		rareness = 0
				if("Unusual")	rareness = 1
				if("Rare")		rareness = 2
				if("Very Rare")	rareness = 3
				if("Legendary")	rareness = 4
				if("Artifact")	rareness = 5

proc/Button(tag="0", desc, ID)
	return {"<a href='?src=\ref[src];inventory=[tag][ID==null?"":";ID=[ID]"]'>[desc]</a>"}



proc/fix_html(t as text)
	return t

mob
	var STR = 10
	var DEX = 10
	var CON = 10
	var INT = 10
	var WIS = 10
	var CHA = 10

	var speed = 30
	var size = MEDIUM

	var/list/inventory = list()

	proc/InventoryList()
		var/HTML = ""
		for(var/i in 1 to inventory.len)
			var/datum/inventory_object/IO = inventory[i]
			HTML += "<tr><td>[IO.name][Button("change_name", "(E)", i)]</td><td>[IO.desc][Button("change_desc", "(E)", i)]</td><td>[IO.weight] ф[Button("change_weight", "(E)", i)]</td><td>[IO.cost][Button("change_cost", "(E)", i)]</td><td>[IO.rareness][Button("change_rareness", "(>>)", i)]</td><td>[Button("del_item", "\[-\]", i)]</td></tr>"
		return HTML

	verb/AddItem()
		var/datum/inventory_object/IO = new/datum/inventory_object
		inventory += IO
		ShowInventory()


	proc/MaxWeight()
		switch(size)
			if(TINY)			return STR*5/2
			if(SMALL,MEDIUM)	return STR*5
			if(LARGE)			return STR*5*2
			if(GIANT)			return STR*5*4

	proc/CurrentWeightStatus(var/request)
		var/current_weight = 0
		for(var/datum/inventory_object/IO in inventory)
			current_weight += IO.weight
		if(request=="encumbrance")
			if(current_weight > MaxWeight()*6)			return " <font color=purple>(ПЕРЕГРУЗКА, помеха на броски STR|DEX|CON)</font>"
			else if(current_weight > MaxWeight()*3)		return " <font color=red>(Волочение, помеха на броски STR|DEX|CON)</font>"
			else if(current_weight > MaxWeight()*2)		return " <font color=orange>(Сильно нагружен, помеха на броски STR|DEX|CON)</font>"
			else if(current_weight > MaxWeight())		return " <font color=yellow>(Нагружен)</font>"
			else										return ""
		if(request=="speed")
			if(current_weight > MaxWeight()*6)			return 0
			else if(current_weight > MaxWeight()*3)		return 5
			else if(current_weight > MaxWeight())		return speed-10
			else										return speed

		else
			if(current_weight > MaxWeight()*6)			return " <font color=purple>[current_weight]</font>"
			else if(current_weight > MaxWeight()*3)		return " <font color=red>[current_weight]</font>"
			else if(current_weight > MaxWeight()*2)		return " <font color=orange>[current_weight]</font>"
			else if(current_weight > MaxWeight())		return " <font color=yellow>[current_weight]</font>"
			else										return current_weight


	verb/ShowInventory()
		var/cell_settings1 = "width=50 align=left"
		var/cell_settings2 = "width=100 align=left"
		var/interface_HTML = {"<html>
<head>
<style>
	<meta charset="utf-8">
</style>
</head>

<body>
<h1>[name]</h1><br>

<table border=2><tr>
<th>СИЛ=</th><th [cell_settings1]>[STR][Button("rename_STR", "(E)")] </th><th> ЛОВ=</th><th [cell_settings1]>[DEX][Button("rename_DEX", "(E)")] </th><th> ВЫН=</th><th [cell_settings1]>[CON][Button("rename_CON", "(E)")] </th><th> ИНТ=</th><th [cell_settings1]>[INT][Button("rename_INT", "(E)")] </th><th>МДР=</th><th [cell_settings1]>[WIS][Button("rename_WIS", "(E)")]</th><th> ХАР=</th><th [cell_settings1]>[CHA][Button("rename_CHA", "(E)")]</th>
</tr></table>

<table border=2><tr>
<th>Размер: </th><th [cell_settings2]>[size][Button("change_size", "(>>)")] </th><th>Базовая Скорость: </th><th [cell_settings2]>[speed] футов[Button("rename_speed", "(E)")] </th>
</tr></table>

<br>

<table border=2><tr>
<th>[CurrentWeightStatus()] из [MaxWeight()]/<font color=yellow>[MaxWeight()*2]</font>/<font color=orange>[MaxWeight()*3]</font>/<font color=red>[MaxWeight()*6]</font> фунтов[CurrentWeightStatus("encumbrance")]</th><th width=100 align=right>Скорость: </th><th width=50>[CurrentWeightStatus("speed")] фт</th>
</tr></table>

<table border=2>
<tr><th>Название</th><th>Описание</th><th>Вес</th><th>Цена</th><th>Редкость</th></tr>
[InventoryList()]
</table>

<table border=2><tr>
<th>[Button("add", "Добавить новый предмет")]</th>
</tr></table>

</body>
		</html>"}



		usr << browse(fix_html(interface_HTML), "window=welcome;size=950x450")


	proc/rename(target)
		var new_name = input("", "Введите новое значение.")
		switch(target)
			if("STR")	STR = text2num(new_name)
			if("DEX")	DEX = text2num(new_name)
			if("CON")	CON = text2num(new_name)
			if("INT")	INT = text2num(new_name)
			if("WIS")	WIS = text2num(new_name)
			if("CHA")	CHA = text2num(new_name)

			if("speed")	speed = text2num(new_name)

		ShowInventory()

	proc/ChangeSize()
		switch(size)
			if(TINY)	size = SMALL
			if(SMALL)	size = MEDIUM
			if(MEDIUM)	size = LARGE
			if(LARGE)	size = GIANT
			if(GIANT)	size = TINY

		ShowInventory()

/client/Topic(href, href_list[])
	switch(href_list["inventory"])
		if("add")
			mob.AddItem()
		if("rename_STR")
			mob.rename("STR")
		if("rename_DEX")
			mob.rename("DEX")
		if("rename_CON")
			mob.rename("CON")
		if("rename_INT")
			mob.rename("INT")
		if("rename_WIS")
			mob.rename("WIS")
		if("rename_CHA")
			mob.rename("CHA")
		if("rename_speed")
			mob.rename("speed")
		if("change_size")
			mob.ChangeSize()
		if("change_name")
			var/itemID = text2num(href_list["ID"])
			var/datum/inventory_object/IO = mob.inventory[itemID]
			IO.name = input("", "Введите новое значение.")
			mob.ShowInventory()
		if("change_desc")
			var/itemID = text2num(href_list["ID"])
			var/datum/inventory_object/IO = mob.inventory[itemID]
			IO.desc = input("", "Введите новое значение.")
			mob.ShowInventory()
		if("change_weight")
			var/itemID = text2num(href_list["ID"])
			var/datum/inventory_object/IO = mob.inventory[itemID]
			IO.weight = text2num(input("", "Введите новое значение.", "0"))
			if(IO.weight=="")	 IO.weight=0
			mob.ShowInventory()
		if("change_cost")
			var/itemID = text2num(href_list["ID"])
			var/datum/inventory_object/IO = mob.inventory[itemID]
			IO.cost = input("", "Введите новое значение.", "0 зм")
			mob.ShowInventory()
		if("change_rareness")
			var/itemID = text2num(href_list["ID"])
			var/datum/inventory_object/IO = mob.inventory[itemID]
			switch(IO.rareness)
				if(USUAL)		IO.rareness = UNUSUAL
				if(UNUSUAL)		IO.rareness = RARE
				if(RARE)		IO.rareness = VERYRARE
				if(VERYRARE)	IO.rareness = LEGENDARY
				if(LEGENDARY)	IO.rareness = ARTIFACT
				if(ARTIFACT)	IO.rareness = USUAL
			mob.ShowInventory()
		else ..()
