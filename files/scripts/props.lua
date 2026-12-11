local props = {}


for _,path in ipairs(ModLuaFileGetAppends("mods/noita.hardmod/files/__props.lua")) do
	dofile_once(path)(props)
end

return props