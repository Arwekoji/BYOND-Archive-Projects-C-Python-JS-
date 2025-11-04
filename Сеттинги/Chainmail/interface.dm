/client/New()
	usr << browse_rsc('main_background.jpg', "main_background.jpg")
	usr << browse_rsc(new/icon('icons/interface.dmi', "character_add"), 	"character1.jpg")
	usr << browse_rsc(new/icon('icons/interface.dmi', "space"), 			"character2.jpg")
	usr << browse_rsc(new/icon('icons/interface.dmi', "character_rip"), 	"character3.jpg")


	//Во все видимые и невидимые блоки интерфейса прогружается код
	usr << output(file2text("html/charsetup.html"), "browserchar")
	update_main_menu()
	..()

/mob/Login()
	//usr << browse_rsc(new/icon('icons/interface.dmi', "space"), "test.jpg")
	//usr << browse({"<img src="character2.jpg">"})

	//usr << output(file2text("html/Gurps_tab_1.html"), "Setup_browser_char")

	..()
	usr << output(file2text("html/charsetup.html"), "browserchar")
	if(client)	client.update_main_menu()

/mob/New()
   ..()

/client/proc/character_name(var/num)
	if(num > characters.len)	return "Empty"
	var/datum/preferences/P = characters[num]
	if(!P.Appearance.name)		return "Empty"
	return P.Appearance.name

