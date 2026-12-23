/obj/item/gun/ballistic/powered
	abstract_type = /obj/item/gun/ballistic/powered
	name = "powered ballistic gun"
	desc = "A ballistic gun that also uses power from cells."
	icon = 'icons/obj/weapons/guns/wide/ballistic.dmi'

	/// What type of power cell this uses
	var/obj/item/stock_parts/power_store/cell
	var/cell_type = /obj/item/stock_parts/power_store/cell/weapon
	/// Set to true so the gun is given an empty cell
	var/dead_cell = FALSE
	/// Whether the gun will spawn with a cell inserted
	var/spawn_with_cell = TRUE
	var/display_charge = FALSE
	var/power_use_amount = LASER_SHOTS(20, STANDARD_CELL_CHARGE * 4)

/obj/item/gun/ballistic/powered/Initialize(mapload)
	. = ..()
	if(cell_type && spawn_with_cell)
		cell = new cell_type(src)
	else
		cell = NONE
	if(!dead_cell)
		cell.give(cell.maxcharge)
	if(cell && resistance_flags & INDESTRUCTIBLE)
		cell.resistance_flags |= INDESTRUCTIBLE
	cell.resistance_flags |= BOMB_PROOF

	if(display_charge)
		var/capacity_number
		switch(cell.percent())
			if(90 to INFINITY)
				capacity_number = 100
			if(75 to 90)
				capacity_number = 75
			if(50 to 75)
				capacity_number = 50
			if(25 to 50)
				capacity_number = 25
			if(0 to 25 || !cell)
				capacity_number = 0

		if(capacity_number)
			. += "[icon_state]_charge_[capacity_number]"

	update_appearance()

/obj/item/gun/ballistic/powered/update_overlays()
	. = ..()
	if(cell)
		. += "[icon_state]_cell"

/obj/item/gun/ballistic/powered/attack_hand_secondary(mob/user, list/modifiers)
	if(!cell)
		return
	balloon_alert(user, "cell removed")
	user.put_in_hands(cell)
	cell = NONE
	update_appearance()
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/powered/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, cell_type))
		if(cell)
			to_chat(user, span_warning("\The [src] already has a cell inserted - remove it first."))
			return TRUE
		cell = tool
		balloon_alert(user, "cell inserted")
		user.transferItemToLoc(tool, src)
		playsound(src, 'sound/items/handling/component_drop.ogg', 50)
		update_appearance()
		return TRUE
	else
		. = ..()

/obj/item/gun/ballistic/powered/get_cell()
	return cell

/obj/item/gun/ballistic/powered/can_shoot()
	if(cell.charge < power_use_amount)
		return FALSE
	else
		. = ..()

/obj/item/gun/ballistic/powered/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	. = ..()
	cell.use(power_use_amount)

/obj/item/gun/ballistic/powered/examine(mob/user)
	. = ..()
	if(!cell)
		. += "It has no power cell inserted."
	else
		. += "The charge meter reads [CEILING(cell.percent(), 0.1)]%."
