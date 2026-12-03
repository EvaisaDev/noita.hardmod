local utils = dofile_once("mods/noita.hardmod/lib/utilities.lua") ---@type utils

-- when the ring breaks, create the portal
function death(damage_type_bit_field, damage_message, entity_thats_responsible, drop_items)
	local ring = GetUpdatedEntityID()
	local x, y = EntityGetTransform(ring)
	local portal = EntityLoad("mods/noita.hardmod/files/modules/holy_mountain_items/entities/portal.xml", x, y)

	if not portal then return end
	local tele_comp = EntityGetFirstComponentIncludingDisabled(portal, "TeleportComponent")
	if not tele_comp then return end
	local pw_x,pw_y = GetParallelWorldPosition(x, y)
	local ww,wh = BiomeMapGetSize()
	local raw_pw_x,raw_pw_y = pw_x * ww * 512, pw_y * wh * 512

	local levels = {
		25 - wh, --above 1 HM7
		-3, --mountain altar
		2, --HM1
		5, --HM2
		9, --HM3
		12, --HM4
		16, --HM5
		20, --HM6
		25, --HM7
	}

	pw_y = pw_y - raw_pw_y

	local y_chunk_level = math.floor(y/512)
	local target_level
	print(y_chunk_level)
	for i,stage_boundary in ipairs(levels) do
		if stage_boundary >= y_chunk_level then break end
		target_level = levels[i]
	end
	local offset_x,offset_y
	if target_level == -3 then
		offset_x,offset_y = 778,375
	elseif target_level == levels[1] or target_level == levels[#levels] then
		offset_x,offset_y = 2590,386
	else
		offset_x,offset_y = -2,386
	end

	target_level = (target_level * 512) + raw_pw_y
	local target_x,target_y = offset_x + raw_pw_x, target_level + offset_y

	--2590
	ComponentSetValue2(tele_comp, "target", target_x, target_y)
	EntitySetComponentIsEnabled(portal, tele_comp, true)
end