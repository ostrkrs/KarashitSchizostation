/obj/item/storage/box/flat
	name = "flat box"
	desc = "A cardboard box folded in a manner that is optimal for concealment, rather than for stowing your belongings."
	icon_state = "flat"
	illustration = null
	storage_type = /datum/storage/box/flat

/obj/item/storage/box/flat/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/undertile, TRAIT_T_RAY_VISIBLE, INVISIBILITY_OBSERVER, use_anchor = TRUE, tilt_tile = TRUE)

/obj/item/storage/box/proc/flatten_box()
	if(istype(loc, /obj/item/storage) || type != /obj/item/storage/box || contents.len)
		return

	var/obj/flat_box = new /obj/item/storage/box/flat(drop_location())
	playsound(src, 'sound/items/handling/materials/cardboard_drop.ogg', 50, TRUE)

	flat_box.pixel_x = pixel_x
	flat_box.pixel_y = pixel_y

	qdel(src)

/obj/item/storage/box/flat/fentanylpatches
	name = "discrete box"
	desc = "A small box containing a set of unmarked transdermal patches."
	illustration = "firepatch"

/obj/item/storage/box/flat/fentanylpatches/Initialize(mapload)
	. = ..()
	for(var/i = 1 to 3)
		new /obj/item/reagent_containers/applicator/patch/fent(src)

/obj/item/storage/box/flat/device_cells
	name = "box of standard device cells"
	desc = "A small box of standard device power cells."
	illustration = "battery"
	var/cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/medium

/obj/item/storage/box/flat/device_cells/Initialize(mapload)
	. = ..()
	for(var/i = 1 to 3)
		new cells_to_spawn(src)

/obj/item/storage/box/flat/device_cells/adv
	name = "box of advanced standard device cells"
	desc = "A small box of standard device power cells with slightly higher capacity."
	illustration = "battery_adv"
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/medium/adv

/obj/item/storage/box/flat/device_cells/large
	name = "box of large device cells"
	desc = "A small box of large device power cells."
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/large

/obj/item/storage/box/flat/device_cells/large/adv
	name = "box of advanced large device cells"
	desc = "A small box of large device power cells with slightly higher capacity."
	illustration = "battery_adv"
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/large/adv
