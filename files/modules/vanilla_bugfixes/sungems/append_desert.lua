dofile_once("data/scripts/director_helpers.lua")
dofile_once("data/scripts/biome_scripts.lua")
dofile_once("data/scripts/lib/utilities.lua")
for i = 1, 20 do
	print("APPEND APPENDED")
end

RegisterSpawnFunction( 0xff31d0b4, "spawn_rock1" )
RegisterSpawnFunction( 0xffadd0b4, "spawn_rock2" )
RegisterSpawnFunction( 0xffad5cb4, "spawn_prize" )

function spawn_rock1(x, y)
	print("SPAWNING SUNGEM")
	if HasFlagPersistent( "progress_sun" ) then
		EntityLoad( "data/entities/props/physics_sun_rock.xml", x, y )
	end
end

function spawn_rock2(x, y)
	print("SPAWNING DARK SUNGEM")
	if HasFlagPersistent( "progress_darksun" ) then
		EntityLoad( "data/entities/props/physics_darksun_rock.xml", x, y )
	end
end

function spawn_prize(x, y)
	print("SPAWNING GIGA BH")
	if ( HasFlagPersistent( "progress_sun" ) and HasFlagPersistent( "progress_darksun" ) ) and ( HasFlagPersistent( "card_unlocked_black_hole" ) == false ) then
		CreateItemActionEntity( "BLACK_HOLE_GIGA", x, y )
	end
end