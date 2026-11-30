
function item_pickup( entity_item, entity_who_picked, name )
	local x, y = EntityGetTransform(entity_item)
	CreateItemActionEntity("HARDMOD_CHARMING_ARROW", x, y)
end

function physics_body_modified( is_destroyed )
	local x, y = EntityGetTransform(GetUpdatedEntityID())
	CreateItemActionEntity("HARDMOD_CHARMING_ARROW", x, y)
end
