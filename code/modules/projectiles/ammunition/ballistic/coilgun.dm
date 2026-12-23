/obj/item/ammo_casing/coilgun
	name = "ferromagnetic dart"
	desc = "A pointy dart made of hard ferromagnetic material. Won't do much damage, but penetrates armour very well."
	icon_state = "coilgun_dart"
	caliber = CALIBER_COILGUN
	projectile_type = /obj/projectile/bullet/coilgun_dart

/obj/item/ammo_casing/coilgun/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)

/obj/item/ammo_casing/coilgun/flechette
	name = "ferromagnetic flechettes"
	desc = "A casing containing few light darts made of ferromagnetic material. Good at shredding exposed flesh, though are easily stopped by armour."
	icon_state = "coilgun_flechettes"
	projectile_type = /obj/projectile/bullet/coilgun_flechette
	pellets = 3
	variance = 10
