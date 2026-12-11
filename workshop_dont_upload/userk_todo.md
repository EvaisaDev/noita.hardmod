# todo

## General
- add individual perk window to eperk inspector
- switch Spells Materialised to directly read mouse inputs rather than rely on throw script_shot nonsense
- rework physics damage again
  - should be viable, but not easy one-shotting everything in second floor consistently?
  - specifics can be hammered out later, would just like it to be viable damage without being too powerful
- Add Parallel Parity module
- Improve mobility options besides just small tp?
	- Added a guaranteed Hastium basin in stage 2, but its not a consistent solution- its a strong but limited solution
  - Yui has also improved Hook Bolt to be useable
- remove item immunities perk if apotheosis is enabled?
- fix zerk strat (i have a plan :> (concrete))
- move food poisoning immunity to EYV and make sure it works with vomit eperk
- make shit perk border chunkier?
- make passive spells always active in item slots with Spells materialised
- fix Tannerkivi not working with Amplified Items
  - Move up relevant components to core item level?
- immunities feel too unreliable?
  - Make immunities grant resistance in addition to immunity, resistance acts as a fallback for when Aave disables immunities
    - Need to rework Amplified Items a bit to make it work with this, integrate a new amplified items tags
  - Rework Exploding Corpses explosions to not harm the player regardless of Explosion Immunity using `ragdoll_effect="CUSTOM_RAGDOLL_ENTITY"` and `ragdoll_effect_custom_entity_file`
  - Disable Electricity's charge stuff when immunity is gone?
- remove berserkium from iron stomach block
- add shift cooldown indicator to qol
- make glimmers work on plasma lasers
- make glimmers provide no practical benefit to a wand?
  - if do this, then add some altar or method to permanently infuse a wand with a glimmer? either as an AC or something else
- re-add diminution Aave but as new grey form
- tinker zone item from HM item shop
  - idea 1: On use, creates a cute mini structure with a large-ish tinker zone that when "damaged" enough in some way, loses its tinker zone
  - idea 2: On use, creates a tinker circle that disappears once you have exited it (does not disappear if you haven't entered it)
  - idea 3: Just give Kammi a temporary tinker zone and sell kammi
- make Boomerang Spells perk negate all self-harm
- spawn rates/aura size of vulnerability Aave feels excessive


## Enemy Perk Ideas
- Mass Chaotic Polymorph on death
  - Chaotically polymorphs all creatures in a large area on death
- Armed
  - Enemy spawns with a random wand that shatters on death
  - Wands are from a premade list
  - 50% of spells are dropped on death?
- Drain Field
  - Drains mana from your wands in an area
- Blinding Curser
  - only applies once?
- Aura that destroys projectiles if its been inside of it for 1 second
- thundercharge on death
- flummox projectiles 13~15s
- swapper projectiles
- extra projectiles
- iframes
- some stuff with darkness?
- mini meat realm
- blinding projectiles ~8s
- projectile-attracting projectiles
- status ailment projectile summon
- "untethered" eperk for houre
- sum fuckin larpa bullshit
- improve icons for low/high grab biome mods

## bugs
- Snail module crashes?
  - cause: cause has been found, reimplementation of snail module will resolve the issue
- HM basin changes do not apply to final stage
- Bug report, 23/11/26
  - Got a bug with inventory bags mod on latest version, worked fine before.
    
    Was normal in the first biome, got the damage field perk in HM (no clue if relevant), picked up a wand in second biome. When I tried to take it out - it just disappeared. After trying to take one of the old wands, it ate it too and gave me the floating hands from hand statue mob. They killed a couple of mobs, was funny.
    
    Did a mod restart. Wands didn't come back. Was 1 left in the storage, ate it too. Then I tried to take out a potion, which disappeared as well. Instead got like 3 sets of those floating hands that killed me this time, was much less funny.

    Also, met the infected hamis, it has "fair mod" written all over it. 
- Make on-hit effects explosion stuff support not trigger on entities not hit by the explosion (account for FF accordingly)
- Amplified Items not working on Thunderstone?
  - May be from other mods, may also just be AT not applying its effects immediately on pickup, this should be fixed
  - I am planning an internal rework for how this perk functions, so I'll handle this then
- AFA on a wand skips Slow But Steady RT
- sky/hell shop items do not appear within the first loop
- price text offset for holy mountain item shop is inaccurate
- demote spell forgets to remove 1 capacity from the spell

## Compatibility
- Apply Glimmer changes to modded glimmers
- Spell Gems don't work on spells in advanced inv?

## Spell Issues
### These are not things I intend to change on my own, but with the consultation of Yui and the other devs in #noita-coommunity-collab
- Plasma does miserable damage
- linear arc is less damage for more mana than add damage
- ASE spell has 5 charges
- freeze charge is rough atm, perhaps should just be higher price + make more enemies freeze/melee immune?
- arrow is too strong? (reporter is playing with other mods, should approach critically)