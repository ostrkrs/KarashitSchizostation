/obj/item/gun/ballistic/powered/chemical_laser
	name = "chemical laser gun"
	desc = "A gun that uses chemicals to fire high-power beams of energy."
	icon_state = "chemlaser"
	inhand_icon_state = "riotshotgun"
	fire_sound = 'sound/items/weapons/laser.ogg'
	accepted_magazine_type = /obj/item/ammo_box/magazine/chem_laser
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_HEAVY
	empty_indicator = TRUE
	display_charge = TRUE

/obj/item/gun/ballistic/powered/chemical_laser/empty
	spawn_with_magazine = FALSE
	spawn_with_cell = FALSE

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix
	name = "Irix Flashpoint X"
	desc = "A chemical laser gun produced by Irix corporation. Don't forget to say \"cheese\"!"
	manufacturer = CORPORATION_IRIX

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix/update_overlays()
	. = ..()
	. += "[icon_state]_irix"

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix/empty
	spawn_with_magazine = FALSE
	spawn_with_cell = FALSE
