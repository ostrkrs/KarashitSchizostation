/obj/item/ammo_casing/chem_laser
	name = "chemical laser cartridge"
	desc = "A caseless chemical laser cartridge."
	icon_state = "chemlaser_casing"
	caliber = CALIBER_LASER
	projectile_type = /obj/projectile/beam/laser
	newtonian_force = 0

/obj/item/ammo_casing/chem_laser/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless)
