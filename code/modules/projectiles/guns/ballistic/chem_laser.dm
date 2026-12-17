/obj/item/gun/ballistic/chem_laser
	name = "chemical laser gun"
	desc = "A basic chemical laser gun that fires concentrated beams of light which pass through glass and thin metal."
	icon = 'icons/obj/weapons/guns/wide/energy.dmi'
	icon_state = "laser"
	inhand_icon_state = "laser"
	w_class = WEIGHT_CLASS_BULKY
	fire_sound = 'sound/items/weapons/laser2.ogg'
	custom_materials = list(/datum/material/iron=SHEET_MATERIAL_AMOUNT)
	accepted_magazine_type = /obj/item/ammo_box/magazine/chem_laser
	ammo_x_offset = 1

	/// What type of power cell this uses
	var/obj/item/stock_parts/power_store/cell
	var/cell_type = /obj/item/stock_parts/power_store/cell
	///Can it be charged in a recharger?
	var/can_charge = TRUE
	///set to true so the gun is given an empty cell
	var/dead_cell = FALSE
	var/power_use_amount = LASER_SHOTS(20, STANDARD_CELL_CHARGE)

/obj/item/gun/ballistic/chem_laser/Initialize(mapload)
	. = ..()
	if(cell_type)
		cell = new cell_type(src)
	else
		cell = new(src)
	if(!dead_cell)
		cell.give(cell.maxcharge)
	if(cell && resistance_flags & INDESTRUCTIBLE)
		cell.resistance_flags |= INDESTRUCTIBLE
	cell.resistance_flags |= BOMB_PROOF
	update_appearance()

/obj/item/gun/ballistic/chem_laser/attack_hand_secondary(mob/user, list/modifiers)
	if(!cell)
		return
	balloon_alert(user, "removed cell")
	user.put_in_hands(cell)
	cell = NONE
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/chem_laser/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/stock_parts/power_store/cell/device))
		if(cell)
			to_chat(user, span_warning("\The [src] already has a cell inserted - remove it first."))
			return TRUE
		cell = tool
		balloon_alert(user, "inserted cell")
		user.transferItemToLoc(tool, src)
		playsound(src, 'sound/items/handling/component_drop.ogg', 50)
		update_icon()
		return TRUE
	else
		. = ..()
