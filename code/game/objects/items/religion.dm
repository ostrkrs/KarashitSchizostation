/obj/item/banner
	name = "banner"
	desc = "A banner with Nanotrasen's logo on it."
	icon = 'icons/obj/banner.dmi'
	icon_state = "banner"
	inhand_icon_state = "banner"
	custom_fire_overlay = "fire"
	force = 8
	attack_verb_continuous = list("forcefully inspires", "violently encourages", "relentlessly galvanizes")
	attack_verb_simple = list("forcefully inspire", "violently encourage", "relentlessly galvanize")
	lefthand_file = 'icons/mob/inhands/equipment/banners_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/banners_righthand.dmi'
	resistance_flags = FLAMMABLE
	w_class = WEIGHT_CLASS_BULKY
	var/rolled = FALSE
	var/can_be_rolled = TRUE

/obj/item/banner/Initialize(mapload)
	. = ..()
	if(resistance_flags & FLAMMABLE)
		AddElement(/datum/element/burn_on_item_ignition)

	register_item_context()
	register_context()

/obj/item/banner/add_context(atom/source, list/context, obj/item/held_item, mob/living/user)
	context[SCREENTIP_CONTEXT_RMB] = "[rolled ? "Unfurl" : "Roll up"] banner"
	return CONTEXTUAL_SCREENTIP_SET

/obj/item/banner/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(can_be_rolled)
		rolled = !rolled
		user.visible_message(span_notice("[user] [rolled ? "rolls up" : "unfurls"] [src]."), span_notice("You [rolled ? "roll up" : "unfurl"] [src]."), span_warning("You hear fabric rustling."))
		update_icon_state()
		add_fingerprint(user)
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/banner/update_icon_state()
	icon_state = "[initial(icon_state)][rolled ? "_rolled" : ""]"
	custom_fire_overlay = "[initial(custom_fire_overlay)][rolled ? "_rolled" : ""]"
	return ..()

/obj/item/banner/command
	name = "Command banner"
	desc = "The banner of Command, a staunch and ancient line of bureaucratic kings and queens."
	icon_state = "banner_command"
	inhand_icon_state = "banner_command"

/obj/item/banner/security
	name = "Security banner"
	desc = "The banner of Security Department, ruling the board with an iron fist."
	icon_state = "banner_security"
	inhand_icon_state = "banner_security"

/obj/item/banner/medical
	name = "Medbay banner"
	desc = "The banner of Medbay, generous benefactors that cure wounds and shelter the weak."
	icon_state = "banner_medical"
	inhand_icon_state = "banner_medical"

/obj/item/banner/science
	name = "RnD banner"
	desc = "The banner of Research and Development, bold and daring thaumaturges and researchers that take the path less traveled."
	icon_state = "banner_science"
	inhand_icon_state = "banner_science"

/obj/item/banner/cargo
	name = "Cargo banner"
	desc = "The banner of the Cargo Department, with the mystical power of conjuring any object into existence."
	icon_state = "banner_cargo"
	inhand_icon_state = "banner_cargo"

/obj/item/banner/engineering
	name = "Engineering banner"
	desc = "The banner of Engineering Department, wielders of limitless power."
	icon_state = "banner_engineering"
	inhand_icon_state = "banner_engineering"


/obj/item/banner/corporate/sr
	name = "Solstice Reach banner"
	desc = "The official banner of Solstice Reach corporation."
	icon_state = "banner_sr"
	inhand_icon_state = "banner_sr"

/obj/item/banner/corporate/nt
	name = "NanoTrasen banner"
	desc = "The official banner of NanoTrasen corporation."
	icon_state = "banner_nt"
	inhand_icon_state = "banner_nt"

/obj/item/banner/corporate/syndicate
	name = "Syndicate banner"
	desc = "The \"official\" banner of Syndicate."
	icon_state = "banner_syndie"
	inhand_icon_state = "banner_syndie"


/obj/item/banner/red
	name = "red banner"
	icon_state = "banner-red"
	inhand_icon_state = "banner-red"
	desc = "A banner with the logo of the red deity."
	can_be_rolled = FALSE
	resistance_flags = FIRE_PROOF

/obj/item/banner/blue
	name = "blue banner"
	icon_state = "banner-blue"
	inhand_icon_state = "banner-blue"
	desc = "A banner with the logo of the blue deity."
	can_be_rolled = FALSE
	resistance_flags = FIRE_PROOF

//this is all part of one item set
/obj/item/clothing/head/helmet/plate/crusader
	name = "Crusader's Hood"
	desc = "A brownish hood."
	icon = 'icons/obj/clothing/head/chaplain.dmi'
	worn_icon = 'icons/mob/clothing/head/chaplain.dmi'
	icon_state = "crusader"
	inhand_icon_state = null
	w_class = WEIGHT_CLASS_NORMAL
	flags_inv = HIDEHAIR|HIDEEARS|HIDEFACE
	armor_type = /datum/armor/plate_crusader

