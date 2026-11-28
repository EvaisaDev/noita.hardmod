local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua")---@type utils

local function format_death_message(desc, caused_by)
	desc = GameTextGetTranslatedOrNot(desc)

	if caused_by and caused_by ~= 0 then
		local name = EntityGetName(caused_by)
		if type(name) == "string" and name:sub(1, 1) == "$" then
			name = GameTextGetTranslatedOrNot(name)
			desc = GameTextGet("$menugameover_causeofdeath_killer_cause", name, desc)
		end
	end

	return GameTextGet("$hardmod_cause", desc)
end

local function spent_perk(eid)
	for _,perk in pairs(EntityGetAllChildren(eid, "perk_entity") or {}) do
		local iconcomp = EntityGetFirstComponent(perk, "UIIconComponent")
		if iconcomp and ComponentGetValue2(iconcomp, "name") == "$perk_respawn" then
			ComponentSetValue2(iconcomp, "name", "$perk_respawn_spent")
			ComponentSetValue2(iconcomp, "icon_sprite_file", "data/ui_gfx/perk_icons/respawn_spent.png")
			break
		end
	end
end

function damage_received(damage, desc, caused_by, is_fatal)
	if not is_fatal then return end

	local count = tonumber(GlobalsGetValue("hardmod_extra_life_count")) or 0
	if count < 1 then return end

	local eid = GetUpdatedEntityID()
	local x, y = EntityGetTransform(eid)

	local dmc = EntityGetFirstComponent(eid, "DamageModelComponent")
	if not dmc then print("extra_life.lua -- No DamageModelComponent!!!") return end
	if GameHasFlagRun("ending_game_completed") or not ComponentGetValue2(dmc, "wait_for_kill_flag_on_death") then
		ComponentSetValue2(dmc, "wait_for_kill_flag_on_death", false)
		EntityRemoveComponent(eid, GetUpdatedComponentID())
		return
	end

	GlobalsSetValue("hardmod_extra_life_count", tostring(count - 1))

	local max_hp = ComponentGetValue2(dmc, "max_hp")
	utils.RemoveWoundedEffect(eid)
	ComponentSetValue2(dmc, "hp", math.min(4, max_hp))
	ComponentSetValue2(dmc, "invincibility_frames", 60)

	LoadGameEffectEntityTo(eid, "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/entities/effect_respawned.xml")

	EntityAddComponent2(eid, "LuaComponent", {
		_tags = "extra_life_iframe",
		script_damage_about_to_be_received = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/scripts/perks/extra_life_iframe.lua",
	})

	EntityAddComponent2(eid, "LuaComponent", {
		script_source_file = "mods/noita.hardmod/files/modules/vanilla_perk_rebalances/scripts/perks/extra_life_remove_iframe.lua",
		execute_every_n_frame = 30,
		remove_after_executed = true,
	})

	GamePrint("$logdesc_gamefx_respawn")
	GamePrintImportant("$logdesc_gamefx_respawn", format_death_message(desc, caused_by))
	GamePlaySound("data/audio/Desktop/event_cues.bank", "event_cues/heartbeat/create", x, y)

	spent_perk(eid)
end
