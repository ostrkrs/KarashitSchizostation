/obj/item/gun/ballistic/powered
	abstract_type = /obj/item/gun/ballistic/powered
	name = "powered ballistic gun"
	desc = "A ballistic gun that also uses power from cells."
	icon = 'icons/obj/weapons/guns/wide/ballistic.dmi'

	/// Power cell our gun currently holding
	var/obj/item/stock_parts/power_store/cell
	/// What type of power cell this gun uses
	var/cell_type = /obj/item/stock_parts/power_store/cell/weapon
	/// Set to true so the gun is given an empty cell
	var/dead_cell = FALSE
	/// Whether the gun will spawn with a cell inserted
	var/spawn_with_cell = TRUE
	/// Whether the gun has an internal cell or a detatchable one
	var/integrated_cell = FALSE
	/// Whether the sprite has a visible indicator for cell charge
	var/cell_charge_display = FALSE
	/// The amount of energy a gun's cell needs to expend to shoot
	var/power_use_amount = LASER_SHOTS(10, STANDARD_CELL_CHARGE * 4)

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

	update_appearance()

/obj/item/gun/ballistic/powered/examine(mob/user)
	. = ..()
	if(!cell)
		. += "It has no power cell inserted."
	else
		. += "The charge meter reads [CEILING(cell.percent(), 0.1)]%."

/obj/item/gun/ballistic/powered/update_overlays()
	. = ..()
	if(cell && !integrated_cell)
		. += "[icon_state]_cell"

	if(cell && cell_charge_display)
		if(!cell.charge)
			. += "[icon_state]_charge_0"
		else
			. += "[icon_state]_charge_[CEILING(cell.percent(), 25)]"

	else if(!cell && cell_charge_display)
		. += "[icon_state]_charge_0"

/obj/item/gun/ballistic/powered/attack_hand_secondary(mob/user, list/modifiers)
	if(!cell || integrated_cell)
		return
	balloon_alert(user, "cell removed")
	user.put_in_hands(cell)
	cell = NONE
	update_appearance()
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/powered/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, cell_type) && !integrated_cell)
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
	update_appearance()
