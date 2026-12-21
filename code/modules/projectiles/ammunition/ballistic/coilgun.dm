/obj/item/ammo_casing/coilgun
	name = "ferromagnetic dart"
	caliber = CALIBER_COILGUN
	icon_state = "coilgun_dart"
	projectile_type = /obj/projectile/bullet/coilgun_dart

/obj/item/ammo_casing/coilgun/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/coilgun/flechette
	name = "ferromagnetic flechettes"
	icon_state = "coilgun_flechettes"
	projectile_type = /obj/projectile/bullet/coilgun_flechette
	pellets = 3
	variance = 10