/datum/armor/plate_crusader
	melee = 50
	bullet = 50
	laser = 50
	energy = 50
	bomb = 60
	fire = 60
	acid = 60

/obj/item/clothing/head/helmet/plate/crusader/blue
	icon_state = "crusader-blue"
	inhand_icon_state = null

/obj/item/clothing/head/helmet/plate/crusader/red
	icon_state = "crusader-red"
	inhand_icon_state = null

//Prophet helmet
/obj/item/clothing/head/helmet/plate/crusader/prophet
	name = "Prophet's Hat"
	desc = "A religious-looking hat."
	icon_state = null
	worn_icon = 'icons/mob/clothing/head/helmet.dmi'
	inhand_icon_state = null
	abstract_type = /obj/item/clothing/head/helmet/plate/crusader/prophet
	flags_1 = 0
	armor_type = /datum/armor/crusader_prophet
	worn_y_offset = 6

/datum/armor/crusader_prophet
	melee = 60
	bullet = 60
	laser = 60
	energy = 60
	bomb = 70
	bio = 50
	fire = 60
	acid = 60

/obj/item/clothing/head/helmet/plate/crusader/prophet/red
	icon_state = "prophet-red"
	inhand_icon_state = null

/obj/item/clothing/head/helmet/plate/crusader/prophet/blue
	icon_state = "prophet-blue"
	inhand_icon_state = null

//Structure conversion staff
/obj/item/godstaff
	name = "godstaff"
	desc = "It's a stick..?"
	icon = 'icons/obj/weapons/staff.dmi'
	icon_state = "godstaff-red"
	icon_angle = -45
	lefthand_file = 'icons/mob/inhands/weapons/staves_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/staves_righthand.dmi'
	var/conversion_color = "#ffffff"
	var/staffcooldown = 0
	var/staffwait = 30

/obj/item/godstaff/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(SHOULD_SKIP_INTERACTION(interacting_with, src, user))
		return NONE
	return ranged_interact_with_atom(interacting_with, user, modifiers)

/obj/item/godstaff/ranged_interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(staffcooldown + staffwait > world.time)
		return ITEM_INTERACT_BLOCKING

	user.visible_message(span_notice("[user] chants deeply and waves [user.p_their()] staff!"))
	if(do_after(user, 2 SECONDS, interacting_with))
		interacting_with.add_atom_colour(conversion_color, WASHABLE_COLOUR_PRIORITY) //wololo
	staffcooldown = world.time
	return ITEM_INTERACT_SUCCESS

/obj/item/godstaff/red
	icon_state = "godstaff-red"
	conversion_color = "#ff0000"

/obj/item/godstaff/blue
	icon_state = "godstaff-blue"
	conversion_color = "#0000ff"

/obj/item/clothing/gloves/plate
	name = "plate gauntlets"
	icon_state = "crusader"
	desc = "They're like gloves, but made of metal."
	siemens_coefficient = 0
	cold_protection = HANDS
	min_cold_protection_temperature = GLOVES_MIN_TEMP_PROTECT
	heat_protection = HANDS
	max_heat_protection_temperature = GLOVES_MAX_TEMP_PROTECT
	supports_variations_flags = NONE

/obj/item/clothing/gloves/plate/red
	icon_state = "crusader-red"

/obj/item/clothing/gloves/plate/blue
	icon_state = "crusader-blue"

/obj/item/clothing/shoes/plate
	name = "plate boots"
	desc = "Metal boots, they look heavy."
	icon_state = "crusader"
	w_class = WEIGHT_CLASS_NORMAL
	armor_type = /datum/armor/shoes_plate
	body_parts_covered = FEET|LEGS
	clothing_traits = list(TRAIT_NO_SLIP_WATER)
	cold_protection = FEET
	min_cold_protection_temperature = SHOES_MIN_TEMP_PROTECT
	heat_protection = FEET
	max_heat_protection_temperature = SHOES_MAX_TEMP_PROTECT

/datum/armor/shoes_plate
	melee = 50
	bullet = 50
	laser = 50
	energy = 50
	bomb = 60
	fire = 60
	acid = 60

/obj/item/clothing/shoes/plate/red
	icon_state = "crusader-red"

/obj/item/clothing/shoes/plate/blue
	icon_state = "crusader-blue"

/obj/item/claymore/weak
	desc = "This one is rusted."
	force = 24
	armour_penetration = 10

/obj/item/claymore/weak/make_stabby()
	AddComponent(/datum/component/alternative_sharpness, SHARP_POINTY, alt_continuous, alt_simple, -9)

/obj/item/claymore/weak/ceremonial
	desc = "A rusted claymore, once at the heart of a powerful scottish clan struck down and oppressed by tyrants, it has been passed down the ages as a symbol of defiance."
	force = 15
	block_chance = 30
	armour_penetration = 5

/obj/item/claymore/weak/ceremonial/make_stabby()
	AddComponent(/datum/component/alternative_sharpness, SHARP_POINTY, alt_continuous, alt_simple, -5)
