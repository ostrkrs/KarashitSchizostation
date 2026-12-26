/obj/item/banner
	name = "banner"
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
	if(can_be_rolled)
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

///Flag variants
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

///Corporate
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

///CTF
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

///Desk
/obj/item/banner/desk
	name = "desk flag"
	icon_state = "deskflag"
	inhand_icon_state = null
	custom_fire_overlay = null
	force = 0
	w_class = WEIGHT_CLASS_SMALL
	can_be_rolled = FALSE

/obj/item/banner/desk/solstice_reach
	name = "Solstice Reach desk flag"
	desc = "The official flag of Solstice Reach corporation."
	icon_state = "deskflag_solstice_reach"

/obj/item/banner/desk/nanotrasen
	name = "NanoTrasen desk flag"
	desc = "The official flag of NanoTrasen corporation."
	icon_state = "deskflag_nanotrasen"

/obj/item/banner/desk/syndicate
	name = "Syndicate desk flag"
	desc = "The \"official\" flag of Syndicate."
	icon_state = "deskflag_syndicate"

/obj/item/banner/desk/uca
	name = "UCA desk flag"
	desc = "The official government flag of United Continents of America."
	icon_state = "deskflag_uca"

/obj/item/banner/desk/eiec
	name = "EIEC desk flag"
	desc = "The official government flag of Concordia."
	icon_state = "deskflag_eiec"

/obj/item/banner/desk/eur
	name = "EUR desk flag"
	desc = "The official government flag of European Unity Ralliance."
	icon_state = "deskflag_eur"

/obj/item/banner/desk/apa
	name = "APA desk flag"
	desc = "The official government flag of Asia-Pacific Alliance."
	icon_state = "deskflag_apa"
