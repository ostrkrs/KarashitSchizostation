/obj/item/clothing/gloves/color
	abstract_type = /obj/item/clothing/gloves/color
	icon = 'icons/map_icons/clothing/gloves.dmi'
	icon_state = "/obj/item/clothing/gloves/color"
	post_init_icon_state = "greyscale_gloves"
	worn_icon = 'icons/mob/clothing/hands.dmi'
	greyscale_colors = COLOR_WHITE
	greyscale_config = /datum/greyscale_config/gloves
	greyscale_config_worn = /datum/greyscale_config/gloves/worn
	dying_key = DYE_REGISTRY_GLOVES
	flags_1 = IS_PLAYER_COLORABLE_1

/obj/item/clothing/gloves/color/black
	name = "black gloves"
	greyscale_colors = "#2f2e31"
	cut_type = /obj/item/clothing/gloves/fingerless

/obj/item/clothing/gloves/color/black/Initialize(mapload)
	. = ..()
	var/static/list/slapcraft_recipe_list = list(/datum/crafting_recipe/radiogloves)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
	)

/obj/item/clothing/gloves/fingerless
	name = "fingerless gloves"
	desc = "Plain black gloves without fingertips for the hard-working."
	icon_state = "fingerless"
	greyscale_colors = "#2f2e31"
	strip_delay = 4 SECONDS
	equip_delay_other = 2 SECONDS
	cold_protection = HANDS
	min_cold_protection_temperature = GLOVES_MIN_TEMP_PROTECT
	custom_price = PAYCHECK_CREW * 1.5
	undyeable = TRUE
	clothing_traits = list(TRAIT_FINGERPRINT_PASSTHROUGH)

/obj/item/clothing/gloves/fingerless/Initialize(mapload)
	. = ..()
	var/static/list/slapcraft_recipe_list = list(/datum/crafting_recipe/gripperoffbrand)
	AddComponent(/datum/component/adjust_fishing_difficulty, -4)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
	)

/obj/item/clothing/gloves/color/orange
	name = "orange gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = COLOR_CRAYON_ORANGE

/obj/item/clothing/gloves/color/red
	name = "red gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = COLOR_CRAYON_RED

/obj/item/clothing/gloves/color/rainbow
	name = "rainbow gloves"
	desc = "A pair of gloves, they don't look special in any way."
	icon_state = "rainbow"
	inhand_icon_state = "rainbow_gloves"
	greyscale_colors = null
	greyscale_config = null
	greyscale_config_worn = null

/obj/item/clothing/gloves/color/blue
	name = "blue gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = COLOR_CRAYON_BLUE

/obj/item/clothing/gloves/color/purple
	name = "purple gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = "#cc33ff"

/obj/item/clothing/gloves/color/green
	name = "green gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = COLOR_CRAYON_GREEN

/obj/item/clothing/gloves/color/grey
	name = "grey gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = "#999999"

/obj/item/clothing/gloves/color/light_brown
	name = "light brown gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = "#c09f72"

/obj/item/clothing/gloves/color/brown
	name = "brown gloves"
	desc = "A pair of gloves, they don't look special in any way."
	greyscale_colors = "#83613d"

/obj/item/clothing/gloves/color/white
	name = "white gloves"
	desc = "These look pretty fancy."
	greyscale_colors = COLOR_WHITE
