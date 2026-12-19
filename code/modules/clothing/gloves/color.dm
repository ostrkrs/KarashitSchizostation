/obj/item/clothing/gloves/color
	abstract_type = /obj/item/clothing/gloves/color
	desc = "A pair of gloves, they don't look special in any way."
	icon = 'icons/map_icons/clothing/gloves.dmi'
	icon_state = "/obj/item/clothing/gloves/color"
	post_init_icon_state = "greyscale_gloves"
	worn_icon = 'icons/mob/clothing/hands.dmi'
	greyscale_colors = "#2f2e31"
	greyscale_config = /datum/greyscale_config/gloves
	greyscale_config_worn = /datum/greyscale_config/gloves/worn
	greyscale_config_inhand_left = /datum/greyscale_config/gloves_inhand_left
	greyscale_config_inhand_right = /datum/greyscale_config/gloves_inhand_right
	dying_key = DYE_REGISTRY_GLOVES
	flags_1 = IS_PLAYER_COLORABLE_1

/obj/item/clothing/gloves/color/loadout
	icon_state = "/obj/item/clothing/gloves/color/loadout"
	greyscale_colors = COLOR_WHITE

/obj/item/clothing/gloves/color/black
	icon_state = "/obj/item/clothing/gloves/color/black"
	greyscale_colors = "#2f2e31"

/obj/item/clothing/gloves/color/black/Initialize(mapload)
	. = ..()
	var/static/list/slapcraft_recipe_list = list(/datum/crafting_recipe/radiogloves)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
	)

/obj/item/clothing/gloves/color/fingerless
	name = "fingerless gloves"
	desc = "Plain black gloves without fingertips for the hard-working."
	icon_state = "fingerless"
	post_init_icon_state = "greyscale_fingerless"
	greyscale_colors = "#2f2e31"
	greyscale_config = /datum/greyscale_config/gloves/fingerless
	greyscale_config_worn = /datum/greyscale_config/gloves/fingerless/worn
	strip_delay = 4 SECONDS
	equip_delay_other = 2 SECONDS
	custom_price = PAYCHECK_CREW * 1.5
	clothing_traits = list(TRAIT_FINGERPRINT_PASSTHROUGH)

/obj/item/clothing/gloves/color/fingerless/Initialize(mapload)
	. = ..()
	var/static/list/slapcraft_recipe_list = list(/datum/crafting_recipe/gripperoffbrand)
	AddComponent(/datum/component/adjust_fishing_difficulty, -4)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
	)

/obj/item/clothing/gloves/color/orange
	icon_state = "/obj/item/clothing/gloves/color/orange"
	greyscale_colors = COLOR_CRAYON_ORANGE

/obj/item/clothing/gloves/color/red
	icon_state = "/obj/item/clothing/gloves/color/red"
	greyscale_colors = COLOR_CRAYON_RED

/obj/item/clothing/gloves/color/rainbow
	name = "rainbow gloves"
	icon_state = "rainbow"
	inhand_icon_state = "rainbow_gloves"
	greyscale_colors = null
	greyscale_config = null
	greyscale_config_worn = null

/obj/item/clothing/gloves/color/blue
	icon_state = "/obj/item/clothing/gloves/color/blue"
	greyscale_colors = COLOR_CRAYON_BLUE

/obj/item/clothing/gloves/color/purple
	icon_state = "/obj/item/clothing/gloves/color/purple"
	greyscale_colors = "#cc33ff"

/obj/item/clothing/gloves/color/green
	icon_state = "/obj/item/clothing/gloves/color/green"
	greyscale_colors = COLOR_CRAYON_GREEN

/obj/item/clothing/gloves/color/grey
	icon_state = "/obj/item/clothing/gloves/color/grey"
	greyscale_colors = "#999999"

/obj/item/clothing/gloves/color/light_brown
	icon_state = "/obj/item/clothing/gloves/color/light_brown"
	greyscale_colors = "#c09f72"

/obj/item/clothing/gloves/color/brown
	icon_state = "/obj/item/clothing/gloves/color/brown"
	greyscale_colors = "#83613d"

/obj/item/clothing/gloves/color/white
	icon_state = "/obj/item/clothing/gloves/color/white"
	greyscale_colors = COLOR_WHITE
