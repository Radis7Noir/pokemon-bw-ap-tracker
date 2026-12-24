SLOT_CODES = {
    version = {
        code = "game_version",
        mapping = {
            ["black"] = 0,
            ["white"] = 1,
            ["dynamic"] = 2,
        }
    },
    shuffle_badges = {
        code = "shuffle_badges",
        mapping = {
            ["vanilla"]  = 0,
            ["shuffle"]  = 1,
            ["anything"] = 2,
        }
    },
    shuffle_tm_hm = {
        code = "shuffle_tms",
        mapping = {
            ["shuffle"]  = 0,
            ["hm_with_badge"]  = 1,
            ["anything"] = 2,
        }
    },
    season_control = {
        code = "season_control",
        mapping = {
            ["vanilla"]    = 0,
            ["changeable"] = 1,
            ["randomized"] = 2,
        }
    },
    starting_season = {
        code = "starting_season",
        mapping = {
            ["Spring"] = 0,
            ["Summer"] = 1,
            ["Autumn"] = 2,
            ["Winter"] = 3,
        }
    },
    starting_town = {
        code = "starting_town",
        mapping = {
            ["Nuvema Town"]     = 0,
            ["Accumula Town"]   = 1,
            ["Striaton City"]   = 2,
            ["Nacrene City"]    = 3,
            ["Castelia City"]   = 4,
            ["Nimbasa City"]    = 5,
            ["Driftveil City"]  = 6,
            ["Mistralton City"] = 7,
            ["Icirrus City"]    = 8,
            ["Opelucid City"]   = 9,
            ["Lacunosa Town"]   = 10,
            ["Undella Town"]    = 11,
        }
    },
    hm_badge_requirement = { code = { "hm01cut", "hm03surf", "hm04strength", "hm05waterfall", "hm06dive", "tm94rocksmash" } },
    hm_without_teaching = { code = "hm_no_teaching" },
    add_cave_connection = { code = "add_cave_connection" },
    add_pass = { code = "add_pass" },
    add_ss_ticket = { code = "add_ssticket" },
    dragonspiral_tower_extra_boulder = { code = "dragonspiral_tower_extra_boulder" },
    dreamyard_basement_rocks = { code = "dreamyard_basement_rocks" },
    giant_chasm_cut_trees = { code = "giant_chasm_cut_trees" },
    dreamyard_boulder = {
        code = "dreamyard_boulder",
        mapping = {
            ["south"] = 0,
            ["north"] = 1,
        }
    },
    pinwheel_forest_access = {
        code = "pinwheel_forest_access",
        mapping = {
            ["loot_sack_or_lenora"] = 0,
            ["loot_sack_or_cut"]    = 1,
            ["loot_sack"]           = 2,
        }
    },
    route_13_roadblocks = {
        code = "route_13_roadblocks",
        mapping = {
            ["vanilla"]                = 0,
            ["wingulls"]               = 1,
            ["wingulls_boulder"]       = 2,
            ["wingulls_boulder_rocks"] = 3,
            ["boulder_rocks"]          = 4,
            ["boulder"]                = 5,
            ["rocks"]                  = 6,
        }
    },
    victory_road_4f_boulder = {
        code = "victory_road_4f_boulder",
        mapping = {
            ["vanilla"]           = 0,
            ["strength_required"] = 1,
        }
    },
}

