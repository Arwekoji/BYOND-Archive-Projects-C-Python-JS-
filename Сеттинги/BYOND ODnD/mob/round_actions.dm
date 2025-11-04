/mob/proc

	Attack(var/mob/Target)
		var/special_hit_mod = 0
		var/obj/item/equip/weapon
		if(class.THAC0()-roll("1d20")-atributes.HitMod()-special_hit_mod <= Target.AC)
			Target.TakeDamageFrom(src)


	TakeDamageFrom(var/mob/Enemy)