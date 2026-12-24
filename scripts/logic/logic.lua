function cut()
    return has("free_cut")
    or (has("hm01cut") and has("triobadge"))
end

function surf()
    return has("free_surf")
    or (has("hm03surf") and has("quakebadge"))
end

function strength()
    return has("free_strength")
    or (has("hm04strength") and has("boltbadge"))
end

function waterfall()
    return has("free_waterfall")
    or (has("hm05waterfall") and has("freezebadge"))
end

function dive()
    return has("free_dive")
    or (has("hm06dive") and has("legendbadge"))
end

function flash()
    if has("require_flash_false") then
        return AccessibilityLevel.Normal
    else
        return has("tm70flash") and AccessibilityLevel.Normal or AccessibilityLevel.SequenceBreak
    end
end

function rock_smash()
	return has("free_rocksmash")
	or (has("tm94rocksmash") and has("basicbadge"))
end

function tm94_requirement(stage)
    return Tracker:FindObjectForCode("tm94rocksmash").CurrentStage == tonumber(stage)
end

function cut_trees(option)
    if not has(option) then
        return AccessibilityLevel.Normal
    end
    return cut()
end

function strength_boulder(option)
    if not has(option) then
        return AccessibilityLevel.Normal
    end
    return strength()
end

function breakable_rocks(option)
    if not has(option) then
        return AccessibilityLevel.Normal
    end
    return rock_smash()
end

function dark_area(area)
    if not has("dark_areas_" .. area .. "_true") then
        return AccessibilityLevel.Normal
    end
    return flash()
end

function hidden()
    if has("require_dowsingmchn_false") or has("dowsingmchn") then
        return AccessibilityLevel.Normal
    end
    return has("require_dowsingmchn_forced") and AccessibilityLevel.None or AccessibilityLevel.SequenceBreak
end

function season(season)
    local nimbasa = Tracker:FindObjectForCode("@Nimbasa City Access").AccessibilityLevel
    if has("season_control_vanilla") then
        return AccessibilityLevel.SequenceBreak
    end
    if season == "not_winter" then
        if has("season_control_randomized") and not (has("spring") or has("summer") or has("autumn")) then
            return AccessibilityLevel.None
        end
    elseif has("season_control_randomized") and not has(season) then
        return AccessibilityLevel.None
    end
    if nimbasa == AccessibilityLevel.Normal then
        return AccessibilityLevel.Normal
    end
    if season == "not_winter" and not has("starting_season_winter") then
        return AccessibilityLevel.Normal
    end
    if has("starting_season_" .. season) then
        return AccessibilityLevel.Normal
    end
    return math.min(nimbasa, AccessibilityLevel.SequenceBreak)
end

function season_region(season)
    local nimbasa = Tracker:FindObjectForCode("@Nimbasa City Access").AccessibilityLevel
    if has("season_control_vanilla") then
        return AccessibilityLevel.Normal
    end
    if season == "not_winter" then
        if has("season_control_randomized") and not (has("spring") or has("summer") or has("autumn")) then
            return AccessibilityLevel.None
        end
    elseif has("season_control_randomized") and not has(season) then
        return AccessibilityLevel.None
    end
    if nimbasa == AccessibilityLevel.Normal then
        return AccessibilityLevel.Normal
    end
    if season == "not_winter" and not has("starting_season_winter") then
        return AccessibilityLevel.Normal
    end
    if has("starting_season_" .. season) then
        return AccessibilityLevel.Normal
    end
    return math.min(nimbasa, AccessibilityLevel.SequenceBreak)
end

function winter()
    return (has("season_control_randomized") and has("winter"))
    or has("season_control_changeable")
end

function badges_req(count)
    return (badges() >= tonumber(count))
end

function badges_soft_req(count)
    if (badges() >= tonumber(count)) then
        return AccessibilityLevel.Normal
	else
	    return AccessibilityLevel.SequenceBreak
	end
end

function badges()
    return
    Tracker:ProviderCountForCode("triobadge") +
    Tracker:ProviderCountForCode("basicbadge") +
    Tracker:ProviderCountForCode("insectbadge") +
    Tracker:ProviderCountForCode("boltbadge") +
    Tracker:ProviderCountForCode("quakebadge") +
    Tracker:ProviderCountForCode("jetbadge") +
    Tracker:ProviderCountForCode("freezebadge") +
    Tracker:ProviderCountForCode("legendbadge")
end

