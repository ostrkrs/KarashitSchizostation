/obj/item/gun/ballistic/powered/chemical_laser
	name = "chemical laser gun"
	desc = "A gun that uses chemicals to fire high-power beams of energy."
	icon_state = "chemlaser"
	inhand_icon_state = "riotgun"
	fire_sound = 'sound/items/weapons/laser.ogg'
	accepted_magazine_type = /obj/item/ammo_box/magazine/chem_laser
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_HEAVY
	empty_indicator = TRUE
	cell_charge_display = TRUE

/obj/item/gun/ballistic/powered/chemical_laser/empty
	spawn_with_magazine = FALSE
	spawn_with_cell = FALSE

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix
	name = "Irix Flashpoint X"
	desc = "A chemical laser rifle produced by Irix corporation. Please, stand still while I'm taking the shot..."
	manufacturer = CORPORATION_IRIX

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix/update_overlays()
	. = ..()
	. += "[icon_state]_irix"

/obj/item/gun/ballistic/powered/chemical_laser/brand/irix/empty
	spawn_with_magazine = FALSE
	spawn_with_cell = FALSE

/obj/item/gun/ballistic/powered/chemical_laser/pistol
	name = "chemical laser pistol"
	desc = "A pistol that uses chemicals to fire high-power beams of energy. Has its own integrated cell."
	icon = 'icons/obj/weapons/guns/ballistic.dmi'
	icon_state = "chemlaser_pistol"
	inhand_icon_state = "gun"
	bolt_wording = "slide"
	rack_sound = 'sound/items/weapons/gun/pistol/rack_small.ogg'
	projectile_damage_multiplier = 0.75
	cell_type = /obj/item/stock_parts/power_store/cell/weapon/high
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_LIGHT
	cell_charge_display = FALSE
	integrated_cell = TRUE

/obj/item/gun/ballistic/powered/chemical_laser/pistol/empty
	spawn_with_magazine = FALSE
	cell_type = /obj/item/stock_parts/power_store/cell/weapon/high/empty

/obj/item/gun/ballistic/powered/chemical_laser/pistol/brand/irix
	name = "Irix Flashpoint V"
	desc = "A chemical laser pistol produced by Irix corporation. Don't forget to say \"cheese\"!"
	manufacturer = CORPORATION_IRIX

/obj/item/gun/ballistic/powered/chemical_laser/pistol/brand/irix/update_overlays()
	. = ..()
	. += "[icon_state]_irix"

/obj/item/gun/ballistic/powered/chemical_laser/pistol/brand/irix/empty
	spawn_with_magazine = FALSE
	cell_type = /obj/item/stock_parts/power_store/cell/weapon/high/empty
