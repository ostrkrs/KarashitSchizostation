/obj/item/clothing/gloves/insulated
	name = "insulated gloves"
	desc = "These gloves provide protection against electric shock."
	icon = 'icons/map_icons/clothing/gloves.dmi'
	icon_state = "/obj/item/clothing/gloves/insulated"
	inhand_icon_state = "ygloves"
	post_init_icon_state = "greyscale_gloves"
	siemens_coefficient = 0
	armor_type = /datum/armor/color_yellow
	greyscale_colors = "#FFCC00#EEEEEE"
	greyscale_config = /datum/greyscale_config/gloves/fancy
	greyscale_config_worn = /datum/greyscale_config/gloves/fancy/worn
	resistance_flags = NONE
	custom_price = PAYCHECK_CREW * 10
	custom_premium_price = PAYCHECK_COMMAND * 6
	equip_sound = 'sound/items/equip/glove_equip.ogg'

/obj/item/clothing/gloves/insulated/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/adjust_fishing_difficulty, 10)

/obj/item/clothing/gloves/insulated/apply_fantasy_bonuses(bonus)
	. = ..()
	if(bonus >= 10)
		qdel(GetComponent(/datum/component/adjust_fishing_difficulty))

/obj/item/clothing/gloves/insulated/remove_fantasy_bonuses(bonus)
	AddComponent(/datum/component/adjust_fishing_difficulty, 10)
	return ..()

/datum/armor/color_yellow
	bio = 50

/obj/item/clothing/gloves/insulated/crap
	name = "budget insulated gloves"
	desc = "These gloves are cheap knockoffs of the coveted ones - no way this can end badly."
	icon_state = "/obj/item/clothing/gloves/insulated/crap"
	greyscale_colors = "#fcde67#EEEEEE"
	siemens_coefficient = 1 //Set to a default of 1, gets overridden in Initialize()
	armor_type = /datum/armor/color_fyellow
	resistance_flags = NONE

/datum/armor/color_fyellow
	bio = 25

/obj/item/clothing/gloves/insulated/crap/Initialize(mapload)
	. = ..()
	siemens_coefficient = pick(0,0.5,0.5,0.5,0.5,0.75,1.5)

/obj/item/clothing/gloves/insulated/crap/examine_tags(mob/user)
	. = ..()
	// Pretend we're always insulated
	if (.["partially insulated"])
		. -= "partially insulated"
	.["insulated"] = "It is made from a robust electrical insulator and will block any electricity passing through it!"

/obj/item/clothing/gloves/insulated/crap/old
	desc = "Old and worn out insulated gloves, hopefully they still work."
	name = "worn out insulated gloves"
	icon_state = "/obj/item/clothing/gloves/insulated/crap/old"
	greyscale_colors = "#CEB689#EEEEEE"

/obj/item/clothing/gloves/insulated/crap/old/Initialize(mapload)
	. = ..()
	siemens_coefficient = pick(0,0,0,0.5,0.5,0.5,0.75)

/obj/item/clothing/gloves/chief_engineer
	desc = "These gloves provide excellent heat and electric insulation."
	name = "advanced insulated gloves"
	icon_state = "ce_insuls"
	inhand_icon_state = null
	greyscale_colors = null
	siemens_coefficient = 0
	cold_protection = HANDS
	min_cold_protection_temperature = GLOVES_MIN_TEMP_PROTECT
	heat_protection = HANDS
	max_heat_protection_temperature = GLOVES_MAX_TEMP_PROTECT
	resistance_flags = NONE

/obj/item/clothing/gloves/chief_engineer/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/adjust_fishing_difficulty, -6)
