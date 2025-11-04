proc/save_to_log(var/text)
	text2file(text, "total_log.txt")

/mob/proc/load_log()
	src << file2text("total_log.txt")

proc/clear_log()
	if(alert("Вы уверены, что хотите стереть всю историю сообщений?",,"Да","Нет")=="Да")
		del file("total_log.txt")

/client/proc/create_msg_from_player(var/text)
	return "Игрок [key] написал: \"[text]\""

/mob/verb/Say(T as text)
	world << client.create_msg_from_player(T)
	save_to_log(client.create_msg_from_player(T))