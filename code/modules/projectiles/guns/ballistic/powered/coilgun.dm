/obj/item/gun/ballistic/powered/coilgun
	name = "coilgun"
	desc = "A gun that uses power to spit out ferromagnetic projectiles at high velocity."
	icon_state = "coilgun"
	base_icon_state = "coilgun"
	inhand_icon_state = "riotshotgun"
	fire_sound = 'sound/items/weapons/zipline_fire.ogg'
	accepted_magazine_type = /obj/item/ammo_box/magazine/coilgun
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_HEAVY
	empty_indicator = TRUE
	display_charge = TRUE
	recoil = RECOIL_COILGUN

/obj/item/gun/ballistic/powered/coilgun/empty
	spawn_with_magazine = FALSE
	spawn_with_cell = FALSE
