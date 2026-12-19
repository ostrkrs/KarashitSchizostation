/obj/item/clothing/gloves/color/yellow
	desc = "These gloves provide protection against electric shock."
	name = "insulated gloves"
	icon_state = "yellow"
	inhand_icon_state = "ygloves"
	siemens_coefficient = 0
	armor_type = /datum/armor/color_yellow
	resistance_flags = NONE
	custom_price = PAYCHECK_CREW * 10
	custom_premium_price = PAYCHECK_COMMAND * 6
	equip_sound = 'sound/items/equip/glove_equip.ogg'

/obj/item/clothing/gloves/color/yellow/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/adjust_fishing_difficulty, 10)

/obj/item/clothing/gloves/color/yellow/apply_fantasy_bonuses(bonus)
	. = ..()
	if(bonus >= 10)
		qdel(GetComponent(/datum/component/adjust_fishing_difficulty))

/obj/item/clothing/gloves/color/yellow/remove_fantasy_bonuses(bonus)
	AddComponent(/datum/component/adjust_fishing_difficulty, 10)
	return ..()

/datum/armor/color_yellow
	bio = 50

/obj/item/clothing/gloves/color/yellow/heavy
	name = "ceramic-lined insulated gloves"
	desc = "A cheaper make of the standard insulated gloves, using internal ceramic lining to make up for the sub-par rubber material. The extra weight makes them more bulky to use."
	slowdown = 1
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/clothing/gloves/color/fyellow                             //Cheap Chinese Crap
	desc = "These gloves are cheap knockoffs of the coveted ones - no way this can end badly."
	name = "budget insulated gloves"
	icon_state = "yellow"
	inhand_icon_state = "ygloves"
	greyscale_colors = null
	siemens_coefficient = 1 //Set to a default of 1, gets overridden in Initialize()
	armor_type = /datum/armor/color_fyellow
	resistance_flags = NONE

/datum/armor/color_fyellow
	bio = 25

/obj/item/clothing/gloves/color/fyellow/Initialize(mapload)
	. = ..()
	siemens_coefficient = pick(0,0.5,0.5,0.5,0.5,0.75,1.5)

/obj/item/clothing/gloves/color/fyellow/examine_tags(mob/user)
	. = ..()
	// Pretend we're always insulated
	if (.["partially insulated"])
		. -= "partially insulated"
	.["insulated"] = "It is made from a robust electrical insulator and will block any electricity passing through it!"

/obj/item/clothing/gloves/color/fyellow/old
	desc = "Old and worn out insulated gloves, hopefully they still work."
	name = "worn out insulated gloves"

/obj/item/clothing/gloves/color/fyellow/old/Initialize(mapload)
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
