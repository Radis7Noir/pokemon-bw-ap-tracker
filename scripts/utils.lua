function has(item, amount)
    local count = Tracker:ProviderCountForCode(item)
    amount = tonumber(amount)
    if not amount then
        return count > 0
    else
        return count >= amount
    end
end


function dump_table(o, depth)
    if depth == nil then
        depth = 0
    end

    local ignore_keys = {
        encounter_by_method = true,
        dexsanity_pokemon = true,
        ut_compatibility = true,
        trade_data = true,
        seed = true,
    }

    if type(o) == 'table' then
        local tabs = ('\t'):rep(depth)
        local tabs2 = ('\t'):rep(depth + 1)
        local s = '{\n'
        for k, v in pairs(o) do
            local key_str = tostring(k)
            if not ignore_keys[key_str] then
                if type(k) ~= 'number' then
                    k = '"' .. k .. '"'
                end
                s = s .. tabs2 .. '[' .. k .. '] = ' .. dump_table(v, depth + 1) .. ',\n'
            end
        end
        return s .. tabs .. '}'
    else
        return tostring(o)
    end
end

function table_contains(table, element)
    for _, value in pairs(table) do
        if value == element then
            return true
        end
    end
    return false
end

function toggle_mapvariants()
    if has("season_control_vanilla") then
        Tracker:AddMaps("maps/seasons.json")
    else
        Tracker:AddMaps("maps/seasons_notvanilla.json")
	end
    if has("pokemon_black") then
        Tracker:AddMaps("maps/version.json")
    elseif has("pokemon_white") then
        Tracker:AddMaps("maps/version_w.json")
	end
    local formsanity = Tracker:FindObjectForCode("formsanity").AcquiredCount
    local shinyformsanity = Tracker:FindObjectForCode("shinyformsanity").AcquiredCount
    if formsanity > 0 or shinyformsanity > 0 then
        Tracker:AddLayouts("layouts/pokedex_form.json")
    else
        Tracker:AddLayouts("layouts/pokedex.json")
    end
    if has("route_13_rocks") then
        Tracker:AddMaps("maps/route_13_se_rocks.json")
    else
        Tracker:AddMaps("maps/route_13_se.json")
    end
    if has("route_13_wingulls") then
        Tracker:AddMaps("maps/route_13_sw_wingulls.json")
    else
        Tracker:AddMaps("maps/route_13_sw.json")
    end
    if has("route_13_boulder") then
        Tracker:AddMaps("maps/route_13_n_boulder.json")
    else
        Tracker:AddMaps("maps/route_13_n.json")
    end
    if has("add_cave_connection_true") then
        Tracker:AddMaps("maps/wellspring_challengers_rocks.json")
    else
        Tracker:AddMaps("maps/wellspring_challengers.json")
    end
    if has("dreamyard_basement_rocks_true") then
        Tracker:AddMaps("maps/dreamyard_basement_rocks.json")
    else
        Tracker:AddMaps("maps/dreamyard_basement.json")
    end
    if has("dreamyard_boulder_north") then
        Tracker:AddMaps("maps/dreamyard_boulder.json")
    else
        Tracker:AddMaps("maps/dreamyard.json")
    end
    if has("dragonspiral_tower_extra_boulder_true") then
        Tracker:AddMaps("maps/dragonspiral_tower_2f_boulder.json")
    else
        Tracker:AddMaps("maps/dragonspiral_tower_2f.json")
    end
    if has("victory_road_4f_boulder_strength") then
        Tracker:AddMaps("maps/victory_road_4f_boulder.json")
    else
        Tracker:AddMaps("maps/victory_road_4f.json")
    end
    if has("giant_chasm_cut_trees_true") then
        Tracker:AddMaps("maps/giant_chasm_crater_trees.json")
    else
        Tracker:AddMaps("maps/giant_chasm_crater.json")
    end
    if has("pinwheel_forest_access_cut") then
        Tracker:AddMaps("maps/pinwheel_forest_trees.json")
    else
        Tracker:AddMaps("maps/pinwheel_forest.json")
    end
    if has("add_pass_true") then
        Tracker:AddMaps("maps/village_bridge_pass.json")
    else
        Tracker:AddMaps("maps/village_bridge.json")
    end
    if has("add_ssticket_true") then
        Tracker:AddMaps("maps/p2lab_undella_ticket.json")
    else
        Tracker:AddMaps("maps/p2lab_undella.json")
    end