function gyms()
    local opelucidgym = has("pokemon_black") and "defeatdrayden" or "defeatiris"
    return
    Tracker:ProviderCountForCode("defeatstriatongym") +
    Tracker:ProviderCountForCode("defeatlenora") +
    Tracker:ProviderCountForCode("defeatburgh") +
    Tracker:ProviderCountForCode("defeatelesa") +
    Tracker:ProviderCountForCode("defeatclay") +
    Tracker:ProviderCountForCode("defeatskyla") +
    Tracker:ProviderCountForCode("defeatbrycen") +
    Tracker:ProviderCountForCode(opelucidgym)
end

function hms()
    return
    Tracker:ProviderCountForCode("hm01cut") +
    Tracker:ProviderCountForCode("hm02fly") +
    Tracker:ProviderCountForCode("hm03surf") +
    Tracker:ProviderCountForCode("hm04strength") +
    Tracker:ProviderCountForCode("hm05waterfall") +
    Tracker:ProviderCountForCode("hm06dive")
end

function cynthia_requirements()
    local badge_count = Tracker:FindObjectForCode("cynthia_badges_count").CurrentStage
    local gym_count = Tracker:FindObjectForCode("cynthia_gyms_count").CurrentStage
    local hms_count = Tracker:FindObjectForCode("cynthia_hms_count").CurrentStage
    local tms_count = Tracker:FindObjectForCode("cynthia_tms_count").AcquiredCount
    local owned_tms = Tracker:FindObjectForCode("ownedtms").AcquiredCount
    if badges() < badge_count then
        return false
    end
    if gyms() < gym_count then
        return false
    end
    if hms() < hms_count then
        return false
    end
    if owned_tms < tms_count then
        return false
    end
    if has("cynthia_ghetsis_requirement_true") and not has("defeatghetsis") then
        return false
    end
    return true
end

function badge_gates_requirements(badge)
    local badge_count = Tracker:FindObjectForCode("badge_gates_badges_count").CurrentStage
    local gym_count = Tracker:FindObjectForCode("badge_gates_gyms_count").CurrentStage
    local hms_count = Tracker:FindObjectForCode("badge_gates_hms_count").CurrentStage
    local tms_count = Tracker:FindObjectForCode("badge_gates_tms_count").AcquiredCount
    local owned_tms = Tracker:FindObjectForCode("ownedtms").AcquiredCount
    if not (has("badge_gates_badges_requirement_true")
        or has("badge_gates_gyms_requirement_true")
        or has("badge_gates_hms_requirement_true")
        or has("badge_gates_tms_requirement_true")) then
        return has(badge)
    end
    if badges() < badge_count then
        return false
    end
    if gyms() < gym_count then
        return false
    end
    if hms() < hms_count then
        return false
    end
    if owned_tms < tms_count then
        return false
    end
    return true
end

function pokemon_league_requirements()
    local badge_count = Tracker:FindObjectForCode("pokemon_league_badges_count").CurrentStage
    local gym_count = Tracker:FindObjectForCode("pokemon_league_gyms_count").CurrentStage
    local hms_count = Tracker:FindObjectForCode("pokemon_league_hms_count").CurrentStage
    local tms_count = Tracker:FindObjectForCode("pokemon_league_tms_count").AcquiredCount
    local owned_tms = Tracker:FindObjectForCode("ownedtms").AcquiredCount
    if badges() < badge_count then
        return false
    end
    if gyms() < gym_count then
        return false
    end
    if hms() < hms_count then
        return false
    end
    if owned_tms < tms_count then
        return false
    end
    return true
end

function not_starting_town(town)
    return not has("starting_town_"..town)
end

function pinwheel_forest_grunts_rule()
    if has("pinwheel_forest_access_lenora") then
        return has("lootsack") or has("defeatlenora")
    elseif has("pinwheel_forest_access_sack") then
        return has("lootsack")
    end
    return true
end

function pinwheel_forest_plugin_rule()
    if has("pinwheel_forest_access_cut") then
        return has("lootsack")
    end
    return true
end

function pinwheel_forest_bridges_rule()
    if has("pinwheel_forest_access_cut") then
        return cut()
    end
    return true
end


--function deerling()
--    if not has("caught_585") then
--        return AccessibilityLevel.Inspect
--    end
--
--    local nimbasa = Tracker:FindObjectForCode("@Nimbasa City Access").AccessibilityLevel
--	
--	if has("season_control_randomized") then
--	    return nimbasa and has("spring") and has("summer") and has("autumn") and has("winter")
--	elseif has("season_control_changeable") then
--	    return nimbasa
--	elseif has("season_control_vanilla") and has("encounters_randomized") then
--	    return AccessibilityLevel.Inspect
--	elseif has("season_control_vanilla") and has("encounters_vanilla") then
--	    return AccessibilityLevel.SequenceBreak
--	else
--	    return AccessibilityLevel.Inspect
--	end
--end