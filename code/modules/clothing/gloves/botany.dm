/obj/item/clothing/gloves/botanic_leather
	name = "botanist's leather gloves"
	desc = "These leather gloves protect against thorns, barbs, prickles, spikes and other harmful objects of floral origin.  They're also quite warm."
	icon = 'icons/map_icons/clothing/gloves.dmi'
	icon_state = "/obj/item/clothing/gloves/botanic_leather"
	post_init_icon_state = "greyscale_gloves"
	greyscale_colors = "#8B633B#035A00"
	greyscale_config = /datum/greyscale_config/gloves/fancy
	greyscale_config_worn = /datum/greyscale_config/gloves/fancy/worn
	cold_protection = HANDS
	heat_protection = HANDS
	max_heat_protection_temperature = GLOVES_MAX_TEMP_PROTECT
	min_cold_protection_temperature = GLOVES_MIN_TEMP_PROTECT
	resistance_flags = NONE
	clothing_traits = list(TRAIT_PLANT_SAFE)
	armor_type = /datum/armor/gloves_botanic_leather

/obj/item/clothing/gloves/botanic_leather/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/adjust_fishing_difficulty, -4)

/datum/armor/gloves_botanic_leather
	bio = 50
	fire = 70
	acid = 30
