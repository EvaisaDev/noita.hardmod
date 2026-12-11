return function(hooks)
	hooks.pre_funcs[#hooks.pre_funcs+1] = function(data) ---@param data gold_drop_data
		if GameHasFlagRun("hardmod_blessed_blood_money") and EntityHasTag(data.entity, "hardmod_blessed") then
			data.blood_money_chance = data.blood_money_chance + 100
		end
	end
end