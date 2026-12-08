local items = {}


for _,path in ipairs(ModLuaFileGetAppends("mods/noita.hardmod/files/__items.lua")) do
	dofile_once(path)(items)
end

return items