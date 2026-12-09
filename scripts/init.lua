Tracker.AllowDeferredLogicUpdate = true

-- Items
Tracker:AddItems("items/events.json")
Tracker:AddItems("items/events_hosted.json")
Tracker:AddItems("items/pokemon_caught.json")
Tracker:AddItems("items/pokemon_seen.json")
Tracker:AddItems("items/pokemon_shiny.json")
Tracker:AddItems("items/pokemon_form.json")
Tracker:AddItems("items/items.json")
Tracker:AddItems("items/options.json")
Tracker:AddItems("items/shortcuts.json")

-- Logic
ScriptHost:LoadScript("scripts/utils.lua")
ScriptHost:LoadScript("scripts/pokesearch.lua")
ScriptHost:LoadScript("scripts/logic/logic.lua")
ScriptHost:LoadScript("scripts/logic/dexsanity.lua")

-- Maps
Tracker:AddMaps("maps/overworld.json")
Tracker:AddMaps("maps/version.json")
Tracker:AddMaps("maps/seasons.json")
Tracker:AddMaps("maps/pokedex.json")
Tracker:AddMaps("maps/maps.json")
Tracker:AddMaps("maps/wellspring_challengers.json")
Tracker:AddMaps("maps/dreamyard_basement.json")
Tracker:AddMaps("maps/dreamyard.json")
Tracker:AddMaps("maps/dragonspiral_tower_2f.json")
Tracker:AddMaps("maps/victory_road_4f.json")
Tracker:AddMaps("maps/route_13_n.json")
Tracker:AddMaps("maps/route_13_sw_wingulls.json")
Tracker:AddMaps("maps/route_13_se.json")
Tracker:AddMaps("maps/giant_chasm_crater.json")
Tracker:AddMaps("maps/pinwheel_forest.json")
Tracker:AddMaps("maps/village_bridge.json")
Tracker:AddMaps("maps/mistralton.json")
Tracker:AddMaps("maps/p2lab_undella.json")
Tracker:AddMaps("maps/liberty_garden.json")

-- Locations
Tracker:AddLocations("locations/goal_locations.json")
Tracker:AddLocations("locations/locations.json")
Tracker:AddLocations("locations/access.json")
Tracker:AddLocations("locations/pokedex.json")
Tracker:AddLocations("locations/dexsanity.json")
Tracker:AddLocations("locations/encounters.json")
Tracker:AddLocations("locations/submaps.json")
Tracker:AddLocations("locations/remaining_sanities.json")

-- Layout
Tracker:AddLayouts("layouts/pokedex.json")
Tracker:AddLayouts("layouts/items/items.json")
Tracker:AddLayouts("layouts/items/evo_enc_items.json")
Tracker:AddLayouts("layouts/tracker.json")
Tracker:AddLayouts("layouts/broadcast.json")
Tracker:AddLayouts("layouts/settings.json")
Tracker:AddLayouts("layouts/events/events.json")
Tracker:AddLayouts("layouts/tabs_single.json")
Tracker:AddLayouts("layouts/submaps.json")
Tracker:AddLayouts("layouts/dexsearch.json")
Tracker:AddLayouts("layouts/dexsearch/dexsearch_form.json")
Tracker:AddLayouts("layouts/quick_settings.json")
Tracker:AddLayouts("layouts/seasons.json")

-- AutoTracking for Poptracker
ScriptHost:LoadScript("scripts/autotracking.lua")