end

function toggle_mistralton_n()
    local suffix = ""
    if has("pokemon_white") then
        suffix = suffix .. "_w"
    end
    if has("add_pass_true") then
        suffix = suffix .. "_pass"
    end

    Tracker:AddMaps("maps/mistralton"..suffix..".json")
end

function toggle_libertyferry()
    if has("add_ssticket_true") and has("catchdefeatvictini") then
        Tracker:AddMaps("maps/liberty_garden_ticket.json")
    else
        Tracker:AddMaps("maps/liberty_garden.json")
	end
    updateMap()
end

function toggle_keyitemgrid()    
    local suffix = ""
    if has("dynamic_version") then
        suffix = suffix .. "_dynamic"
    elseif has("pokemon_white") then
        suffix = suffix .. "_w"
    end
    if has("add_cave_connection_true") or has("dreamyard_basement_rocks_true") or has("route_13_rocks") then
        suffix = suffix .. "_rocksmash"
    end
    if has("add_pass_true")then
        suffix = suffix .. "_pass"
    end
    if has("add_ssticket_true")then
        suffix = suffix .. "_ticket"
    end

    Tracker:AddLayouts("layouts/items/items"..suffix..".json")

end

function toggle_goal()
    local suffix = ""
    if has("pokemon_white") then
        suffix = suffix .. "_w"
	end

    if has("goal_champion_on") then
        suffix = suffix .. "_champion"
	end

    if has("goal_cynthia_on") then
        suffix = suffix .. "_cynthia"
	end

    if has("goal_tmhm_hunt_on") then
        suffix = suffix .. "_tmhmhunt"
	end

    if has("goal_seven_sages_hunt_on") then
        suffix = suffix .. "_sevensageshunt"
	end

    if has("goal_legendary_hunt_on") then
        suffix = suffix .. "_legendaryhunt"
	end

	Tracker:AddLayouts("layouts/events/events"..suffix..".json")
end

function toggle_seasongrid()   
    local suffix = ""
    if has("season_control_randomized") then
        suffix = suffix .. "_seasons"
    end
	
    Tracker:AddLayouts("layouts/tracker"..suffix..".json")
end

function toggle_splitmap()
    if has("splitmap_off") then
        Tracker:AddLayouts("layouts/tabs_single.json")
    elseif has("splitmap_on") then
        Tracker:AddLayouts("layouts/tabs_split.json")
    elseif has("splitmap_reverse") then
        Tracker:AddLayouts("layouts/tabs_reverse.json")
    end
end

-- only swap when it changes, re-adding every time lags
DEXSEARCH_FORM_LAYOUT = "layouts/dexsearch/dexsearch_form.json"

function toggle_dexsearch_form()
    local dex = getDigits("dexsearch_digit1", "dexsearch_digit2", "dexsearch_digit3")
    local layout = "layouts/dexsearch/dexsearch_form.json"
    if FORM_SEARCH[dex] then
        layout = "layouts/dexsearch/dexsearch_form_" .. dex .. ".json"
    end
    if layout ~= DEXSEARCH_FORM_LAYOUT then
        DEXSEARCH_FORM_LAYOUT = layout
        Tracker:AddLayouts(layout)
    end
end

function getDigits(code1, code2, code3)
    return (Tracker:FindObjectForCode(code1).CurrentStage or 0) * 100
         + (Tracker:FindObjectForCode(code2).CurrentStage or 0) * 10
         + (Tracker:FindObjectForCode(code3).CurrentStage or 0)
end

function syncHostedFromBase(code)
    Tracker:FindObjectForCode(code.."_hosted").Active = Tracker:FindObjectForCode(code).Active
end

function syncBaseFromHosted(code)
    local base = code:gsub("_hosted", "")
    Tracker:FindObjectForCode(base).Active = Tracker:FindObjectForCode(code).Active
end