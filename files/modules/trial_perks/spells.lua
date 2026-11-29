local hooks = {}---@type spell_hooks

hooks.new_spells = {
	{
		id					= "HARDMOD_BLINK",
		insert_after 		= "SUPER_TELEPORT_CAST",
		author				= "$modder.dani2d",
		name				= "$hardmod_spell_blink_name",
		description			= "$hardmod_spell_blink_desc",
		sprite				= "mods/noita.hardmod/files/modules/trial_perks/gfx/ui_gfx/spells/blink.png",
		type				= ACTION_TYPE_UTILITY,
		spawn_probability 	= "0",
		spawn_requires_flag = "hardmod_cannot_spawn",
		price				= 400,
		mana				= 200,
		max_uses			= 10,
		indulgence_price    = 1000,
		never_unlimited		= true,
		action = function()
			c.fire_rate_wait = c.fire_rate_wait + 60
			if reflecting then return end

			local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua")
			local prev_cast_frame = utils.GetInternalInt(GetUpdatedEntityID(), "hardmod_blink_prev_cast_frame") or 0
			local current_frame = GameGetFrameNum()
			if current_frame - prev_cast_frame > 30 then
				add_projectile("mods/noita.hardmod/files/modules/trial_perks/entities/spells/blink.xml")
				utils.SetInternalInt(GetUpdatedEntityID(), "hardmod_blink_prev_cast_frame", current_frame)
			else
				local x, y = EntityGetTransform(GetUpdatedEntityID())
				GamePlaySound("data/audio/Desktop/items.bank", "magic_wand/not_enough_mana_for_action", x, y)
				add_projectile("data/entities/projectiles/deck/fizzle.xml")
			end
		end,
	},
	{
		id					= "HARDMOD_CHARMING_ARROW",
		insert_after		= "SUMMON_EGG",
		author 				= "modder.dani2d",
		name				= "$hardmod_spell_charming_arrow_name",
		description			= "$hardmod_spell_charming_arrow_desc",
		sprite				= "mods/noita.hardmod/files/modules/spell_variety/gfx/ui_gfx/spells/charming_arrow.png",
		related_projectiles	= { "mods/noita.hardmod/files/modules/spell_variety/entities/spells/charming_arrow.xml" },
		type				= ACTION_TYPE_PROJECTILE,
		spawn_probability	= "0",
		spawn_requires_flag = "hardmod_cannot_spawn",
		price 				= 270,
		indulgence_price    = 500,
		mana 				= 50,
		max_uses 			= 5,
		never_unlimited		= true,
		custom_xml_file 	= "mods/noita.hardmod/files/modules/spell_variety/entities/cards/card_charming_arrow.xml",
		action = function()
			c.fire_rate_wait = c.fire_rate_wait + 50
			-- c.spread_degrees = c.spread_degrees + 12
			add_projectile( "mods/noita.hardmod/files/modules/spell_variety/entities/spells/charming_arrow.xml" )
		end,
	},
}

return hooks