/client/proc/html_code_encrypte(var/html_code, var/mode="main_menu")
	html_code = replacetext(html_code, "\[src\]", src)
	switch(mode)
		if("main_menu")
			html_code = replacetext(html_code, "\[cb1_color\]", ((characters.len>=1) ? ((actual_preferences==characters[1])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cb2_color\]", ((characters.len>=2) ? ((actual_preferences==characters[2])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cb3_color\]", ((characters.len>=3) ? ((actual_preferences==characters[3])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cb4_color\]", ((characters.len>=4) ? ((actual_preferences==characters[4])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cb5_color\]", ((characters.len>=5) ? ((actual_preferences==characters[5])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cb6_color\]", ((characters.len>=6) ? ((actual_preferences==characters[6])?"#DD8300":"#FFA500") : "#666666"))
			html_code = replacetext(html_code, "\[cbh1_color\]", ((characters.len>=1) ? ((actual_preferences==characters[1])?"#DD4125":"#FF6347") : "#666666"))
			html_code = replacetext(html_code, "\[cbh2_color\]", ((characters.len>=2) ? ((actual_preferences==characters[2])?"#DD4125":"#FF6347") : "#666666"))
			html_code = replacetext(html_code, "\[cbh3_color\]", ((characters.len>=3) ? ((actual_preferences==characters[3])?"#DD4125":"#FF6347") : "#666666"))
			html_code = replacetext(html_code, "\[cbh4_color\]", ((characters.len>=4) ? ((actual_preferences==characters[4])?"#DD4125":"#FF6347") : "#666666"))
			html_code = replacetext(html_code, "\[cbh5_color\]", ((characters.len>=5) ? ((actual_preferences==characters[5])?"#DD4125":"#FF6347") : "#666666"))
			html_code = replacetext(html_code, "\[cbh6_color\]", ((characters.len>=6) ? ((actual_preferences==characters[6])?"#DD4125":"#FF6347") : "#666666"))


			html_code = replacetext(html_code, "\[eb_color\]",   ((actual_preferences!=null) ? "#FFA500" : "#666666"))
			html_code = replacetext(html_code, "\[ebh_color\]",  ((actual_preferences!=null) ? "#FF6347" : "#666666"))
			html_code = replacetext(html_code, "\[db_color\]",   ((actual_preferences!=null) ? "#FFA500" : "#666666"))
			html_code = replacetext(html_code, "\[dbh_color\]",  ((actual_preferences!=null) ? "#FF6347" : "#666666"))
			html_code = replacetext(html_code, "\[ncb_color\]",  ((characters.len<6) ? "#FFA500" : "#666666"))
			html_code = replacetext(html_code, "\[ncbh_color\]", ((characters.len<6) ? "#FF6347" : "#666666"))


			html_code = replacetext(html_code, "\[char1_name\]", character_name(1))
			html_code = replacetext(html_code, "\[char2_name\]", character_name(2))
			html_code = replacetext(html_code, "\[char3_name\]", character_name(3))
			html_code = replacetext(html_code, "\[char4_name\]", character_name(4))
			html_code = replacetext(html_code, "\[char5_name\]", character_name(5))
			html_code = replacetext(html_code, "\[char6_name\]", character_name(6))

	return html_code


/client/proc/update_main_menu()
	usr << output(html_code_encrypte(file2text("html/main_menu.html")), "mainmenu_browser")

/client/proc/update_setup()
	usr << output(html_code_encrypte(file2text("html/Gurps_tab_1.html")), "setup_browser_char1")
	usr << output(html_code_encrypte(file2text("html/Gurps_tab_2.html")), "setup_browser_char2")
	usr << output(html_code_encrypte(file2text("html/Gurps_tab_3.html")), "setup_browser_char3")





/client/verb/save_and_show_menu()
	set name = "saveandshowmainmenu"
	set hidden = 1
	actual_preferences.save_preferences()
	winset(usr, null, "main_window.main_child.left=subwindow_mainmenu")
	update_main_menu()


/client/Topic(href, href_list[])
	switch(href_list["catalog"])
		if("strength")
			if(href_list["action"]=="remove")
				label1
			else
				label2



		if("dexterity")
			if(href_list["action"]=="remove")
				label1
			else
				label2


		if("intellegency")
			if(href_list["action"]=="remove")
				label1
			else
				label2



		if("health")
			if(href_list["action"]=="remove")
				label1
			else
				label2



		if("will")
			if(href_list["action"]=="remove")
				label1
			else
				label2


		if("fear")
			if(href_list["action"]=="remove")
				label1
			else
				label2




		if("speed")
			if(href_list["action"]=="remove")
				label1
			else
				label2



		if("move")
			if(href_list["action"]=="remove")
				label1
			else
				label2


		if("dodge")
			if(href_list["action"]=="remove")
				label1
			else
				label2




		if("weight")
			if(href_list["action"]=="remove")
				label1
			else
				label2




		if("hear")
			if(href_list["action"]=="remove")
				label1
			else
				label2



		if("vision")
			if(href_list["action"]=="remove")
				label1
			else
				label2




		if("gender")
			switch(href_list["action"])
				if("male")
					label1
				if("female")
					label2
				if("neutral")
					label3



		if("bodyweight")
			switch(href_list["action"])
				if("hudoy")
					label1
				if("med")
					label2
				if("fat")
					label3
				if("VFat")
					label4
				if("VVFat")
					label5



		if("bodytall")
			switch(href_list["action"])
				if("vshrt")
					label1
				if("shrt")
					label2
				if("med")
					label3
				if("tall")
					label4
				if("vtal")
					label5




		if("age")
			switch(href_list["action"])
				if("baby")
					label1
				if("child")
					label2
				if("mature")
					label3
				if("old")
					label4
				if("vold")
					label5


		if("place")
			switch(href_list["action"])
				if("planet")
					label1
				if("country")
					label2
				if("locality")
					label3




		if("appearence")
			switch(href_list["action"])
				if("furcolor")
					label1
				if("manecolor")
					label2
				if("manestyle")
					label3
				if("tailcolor")
					label4
				if("tailstyle")
					label5
				if("cutie")
					label6




		if("scars")
			switch(href_list["action"])
				if("sc1")
					label1
				if("sc2")
					label2
				if("newscr")
					label3


		if("tattoo")
			switch(href_list["action"])
				if("T1")
					label1
				if("T2")
					label2
				if("T3")
					label3
				if("T4")
					label4
				if("T5")
					label5
				if("Tnew")
					label6

		if("bodyweightw")
			switch(href_list["action"])
				if("hudoy")
					label1
				if("med")
					label2
				if("fat")
					label3
				if("VFat")
					label4
				if("VVFat")
					label5

		if("char")
			if(characters[text2num(href_list["action"])])
				actual_preferences = characters[text2num(href_list["action"])]
				update_main_menu()

		if("menu")
			switch(href_list["action"])
				if("start")
					if(actual_preferences)
						winset(usr, null, "main_window.main_child.left=subwindow_map")
						winshow(usr, "main_window.main_child", 1)
						play_by_character()
				if("new_char")
					if(characters.len < 6)	MakeNewCharacter()
				if("options")
					world.log << "Меню опций пока нет!"
				if("exit")
					world.log << "Кнопка выхода не работает!"


/* type="text/css"


 		   /*-moz-background-size: 100%;  Firefox 3.6+ */
 		   /*-webkit-background-size: 100%;  Safari 3.1+ и Chrome 4.0+ */
 		   /*-o-background-size: 100%;  Opera 9.6+ */
 		   /*background-size: 100%;  Современные браузеры */


*/


//<tr><td>Благодарности</td></tr>



//Please use mob or src (not usr) in these procs. This way they can be called in the same fashion as procs.
/*/client/verb/wiki()
	set name = "wiki"
	set desc = "Visit the wiki."
	set hidden = 1
	if( config.wikiurl )
		if(alert("This will open the wiki in your browser. Are you sure?",,"Yes","No")=="No")
			return
		src << link(config.wikiurl)
	else
		src << "\red The wiki URL is not set in the server configuration."
	return

/client/verb/github()//Не забыть про чейнжлог
	set name = "github"
	set desc = "Visit the our github repository."
	set hidden = 1
	if( config.githuburl )
		if(alert("This will open the github in your browser. Are you sure?",,"Yes","No")=="Yes")
			src << link(config.githuburl)
	else
		src << "\red The github URL is not set in the server configuration."
	return

var/list/bagreports = list()

/client/verb/changes()
	set name = "Changelog"
	set category = "OOC"
	set hidden = 1
	getFiles(
		'html/postcardsmall.jpg',
		'html/somerights20.png',
		'html/88x31.png',
		'html/bug-minus.png',
		'html/cross-circle.png',
		'html/hard-hat-exclamation.png',
		'html/image-minus.png',
		'html/image-plus.png',
		'html/music-minus.png',
		'html/music-plus.png',
		'html/tick-circle.png',
		'html/wrench-screwdriver.png',
		'html/spell-check.png',
		'html/burn-exclamation.png',
		'html/chevron.png',
		'html/chevron-expand.png',
		'html/changelog.css',
		'html/changelog.js',
		'html/changelog.html'
		)
	src << browse('html/changelog.html', "window=changes;size=675x650")
	if(prefs.lastchangelog != changelog_hash)
		prefs.lastchangelog = changelog_hash
		prefs.save_preferences()
		winset(src, "rpane.changelog", "background-color=none;font-style=;")

/client/verb/fast_bug_report()//Не забыть про чейнжлог
	set name = "fast_bug_report"
	set desc = "You can read and write here about actual errors."
	set hidden = 1
	var/dat = "<html><body>"
	for(var/message in bagreports)
		if(message)
			dat += message
			if(check_rights(R_ADMIN, 0) || findtext(message, key))
				dat += " - <a href='?src=\ref[src];bugreport=remove;msg=[bagreports.Find(message)]'> Remove</a>"
			dat += "<br><br>"
	dat += "<a href='?src=\ref[src];bugreport=add'><b>\[Add Report\]</a></b><br>"
	dat += "</body></html>"
	usr << browse(dat, "window=bugreport;size=300x400")

/world/New()
	..()
	var/file = file2text("data/bagreport.txt")
	bagreports = splittext(file, "\n")


/world/Del()
	fdel("data/bagreport.txt")
	for(var/message in bagreports)
		if(message)	text2file("[message]\n","data/bagreport.txt")
	..()



/client/var/language = "eng"
/client/proc/show_motd(var/source = "welcome_eng")
	var/label_lang 		= (language == "ru") ? "Язык" 			: "Language"
	var/label_home 		= (language == "ru") ? "Главная" 		: "Home"
	var/label_changelog = (language == "ru") ? "Обновления" 	: "Changelog"
	var/label_rules 	= (language == "ru") ? "Правила" 		: "Rules"
	var/label_stories 	= (language == "ru") ? "Истории" 		: "History"
	var/label_wiki 		= (language == "ru") ? "Вики" 			: "Wiki"
	var/label_admin 	= (language == "ru") ? "Администрация" : "Administration"
	var/label_credits 	= (language == "ru") ? "Благодарности" : "Credits"
	var/label_donut 	= (language == "ru") ? "Донат" : "Donut"


	var/dat = {"
<html>
<head>
<title>[source]</title>
<meta charset="windows-1251">
<script>
	function page_home() 		{location.href='?_src_=welcome;motd=welcome_[language]';}
	function page_changelog() 	{location.href='?_src_=welcome;motd=changelog_[language]';}
	function page_rules() 		{location.href='?_src_=welcome;motd=rules_[language]';}
	function page_credits() 	{location.href='?_src_=welcome;motd=credits_[language]';}
	function page_stories()		{location.href='?_src_=welcome;motd=stories';}
	function page_wiki() 		{location.href='?_src_=welcome;motd=wiki';}
	function page_admin() 		{location.href='?_src_=welcome;motd=admins;';}
	function page_donut() 		{location.href='?_src_=welcome;motd=donut;';}

</script>
 </head>


<body>
<table><tr>
<td width = 80><input type="button" value="[label_home]" id="button1_home" onclick="page_home()">				</td>
<td width = 40>																									</td>
<td><input type="button" value="[label_changelog]" 		id="button2_changelog" onclick="page_changelog()">		</td>
<td><input type="button" value="[label_rules]" 			id="button3_rules" onclick="page_rules()">				</td>
<td><input type="button" value="[label_stories]" 		id="button4_stories" onclick="page_stories()">			</td>
<td><input type="button" value="[label_wiki]" 			id="button5_wiki" onclick="page_wiki()">				</td>
<td><input type="button" value="[label_admin]" 			id="button6_admin" onclick="page_admin()">				</td>
<td><input type="button" value="[label_donut]" 			id="button6_admin" onclick="page_donut()">				</td>
<td align="right"><input type="button" value="[label_credits]" id="button7_credits" onclick="page_credits()">	</td>
</tr><tr>
<td>[label_lang]: 															</td>
<td><a href='?_src_=welcome;motd=switch_lang;old=[source]'>[language]</a> 	</td>
</tr><table>

<br>

[file2text("config/info/[source].html")]

</body></html>
	"}
	usr << browse(fix_html(dat), "window=welcome;size=950x450")


/client/Topic(href, href_list[])
	if(href_list["motd"])
		if(href_list["motd"]=="switch_lang")
			language = (language == "ru") ? "eng" : "ru"
			switch(href_list["old"])
				if("welcome_eng")	show_motd("welcome_ru")
				if("welcome_ru")	show_motd("welcome_eng")
				if("changelog_eng")	show_motd("changelog_ru")
				if("changelog_ru")	show_motd("changelog_eng")
				if("rules_eng")		show_motd("rules_ru")
				if("rules_ru")		show_motd("rules_eng")
				if("credits_eng")	show_motd("credits_ru")
				if("credits_ru")	show_motd("credits_eng")
				else	show_motd(href_list["old"])
		else
			show_motd(href_list["motd"])

	..()


/client/verb/welcome()
	set hidden = 1
	show_motd("welcome_[language]")


/client/Topic(href, href_list[])
	switch(href_list["bugreport"])
		if("add")
			var/message = input("Введите описание ошибки.","Сообщение")
			if(message)
				bagreports += "<b>[usr.key]:</b> [fix_html(message)]"
			fast_bug_report()
		if("remove")
			if(alert("You're sure?", null, "Yes", "No")=="Yes")
				bagreports -= bagreports[text2num(href_list["msg"])]
				fast_bug_report()
		else ..()

/client/verb/forum()
	set name = "forum"
	set desc = "Visit the forum ingame."
	set hidden = 1
	if(mob.Selected_Forum)	mob.Display_HTML_Forum()
	else	mob.Display_HTML_SubForum()

#define BACKSTORY_FILE "config/backstory.html"
/client/verb/backstory()
	set name = "backstory"
	set desc = "Show our backstories."
	set hidden = 1

	src << browse(file(BACKSTORY_FILE), "window=backstory;size=480x320")
	return
#undef BACKSTORY_FILE


#define RULES_FILE "config/rules.html"
/client/verb/rules()
	set name = "Rules"
	set desc = "Show Server Rules."
	set hidden = 1
	src << browse(file(RULES_FILE), "window=rules;size=480x320")
#undef RULES_FILE

/client/verb/hotkeys_help()
	set name = "hotkeys-help"
	set category = "OOC"

	var/hotkey_mode = {"<font color='purple'>
Hotkey-Mode: (hotkey-mode must be on)
\tTAB = toggle hotkey-mode
\ta = left
\ts = down
\td = right
\tw = up
\tq = drop
\te = equip
\tr = throw
\tt = say
\t5 = emote
\tx = swap-hand
\tz = activate held object (or y)
\tj = toggle-aiming-mode
\tf = cycle-intents-left
\tg = cycle-intents-right
\t1 = help-intent
\t2 = disarm-intent
\t3 = grab-intent
\t4 = harm-intent
</font>"}

	var/other = {"<font color='purple'>
Any-Mode: (hotkey doesn't need to be on)
\tCtrl+a = left
\tCtrl+s = down
\tCtrl+d = right
\tCtrl+w = up
\tCtrl+q = drop
\tCtrl+e = equip
\tCtrl+r = throw
\tCtrl+x = swap-hand
\tCtrl+z = activate held object (or Ctrl+y)
\tCtrl+f = cycle-intents-left
\tCtrl+g = cycle-intents-right
\tCtrl+1 = help-intent
\tCtrl+2 = disarm-intent
\tCtrl+3 = grab-intent
\tCtrl+4 = harm-intent
\tF1 = adminhelp
\tF2 = ooc
\tF3 = say
\tF4 = emote
\tDEL = pull
\tINS = cycle-intents-right
\tHOME = drop
\tPGUP = swap-hand
\tPGDN = activate held object
\tEND = throw
</font>"}

	var/admin = {"<font color='purple'>
Admin:
\tF5 = Aghost (admin-ghost)
\tF6 = player-panel-new
\tF7 = admin-pm
\tF8 = Invisimin
</font>"}

	src << hotkey_mode
	src << other
	if(holder)
		src << admin
*/