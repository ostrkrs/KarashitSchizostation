// Honker
/obj/projectile/bullet/honker
	name = "banana"
	damage = 0
	movement_type = FLYING
	projectile_piercing = ALL
	hitsound = 'sound/items/bikehorn.ogg'
	icon = 'icons/obj/service/hydroponics/harvest.dmi'
	icon_state = "banana"
	range = 200
	embed_type = null
	shrapnel_type = null

/obj/projectile/bullet/honker/Initialize(mapload)
	. = ..()
	SpinAnimation()

/obj/projectile/bullet/honker/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	var/mob/M = target
	if(istype(M))
		if(M.can_block_magic())
			return BULLET_ACT_BLOCK
		else
			M.slip(100, M.loc, GALOSHES_DONT_HELP|SLIDE)

// Mime
/obj/projectile/bullet/mime
	damage = 40

/obj/projectile/bullet/mime/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(!isliving(target))
		return

	var/mob/living/living_target = target
	living_target.set_silence_if_lower(20 SECONDS)

// Coilgun
/obj/projectile/bullet/coilgun_dart
	name = "ferromagnetic dart"
	icon_state = "coilgun"
	damage = 20
	armour_penetration = 40
	wound_bonus = -30
	wound_falloff_tile = -5
	sharpness = SHARP_EDGED
	shrapnel_type = /obj/item/shrapnel/coilgun
	embed_type = /datum/embedding/coilgun
	embed_falloff_tile = 5
	wound_falloff_tile = -2

/obj/projectile/bullet/coilgun_flechette
	name = "ferromagnetic flechette"
	icon_state = "coilgun"
	damage = 5
	wound_bonus = 5
	exposed_wound_bonus = 12
	wound_falloff_tile = -1
	damage_falloff_tile = -0.25
	shrapnel_type = /obj/item/shrapnel/coilgun
	embed_type = /datum/embedding/coilgun
	embed_falloff_tile = 5
	sharpness = SHARP_EDGED
	weak_against_armour = TRUE

/datum/embedding/coilgun
	embed_chance = 5
	jostle_chance = 2
	ignore_throwspeed_threshold = TRUE
	rip_time = 1 SECONDS
