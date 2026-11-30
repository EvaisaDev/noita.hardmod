local utils = dofile_once( "mods/noita.hardmod/lib/utilities.lua" ) ---@type utils

local EFFECT_DURATION = 7200

local effect = GetUpdatedEntityID()
local owner = EntityGetRootEntity(effect)
local x, y = EntityGetTransform(owner)

local infatuate = true

-- if the entity is already berserk, don't infatuate them
if GameGetGameEffectCount( owner, "BERSERK" ) > 0 then
	infatuate = false
end

-- if the entity had been infatuated before, make them berserk instead
local was_infatuated_before = utils.GetInternalBool(owner, "hardmod_was_infatuated")
if was_infatuated_before then
	make_berserk = true
end
utils.SetInternalBool(owner, "hardmod_was_infatuated", true)

-- register the player as the object of their lust
local player = EntityGetClosestWithTag(x, y, "player_unit")
if not player then return end
utils.SetInternalInt(owner, "hardmod_infatuated_with", player)

-- give entities a chance to resist infatuation and turn berserk instead, based on (mainly) their max HP
local is_shop_guardian = EntityHasTag(owner, "necromancer_shop")
local hosts_ira = EntityHasTag(owner, "felcesis_possessed")
if is_shop_guardian or hosts_ira then
	make_berserk = true
else
	local dcomp = EntityGetFirstComponentIncludingDisabled(owner, "DamageModelComponent" )
	if dcomp then
		local hp = ComponentGetValue2( dcomp, "hp" )
		local max_hp = ComponentGetValue2( dcomp, "max_hp" )

		-- creatures with 10 max hp have 5% base chance to resist; creatures with 500+ max hp have 20% base chance to resist
		local base_chance = math.min( utils.Remap(max_hp, 0.04, 20, 5, 20), 25 )

		-- multiply base chance by 1.0 when at 100% hp, or by 0.1 when at 0% hp
		local percent_chance_to_backfire = utils.Remap( ( 1.0 / max_hp ) * hp, 1, 0, base_chance, 0 )
		SetRandomSeed(-owner+x, owner-y)
		if Random(1, 100) < percent_chance_to_backfire then
			make_berserk = true
		end
	end
end

-- if another creature was infatuated already, 80% chance for them to become jealous and turn berserk
local others = EntityGetInRadiusWithTag(x, y, 220, "enemy")
if others and #others > 1 then
	for i,other in ipairs( others ) do
		local other_infat_effect = utils.EntityGetChildByName(other, "hardmod.infatuated")
		if other ~= owner and other % 5 ~= 0 and other_infat_effect then
			EntityKill(other_infat_effect)
			LoadGameEffectEntityTo(other, "data/entities/misc/effect_berserk.xml", true)
		end
	end
end

-- disable bosses from being infatuated
local is_boss = EntityGetComponentIncludingDisabled(owner, "BossHealthBarComponent")
if is_boss then
	make_berserk = true
end

if make_berserk then
	LoadGameEffectEntityTo(owner, "data/entities/misc/effect_berserk.xml")
	infatuate = false
end

if infatuate then
	-- apply the player status if it doesn't exist already
	local player_infat_status = utils.EntityGetChildByName(player, "hardmod.infatuation")
	if player_infat_status == nil then
		player_infat_status = LoadGameEffectEntityTo(player, "mods/noita.hardmod/files/modules/spell_variety/entities/status_effects/status_infatuation.xml")
	end

	-- reset the status effect's timers
	local ge_comp = EntityGetFirstComponentIncludingDisabled(player_infat_status, "GameEffectComponent")
	if ge_comp ~= nil then
		ComponentSetValue2(ge_comp, "frames", EFFECT_DURATION)
	end
	local lt_comp = EntityGetFirstComponentIncludingDisabled(player_infat_status, "LifetimeComponent")
	if lt_comp ~= nil then
		ComponentSetValue2(lt_comp, "kill_frame", GameGetFrameNum() + EFFECT_DURATION)
	end
else
	ComponentSetValue2(EntityGetFirstComponentIncludingDisabled(effect, "GameEffectComponent"), "frames", 1)
end
