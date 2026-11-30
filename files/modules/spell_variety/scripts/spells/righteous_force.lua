local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils
dofile_once("mods/noita.hardmod/files/modules/spell_variety/scripts/damage_utils.lua")

local proj_id = GetUpdatedEntityID()
local x, y = EntityGetTransform(proj_id)
local proj_comp = EntityGetFirstComponentIncludingDisabled(proj_id, "ProjectileComponent")
if not proj_comp then return end

local mWhoShot = ComponentGetValue2(proj_comp, "mWhoShot")
if not EntityHasTag(mWhoShot, "player_unit") then return end

local holy_dmg = 0.4
local helpless_kills = tonumber(GlobalsGetValue("hardmod.judgement.kills", "0")) or 0
if helpless_kills >= 10 then
	EntityInflictDamage(mWhoShot, 0.04, "DAMAGE_HOLY", "$hardmod_spell_righteous_force_penalty", "NORMAL", 0, 0)
elseif helpless_kills > 0 then
	holy_dmg = 0.04 * (10 - helpless_kills)
end

local _holy_dmg = ComponentObjectGetValue2(proj_comp, "damage_by_type", "holy")
ComponentObjectSetValue2(proj_comp, "damage_by_type", "holy", _holy_dmg + holy_dmg)
