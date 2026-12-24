/obj/item/storage/box/syndie_kit/syndicate_teleporter
	name = "syndicate teleporter kit"

/obj/item/storage/box/syndie_kit/syndicate_teleporter/PopulateContents()
	new /obj/item/syndicate_teleporter(src)
	new /obj/item/paper/syndicate_teleporter(src)

/obj/item/storage/box/mechabeacons
	name = "exosuit tracking beacons"
	icon_state = "scibox"

/obj/item/storage/box/mechabeacons/PopulateContents()
	..()
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)
	new /obj/item/mecha_parts/mecha_tracking(src)

/obj/item/storage/box/methdealer
	name = "box"
	desc = "A brown box."
	icon_state = "blank_package"

/obj/item/storage/box/methdealer/PopulateContents()
	var/static/list/items_inside = list(
		/obj/item/food/drug/meth_crystal = 4,
		/obj/item/cigarette/pipe/crackpipe = 2,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/box/opiumdealer
	name = "box"
	desc = "A brown box."
	icon_state = "blank_package"

/obj/item/storage/box/opiumdealer/PopulateContents()
	var/static/list/items_inside = list(
		/obj/item/food/drug/opium = 4,
		/obj/item/cigarette/pipe/cobpipe = 2,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/box/kronkdealer
	name = "box"
	desc = "A brown box."
	icon_state = "blank_package"

/obj/item/storage/box/kronkdealer/PopulateContents()
	var/static/list/items_inside = list(
		/obj/item/food/drug/moon_rock = 4,
		/obj/item/cigarette/pipe/crackpipe = 2,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/box/device_cells
	name = "box of device power cells"
	desc = "A box of device power cells."
	illustration = "battery"
	var/cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/medium

/obj/item/storage/box/device_cells/Initialize(mapload)
	. = ..()
	for(var/i = 1 to 7)
		new cells_to_spawn(src)

/obj/item/storage/box/device_cells/adv
	name = "box of advanced standard device cells"
	desc = "A box of standard device power cells with slightly higher capacity."
	illustration = "battery_adv"
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/medium/adv

/obj/item/storage/box/device_cells/large
	name = "box of large device cells"
	desc = "A box of large device power cells."
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/large

/obj/item/storage/box/device_cells/large/adv
	name = "box of advanced large device cells"
	desc = "A box of large device power cells with slightly higher capacity."
	illustration = "battery_adv"
	cells_to_spawn = /obj/item/stock_parts/power_store/cell/device/large/adv