LIST_CODES = {
    goal = {
        master = "pokemon_master",
        values = {
            ["ghetsis"]          = "goal_ghetsis",
            ["champion"]         = "goal_champion",
            ["cynthia"]          = "goal_cynthia",
            ["cobalion"]         = "goal_cobalion",
            ["tmhm_hunt"]        = "goal_tmhm_hunt",
            ["seven_sages_hunt"] = "goal_seven_sages_hunt",
            ["legendary_hunt"]   = "goal_legendary_hunt",
        }
    },
    modify_logic = {
        values = {
            ["require flash"]           = "require_flash",
            ["require dowsing machine"] = "require_dowsingmchn",
            ["consider evolutions"]     = "consider_evolutions",
            ["consider static pokemon"] = { "consider_statics", "static_visibility" },
            ["consider trades"]         = { "consider_trades", "trade_visibility" },
            ["consider form change"]    = "consider_form_changes",
            ["consider trainers"]       = "consider_trainers",
        }
    },
    adjust_levels = {
        stages = {
            ["wild by distance"]    = { "adjust_wilds", 1 },
            ["wild by sphere"]      = { "adjust_wilds", 2 },
            ["trainer by distance"] = { "adjust_trainers", 1 },
            ["trainer by sphere"]   = { "adjust_trainers", 2 },
        }
    },
    randomize_wild_pokemon = {
        values = {
            ["randomize"] = "randomize_wild",
        }
    },
    randomize_static_pokemon = {
        values = {
            ["randomize"] = "randomize_static",
        }
    },
    randomize_legendary_pokemon = {
        values = {
            ["randomize"] = "randomize_legendary",
        }
    },
    dark_areas = {
        values = {
            ["Striaton Gym"]                = "dark_areas_striaton_gym",
            ["Nacrene Gym"]                 = "dark_areas_nacrene_gym",
            ["Castelia Gym"]                = "dark_areas_castelia_gym",
            ["Nimbasa Gym"]                 = "dark_areas_nimbasa_gym",
            ["Driftveil Gym"]               = "dark_areas_driftveil_gym",
            ["Mistralton Gym"]              = "dark_areas_mistralton_gym",
            ["Icirrus Gym"]                 = "dark_areas_icirrus_gym",
            ["Opelucid Gym"]                = "dark_areas_opelucid_gym",
            ["Dreamyard Basement"]          = "dark_areas_dreamyard_basement",
            ["Wellspring Cave 1F"]          = "dark_areas_wellspring_cave_1f",
            ["Wellspring Cave B1F"]         = "dark_areas_wellspring_cave_b1f",
            ["Pinwheel Forest"]             = "dark_areas_pinwheel_forest",
            ["Relic Castle Pre-Sand Room"]  = "dark_areas_relic_castle_pre",
            ["Relic Castle Post-Sand Room"] = "dark_areas_relic_castle_post",
            ["Cold Storage"]                = "dark_areas_cold_storage",
            ["Mistralton Cave"]             = "dark_areas_mistralton_cave",
            ["Guidance Chamber"]            = "dark_areas_guidance_chamber",
            ["Chargestone Cave"]            = "dark_areas_chargestone_cave",
            ["Celestial Tower"]             = "dark_areas_celestial_tower",
            ["Twist Mountain"]              = "dark_areas_twist_mountain",
            ["Dragonspiral Tower"]          = "dark_areas_dragonspiral_tower",
            ["Challengers Cave"]            = "dark_areas_challengers",
            ["Victory Road"]                = "dark_areas_victory_road",
            ["Giant Chasm"]                 = "dark_areas_giant_chasm",
        }
    },
    cynthia_requirement = {
        values = {
            ["Ghetsis"] = "cynthia_ghetsis_requirement",
        }
    },
}

DICT_CODES = {
    requirement_counts = {
        ["Badge Gates Badges"]    = { "badge_gates_badges_count", "badge_gates_requirement", "Badges" },
        ["Badge Gates Gyms"]      = { "badge_gates_gyms_count",   "badge_gates_requirement", "Gyms" },
        ["Badge Gates HMs"]       = { "badge_gates_hms_count",   "badge_gates_requirement", "HMs" },
        ["Badge Gates TMs"]       = { "badge_gates_tms_count",   "badge_gates_requirement", "TMs" },
        ["Pokemon League Badges"] = { "pokemon_league_badges_count", "pokemon_league_requirement", "Badges" },
        ["Pokemon League Gyms"]   = { "pokemon_league_gyms_count",   "pokemon_league_requirement", "Gyms" },
        ["Pokemon League HMs"]    = { "pokemon_league_hms_count",   "pokemon_league_requirement", "HMs" },
        ["Pokemon League TMs"]    = { "pokemon_league_tms_count",   "pokemon_league_requirement", "TMs" },
        ["Cynthia Badges"]        = { "cynthia_badges_count", "cynthia_requirement", "Badges" },
        ["Cynthia Gyms"]          = { "cynthia_gyms_count",   "cynthia_requirement", "Gyms" },
        ["Cynthia HMs"]           = { "cynthia_hms_count",   "cynthia_requirement", "HMs" },
        ["Cynthia TMs"]           = { "cynthia_tms_count",   "cynthia_requirement", "TMs" },
    }
}

