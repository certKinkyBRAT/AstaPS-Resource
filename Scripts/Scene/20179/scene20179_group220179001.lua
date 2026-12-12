local base_info = {
	group_id = 220179001
}

monsters = {
    { config_id = 1041, monster_id = 29080201, pos = { x = 88, y = 10.271, z = 97 }, rot = { x = 0, y = 90, z = 0 }, level = 32 },
    { config_id = 1042, monster_id = 29080201, pos = { x = 105, y = 10.271, z = 112 }, rot = { x = 0, y = 180, z = 0 }, level = 32 },
    { config_id = 1043, monster_id = 29080201, pos = { x = 109, y = 10.271, z = 93 }, rot = { x = 0, y = 270, z = 0 }, level = 32 },
    { config_id = 1044, monster_id = 29080201, pos = { x = 94, y = 10.271, z = 89 }, rot = { x = 0, y = 45, z = 0 }, level = 32 },
    { config_id = 1045, monster_id = 29080301, pos = { x = 90, y = 10.271, z = 108 }, rot = { x = 0, y = 60, z = 0 }, level = 32 },
    { config_id = 1046, monster_id = 29080401, pos = { x = 108, y = 10.271, z = 108 }, rot = { x = 0, y = 225, z = 0 }, level = 32 },
    { config_id = 1047, monster_id = 29080501, pos = { x = 113, y = 10.271, z = 99 }, rot = { x = 0, y = 270, z = 0 }, level = 32 },
    { config_id = 1048, monster_id = 29080701, pos = { x = 100, y = 10.271, z = 112 }, rot = { x = 0, y = 180, z = 0 }, level = 32 },
    { config_id = 1049, monster_id = 29080601, pos = { x = 100, y = 10.271, z = 87 }, rot = { x = 0, y = 0, z = 0 }, level = 32 },
	{ config_id = 1028, monster_id = 29080103, pos = { x = 100, y = 10.271, z = 100 }, rot = { x = 0.000, y = 161.345, z = 0.000 }, level = 32, title_id = 171, special_name_id = 2017101, isElite = true }
}

npcs = {
}