-- Watches
ScriptHost:AddWatchForCode("goal", "goal_champion", toggle_goal)
ScriptHost:AddWatchForCode("goal2", "goal_cynthia", toggle_goal)
ScriptHost:AddWatchForCode("goal3", "goal_tmhm_hunt", toggle_goal)
ScriptHost:AddWatchForCode("goal4", "goal_seven_sages_hunt", toggle_goal)
ScriptHost:AddWatchForCode("goal5", "goal_legendary_hunt", toggle_goal)
ScriptHost:AddWatchForCode("game_version3", "game_version", toggle_goal)
ScriptHost:AddWatchForCode("season_control", "season_control", toggle_mapvariants)
ScriptHost:AddWatchForCode("game_version", "game_version", toggle_mapvariants)
ScriptHost:AddWatchForCode("formsanity", "formsanity", toggle_mapvariants)
ScriptHost:AddWatchForCode("shinyformsanity", "shinyformsanity", toggle_mapvariants)
ScriptHost:AddWatchForCode("route_13_roadblocks2", "route_13_roadblocks", toggle_mapvariants)
ScriptHost:AddWatchForCode("dreamyard_basement_rocks2", "dreamyard_basement_rocks", toggle_mapvariants)
ScriptHost:AddWatchForCode("add_cave_connection2", "add_cave_connection", toggle_mapvariants)
ScriptHost:AddWatchForCode("dreamyard_boulder", "dreamyard_boulder", toggle_mapvariants)
ScriptHost:AddWatchForCode("dragonspiral_tower_extra_boulder", "dragonspiral_tower_extra_boulder", toggle_mapvariants)
ScriptHost:AddWatchForCode("victory_road_4f_boulder", "victory_road_4f_boulder", toggle_mapvariants)
ScriptHost:AddWatchForCode("giant_chasm_cut_trees", "giant_chasm_cut_trees", toggle_mapvariants)
ScriptHost:AddWatchForCode("pinwheel_forest_access", "pinwheel_forest_access", toggle_mapvariants)
ScriptHost:AddWatchForCode("add_ssticket2", "add_ssticket", toggle_mapvariants)
ScriptHost:AddWatchForCode("add_ssticket3", "add_ssticket", toggle_libertyferry)
ScriptHost:AddWatchForCode("catchdefeatvictini2", "catchdefeatvictini", toggle_libertyferry)
ScriptHost:AddWatchForCode("add_pass3", "add_pass", toggle_mapvariants)
ScriptHost:AddWatchForCode("add_pass2", "add_pass", toggle_mistralton_n)
ScriptHost:AddWatchForCode("game_version4", "game_version", toggle_mistralton_n)
ScriptHost:AddWatchForCode("splitmap", "splitmap", toggle_splitmap)
ScriptHost:AddWatchForCode("season_control_randomized", "season_control_randomized", toggle_seasongrid)
ScriptHost:AddWatchForCode("dexsanity", "dexsanity", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("game_version2", "game_version", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("add_ssticket", "add_ssticket", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("add_pass", "add_pass", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("add_cave_connection", "add_cave_connection", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("dreamyard_basement_rocks", "dreamyard_basement_rocks", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("route_13_roadblocks", "route_13_roadblocks", toggle_keyitemgrid)
ScriptHost:AddWatchForCode("encounter_tracking", "encounter_tracking", updatePokemon)
ScriptHost:AddWatchForCode("search_active", "search_active", searchMon)
ScriptHost:AddWatchForCode("search_reset_complete", "search_reset_complete", searchReset)
ScriptHost:AddWatchForCode("dexsearch_digit1", "dexsearch_digit1", toggle_dexsearch_form)
ScriptHost:AddWatchForCode("dexsearch_digit2", "dexsearch_digit2", toggle_dexsearch_form)
ScriptHost:AddWatchForCode("dexsearch_digit3", "dexsearch_digit3", toggle_dexsearch_form)
ScriptHost:AddWatchForCode("hint_tracking", "hint_tracking", toggleHints)
ScriptHost:AddWatchForCode("slotdigit_1", "slotdigit_1", updateSlot)
ScriptHost:AddWatchForCode("slotdigit_2", "slotdigit_2", updateSlot)
ScriptHost:AddWatchForCode("slotdigit_3", "slotdigit_3", updateSlot)

-- Pokésearch Red Cancel Button Watch
for dex = 1, 649 do
    local searchid = string.format("pokesearch_%d_%d_%d", dex // 100, (dex // 10) % 10, dex % 10)
    ScriptHost:AddWatchForCode("pokesearch_watch_" .. dex, searchid, pokesearchShortcut)
end

-- Event Location Syncs
for _, code in ipairs(FLAG_EVENT_CODES) do
    if code ~= "dummy" then
    ScriptHost:AddWatchForCode(code, code, syncHostedFromBase)
    ScriptHost:AddWatchForCode(code.."_hosted", code.."_hosted", syncBaseFromHosted)
    end
end

-- Maual Event Syncs
for _, code in ipairs(MANUAL_EVENT_CODES) do
    ScriptHost:AddWatchForCode(code, code, syncHostedFromBase)
    ScriptHost:AddWatchForCode(code.."_hosted", code.."_hosted", syncBaseFromHosted)
end