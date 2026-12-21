/obj/item/gun/ballistic/powered
	abstract_type = /obj/item/gun/ballistic/powered
	name = "powered ballistic gun"
	desc = "A ballistic gun that also uses power from cells."

	/// What type of power cell this uses
	var/obj/item/stock_parts/power_store/cell
	var/cell_type = /obj/item/stock_parts/power_store/cell/weapon
	///Can it be charged in a recharger?
	var/can_charge = TRUE
	///set to true so the gun is given an empty cell
	var/dead_cell = FALSE
	var/power_use_amount = LASER_SHOTS(20, STANDARD_CELL_CHARGE * 4)

/obj/item/gun/ballistic/powered/Initialize(mapload)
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

/obj/item/gun/ballistic/powered/attack_hand_secondary(mob/user, list/modifiers)
	if(!cell)
		return
	balloon_alert(user, "cell removed")
	user.put_in_hands(cell)
	cell = NONE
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
		update_icon()
		return TRUE
	else
		. = ..()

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