gadgets = {
	{ config_id = 1001, gadget_id = 70291046, pos = { x = 100, y = 10.271, z = 100 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
	{ config_id = 1025, gadget_id = 70291045, pos = { x = 100.381, y = 37.317, z = 100.265 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
	{ config_id = 1026, gadget_id = 70290986, pos = { x = 100, y = 10.251, z = 100 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
	{ config_id = 1027, gadget_id = 70290987, pos = { x = 100, y = 10.251, z = 100 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
	{ config_id = 1029, gadget_id = 70290954, pos = { x = 100, y = 10.2, z = 100 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
	{ config_id = 1039, gadget_id = 70290995, pos = { x = 204.242, y = 10.001, z = 115.858 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 90, is_enable_interact = true },
}

regions = {
}

triggers = {
    { config_id = 1001042, name = "APEP_CUTSCENE_END", event = EventType.EVENT_CUTSCENE_END, source = "", condition = "phase_three_cutscene_finished", action = "enter_final_arena", trigger_count = 0 },
    { config_id = 1001041, name = "HEART_TICK", event = EventType.EVENT_TIMER_EVENT, source = "heart", condition = "", action = "tick_heart", trigger_count = 0 },
	{ config_id = 1001028, name = "ANY_MONSTER_DIE_1028", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_1028", action = "action_EVENT_ANY_MONSTER_DIE_1028", trigger_count = 0 }
}

variables = {
    { config_id = 1, name = "defending", value = 0, no_refresh = false },
    { config_id = 2, name = "progress", value = 0, no_refresh = false },
    { config_id = 3, name = "wave", value = 0, no_refresh = false },
    { config_id = 4, name = "defense_seconds", value = 0, no_refresh = false },
}

init_config = {
	suite = 1,
	end_suite = 0,
	rand_suite = false
}

suites = {
	{
		monsters = { 1028 },
		gadgets = { 1025, 1027, 1029, 1039 },
		regions = { },
		triggers = { "HEART_TICK", "ANY_MONSTER_DIE_1028", "APEP_CUTSCENE_END" },
		rand_weight = 100
	}
}

-- StageChange_12_Cam and Protect_Gel are activated before the Heart can be attacked.
local PREPARE_CAMERA, FRAME_ORB, LANDING, REVEAL_HEART = 6, 7, 8, 9
local FIRST_DEADLIER_SECONDS = 60
local waves = {
    { 1041, 1042, 1043 },
    { 1041, 1042, 1044, 1045 },
    { 1042, 1043, 1044 },
    { 1041, 1043, 1044, 1046 },
    { 1041, 1042, 1043, 1044 },
    { 1042, 1043, 1044, 1047 },
    { 1041, 1042, 1043, 1048 }
}

local function spawn_wave(context)
    local index = ScriptLib.GetGroupVariableValue(context, "wave") % #waves + 1
    ScriptLib.SetGroupVariableValue(context, "wave", index)
    local ids = waves[index]
    -- Place the whole wave together, rotating between the four sides of the Heart.
    local sides = { {88, 100, 90}, {100, 112, 180}, {112, 100, 270}, {100, 88, 0} }
    local center = sides[(index - 1) % #sides + 1]
    local function spawn(id, slot)
        -- Devour arms when Ashura finishes running to a Karna. Use its flank
        -- position outside the 6 m swallow radius instead of the adjacent slot.
        if id == 1045 then
            return ScriptLib.CreateMonster(context, { config_id = id, delay_time = 0 })
        end
        local offset = (slot - 1) * 2 - 3
        local sideways = center[1] == 100
        return ScriptLib.CreateMonsterByConfigIdByPos(context, id,
                { x = center[1] + (sideways and offset or 0), y = 10.271,
                  z = center[2] + (sideways and 0 or offset) },
                { x = 0, y = center[3], z = 0 })
    end
    for slot, id in ipairs(ids) do
        if spawn(id, slot) == 0 and id <= 1044 then
            -- Karna chooses a different skill set for melee (1) and ranged (2).
            ScriptLib.SetEntityServerGlobalValueByConfigId(context, id,
                "SGV_Apep_Underling_AttackMode", slot <= 2 and 1 or 2)
        end
    end
    return 0
end

local function publish_progress(context, score)
    for _, id in ipairs({ 1001, 1026 }) do
        ScriptLib.SetEntityServerGlobalValueByConfigId(context, id, "SGV_GrassDragon_CUR_PROGRESS", score)
    end
end

local function stop_defense(context, stage)
    ScriptLib.SetGroupVariableValue(context, "defending", stage)
    ScriptLib.CancelGroupTimerEvent(context, base_info.group_id, "heart")
    ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1001, "SGV_Show_Bar", 0)
    for id = 1041, 1049 do
        ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.MONSTER, id)
    end
end

local function remove_defense_gadgets(context)
    ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.GADGET, 1001)
    ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.GADGET, 1026)
end

function enter_final_arena(context, evt)
    if ScriptLib.GetGroupVariableValue(context, "defending") ~= 2 then return 0 end
    ScriptLib.CancelGroupTimerEvent(context, base_info.group_id, "heart")
    -- Keep the Heart alive through the cutscene so the client can clear its progress HUD.
    remove_defense_gadgets(context)
    ScriptLib.SetGroupVariableValue(context, "defending", 3)
    -- Spawn only after the transfer has completed and the Heart HUD has closed.
    ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 1)
    return ScriptLib.MovePlayerToPos(context, {
        uid_list = ScriptLib.GetSceneUidList(context),
        pos = { x = 300.709, y = 10.271, z = 89.705 }, radius = 2,
        rot = { x = 0, y = 0, z = 0 }
    })
end

function phase_three_cutscene_finished(context, evt)
    return evt.param1 == 121
end

local function update_progress(context, delta)
    local score = math.max(0, math.min(2000, ScriptLib.GetGroupVariableValue(context, "progress") + delta))
    ScriptLib.SetGroupVariableValue(context, "progress", score)
    publish_progress(context, score)
    if score == 0 then
        stop_defense(context, 4)
        remove_defense_gadgets(context)
        return ScriptLib.CauseDungeonFail(context)
    elseif score == 2000 then
        stop_defense(context, 2)
        ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 25)
        return ScriptLib.PlayCutScene(context, 121, 0)
    end
    return 0
end

function SLC_UpdateProtectScore(context, delta)
    -- Lua death events are authoritative for gains. The native Heart reports damage.
    if ScriptLib.GetGroupVariableValue(context, "defending") == 1 and type(delta) == "number" and delta < 0 then
        return update_progress(context, delta)
    end
    return 0
end

function SLC_NotifyStage2(context)
    return 0
end

local function reveal_heart(context)
    ScriptLib.SetGroupVariableValue(context, "defending", REVEAL_HEART)
    ScriptLib.SetGroupVariableValue(context, "progress", 540)
    ScriptLib.SetGroupVariableValue(context, "defense_seconds", 0)
    ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1001, "Eff_On", 1)
    ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1001, "SGV_Show_Bar", 1)
    publish_progress(context, 540)
    -- Leave the landing shot clear as the camera returns to the player.
    return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 1.9)
end

local function begin_defense(context)
    ScriptLib.SetGroupVariableValue(context, "defending", 1)
    spawn_wave(context)
    return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 2)
end

local function deadlier_arrival(context)
    -- Independent of wave completion: a surviving wave must not block the warning.
    -- Shiva's ExplodeTrigger also references this banner on arrival.
    ScriptLib.ShowReminder(context, 201790203)
    return ScriptLib.CreateMonsterByConfigIdByPos(context, 1049,
        { x = 100, y = 10.271, z = 83 }, { x = 0, y = 0, z = 0 })
end

function tick_heart(context, evt)
    local stage = ScriptLib.GetGroupVariableValue(context, "defending")
    if stage == PREPARE_CAMERA then
        ScriptLib.SetGroupVariableValue(context, "defending", FRAME_ORB)
        ScriptLib.SetGadgetStateByConfigId(context, 1027, GadgetState.GearStart)
        return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 0.2)
    end
    if stage == FRAME_ORB then
        ScriptLib.SetGroupVariableValue(context, "defending", LANDING)
        -- The upper vine, falling orb and ground receiver share one animation cue.
        ScriptLib.SetGadgetStateByConfigId(context, 1025, GadgetState.GearStart)
        ScriptLib.SetGadgetStateByConfigId(context, 1026, GadgetState.GearStart)
        ScriptLib.SetGadgetStateByConfigId(context, 1001, GadgetState.GearStart)
        return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 5)
    end
    if stage == LANDING then return reveal_heart(context) end
    if stage == REVEAL_HEART then return begin_defense(context) end
    if stage == 2 then return enter_final_arena(context, evt) end
    if stage == 3 then
        if ScriptLib.IsApepFinalArenaLoaded(context)
                and ScriptLib.GoToGroupSuite(context, 220179002, 2) == 0 then
            ScriptLib.SetGroupVariableValue(context, "defending", 5)
            return 0
        end
        return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 1)
    end
    if stage ~= 1 then return 0 end
    local seconds = ScriptLib.GetGroupVariableValue(context, "defense_seconds") + 2
    ScriptLib.SetGroupVariableValue(context, "defense_seconds", seconds)
    if seconds == FIRST_DEADLIER_SECONDS then deadlier_arrival(context) end
    local has_organisms = false
    for id = 1041, 1049 do
        if ScriptLib.CheckIsInGroup(context, base_info.group_id, id) then
            has_organisms = true
            break
        end
    end
    if not has_organisms then spawn_wave(context) end
    return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 2)
end

function condition_EVENT_ANY_MONSTER_DIE_1028(context, evt)
    return evt.param1 == 1028 or (evt.param1 >= 1041 and evt.param1 <= 1049
            and ScriptLib.GetGroupVariableValue(context, "defending") == 1)
end

function action_EVENT_ANY_MONSTER_DIE_1028(context, evt)
    if evt.param1 ~= 1028 then
        return update_progress(context, evt.param1 <= 1044 and 35 or 220)
    end
    if ScriptLib.GetGroupVariableValue(context, "defending") ~= 0 then return 0 end
    -- Load the orb in Hang before the camera starts. Sending Drop with creation
    -- skips the TurnToLand transition when the client builds the gadget late.
    ScriptLib.SetGroupVariableValue(context, "defending", PREPARE_CAMERA)
    if ScriptLib.CreateGadget(context, { config_id = 1001 }) ~= 0
            or ScriptLib.CreateGadget(context, { config_id = 1026 }) ~= 0 then
        stop_defense(context, 4)
        remove_defense_gadgets(context)
        return ScriptLib.CauseDungeonFail(context)
    end
    return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, "heart", 0.8)
end