COUNT_CODES = {
    dexsanity = "dexsanity",
    seensanity = "seensanity",
    shinysanity = "shinysanity",
    formsanity = "formsanity",
    shinyformsanity = "shinyformsanity",
}

PLUGIN_DEFAULT = {
    hm_badge_requirement             = false,
    hm_without_teaching              = false,
    add_cave_connection              = false,
    add_pass                         = false,
    add_ss_ticket                    = false,
    dragonspiral_tower_extra_boulder = false,
    dreamyard_basement_rocks         = false,
    giant_chasm_cut_trees            = false,
    dreamyard_boulder                = "south",
    pinwheel_forest_access           = "loot_sack_or_lenora",
    route_13_roadblocks              = "wingulls",
    victory_road_4f_boulder          = "vanilla",
    starting_town                    = "Nuvema Town",
    dark_areas                       = { "Wellspring Cave B1F", "Mistralton Cave", "Challengers Cave" },
    badge_gates_requirement          = {},
    pokemon_league_requirement       = {},
    cynthia_requirement              = {},
    requirement_counts               = { ["Badge Gates Badges"] = 0, ["Badge Gates Gyms"] = 0, ["Badge Gates HMs"] = 0, ["Badge Gates TMs"] = 0,
                                            ["Pokemon League Badges"] = 0, ["Pokemon League Gyms"] = 0, ["Pokemon League HMs"] = 0, ["Pokemon League TMs"] = 0,
                                            ["Cynthia Badges"] = 0, ["Cynthia Gyms"] = 0, ["Cynthia HMs"] = 0, ["Cynthia TMs"] = 0 },
}

function applySlotCodes(slot_table) -- helper for slot data processing
    for k, v in pairs(slot_table) do
        if SLOT_CODES[k] then
            local entry = SLOT_CODES[k]
            local stage
            if entry.mapping then
                stage = entry.mapping[v]
            elseif type(v) == "boolean" then
                stage = v and 1 or 0
            elseif type(v) == "number" then
                stage = v
            end
            if stage ~= nil then
                for _, code in ipairs(type(entry.code) == "table" and entry.code or { entry.code }) do
                    Tracker:FindObjectForCode(code).CurrentStage = stage
                end
            end
        elseif LIST_CODES[k] then
            local list = type(v) == "table" and v or { v } -- solo goal is string, combined is table ,so we need both
            local content = {}
            for _, name in ipairs(list) do
                content[name] = true
            end
            local pokemon_master = LIST_CODES[k].master ~= nil and content[LIST_CODES[k].master] -- master is for all goals in table or pokemon_master string
            for name, codes in pairs(LIST_CODES[k].values or {}) do -- only two stages
                local stage = (pokemon_master or content[name]) and 1 or 0
                for _, code in ipairs(type(codes) == "table" and codes or { codes }) do
                    Tracker:FindObjectForCode(code).CurrentStage = stage
                end
            end
            local stages = {}
            for name, entry in pairs(LIST_CODES[k].stages or {}) do -- more than two stages, basically just for adjust levels lol
                local code, stage = entry[1], entry[2]
                stages[code] = (stages[code] or 0) + (content[name] and stage or 0)
            end
            for code, stage in pairs(stages) do
                Tracker:FindObjectForCode(code).CurrentStage = stage
            end
        elseif DICT_CODES[k] and type(v) == "table" then  -- this was a nightmare to make, please don't be more stupid with the ExL plugin
            for name, field in pairs(DICT_CODES[k]) do
                field = type(field) == "table" and field or { field }
                local code, list, requirement = field[1], field[2], field[3], field[4]
                local on = list == nil or table_contains(slot_table[list] or {}, requirement)
                if Tracker:FindObjectForCode(code).Type == "consumable" then
                    Tracker:FindObjectForCode(code).AcquiredCount = on and (v[name] or 0) or 0
                else
                    Tracker:FindObjectForCode(code).CurrentStage = on and (v[name] or 0) or 0
                end
            end
        elseif COUNT_CODES[k] then
            if type(v) == "boolean" then
                Tracker:FindObjectForCode(COUNT_CODES[k]).AcquiredCount = v and 1 or 0
            else
                Tracker:FindObjectForCode(COUNT_CODES[k]).AcquiredCount = v
            end
        end
    end
end