-- 基础信息
local base_info = {
	group_id = 220335001
}

-- Trigger变量
local defs = {
    realmCooldown = 40, -- SummonSpaceAttack uses native skill group 2.
    realmCooldownTimer = "moonwither_recast"
}
local realm_gadgets = { 1020, 1021, 1022, 1012, 1013, 1018 }
local realm_shades = { 1014, 1015, 1016 }
local subspace_gadgets = { 1024, 1002, 1029, 1003 }

-- 只能这样了
function SLC_PhaseToFlowerField(context)
    ScriptLib.PrintContextLog(context, 'False Moon Doctor: SLC_PhaseToFlowerField')
    return ScriptLib.MovePlayerToPos(context, {
        uid_list = ScriptLib.GetSceneUidList(context),
        pos = { x = -500, y = 1200, z = 831.291 },
        rot = { x = 0, y = 180, z = 0 }, radius = 2
    })
end

function SLC_Subspace_MonsterCreate(context)
    ScriptLib.PrintContextLog(context, 'False Moon Doctor: SLC_Subspace_MonsterCreate')
    -- The native gate notification can arrive once for each summoning shade.
    if ScriptLib.GetGroupVariableValue(context, "doctor_defeated") ~= 0
            or ScriptLib.GetGroupVariableValue(context, "realm_shades") > 0
            or ScriptLib.GetGroupVariableValue(context, "realm_cooling_down") ~= 0 then return 0 end
    for i = 1, 3 do
        ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1001, "SGV_SERVANT_DIE_NO" .. i, 0)
    end
    for _, config_id in ipairs(realm_gadgets) do
        local ret = ScriptLib.CreateGadget(context, { config_id = config_id })
        if 0 ~= ret then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : create_gadget failed for " .. config_id)
            return -1
        end
    end

    for _, config_id in ipairs(realm_shades) do
        local ret = ScriptLib.CreateMonster(context, { config_id = config_id })
        if 0 ~= ret then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : create_monster failed for " .. config_id)
            return -1
        end
    end

    for _, config_id in ipairs(subspace_gadgets) do
        if 0 ~= ScriptLib.CreateGadget(context, { config_id = config_id }) then
            ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : create_gadget failed for " .. config_id)
            return -1
        end
    end

    ScriptLib.SetGroupVariableValue(context, "realm_shades", #realm_shades)
    ScriptLib.SetGroupVariableValue(context, "realm_cooling_down", 1)
    return ScriptLib.CreateGroupTimerEvent(context, base_info.group_id, defs.realmCooldownTimer, defs.realmCooldown)
end

-- 小怪与裂界/对话的映射表
local monster_gadget_map = {
	[1014] = { 1020, 1012, number = 1 },
	[1015] = { 1021, 1013, number = 2 },
	[1016] = { 1022, 1018, number = 3 },
}

--================================================================
--
-- 配置
--
--================================================================

-- 怪物
monsters = {
	{ config_id = 1001, monster_id = 29130202, pose_id = 101, pos = { x = 800.0, y = 1200.167, z = 800.0 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, title_id = 217, special_name_id = 2022201 },
	{ config_id = 1014, monster_id = 29130302, pose_id = 1, pos = { x = -513, y = 1200, z = 791.336 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, title_id = 215, special_name_id = 2022101 },
	{ config_id = 1016, monster_id = 29130302, pose_id = 1, pos = { x = -488, y = 1200, z = 790.737 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, title_id = 215, special_name_id = 2022101 },
	{ config_id = 1015, monster_id = 29130302, pose_id = 1, pos = { x = -500, y = 1200, z = 811.63 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, title_id = 215, special_name_id = 2022101 },
}

-- NPC
npcs = {
}

-- 装置
gadgets = {
	{ config_id = 1002, gadget_id = 70331528, pos = { x = -500, y = 1200, z = 800.0 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1029, gadget_id = 73119006, pos = { x = -500, y = 1199.85, z = 800.0 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1024, gadget_id = 42913019, pos = { x = -500.375, y = 1200, z = 831.291 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1003, gadget_id = 42913020, pos = { x = -499.891, y = 1200, z = 800.114 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1026, gadget_id = 73119004, pos = { x = 668.0, y = 1761.0, z = -953.0 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1025, gadget_id = 73119006, pos = { x = 800.062, y = 1200.017, z = 800.14 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1010, gadget_id = 70360001, pos = { x = 800.131, y = 1200.171, z = 797.079 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1020, gadget_id = 42913016, pos = { x = 787.57, y = 1200.1, z = 791.336 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1021, gadget_id = 42913016, pos = { x = 799.856, y = 1200.1, z = 814.721 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1022, gadget_id = 42913016, pos = { x = 812.345, y = 1200.1, z = 790.737 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1018, gadget_id = 73119001, pos = { x = 812.345, y = 1200.3, z = 790.737 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1012, gadget_id = 73119001, pos = { x = 787.57, y = 1200.3, z = 791.336 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1013, gadget_id = 73119001, pos = { x = 799.856, y = 1200.3, z = 814.721 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1011, gadget_id = 70331528, pos = { x = 800.131, y = 1200.171, z = 797.079 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 1009, gadget_id = 70210106, pos = { x = 800.131, y = 1200.171, z = 797.079 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1,  drop_tag = "博士", persistent = true, boss_chest = { monster_config_id = 1001, resin=60, life_time = 1800, take_num = 1} }
}

-- 区域
regions = {
    { config_id = 1033, shape = RegionShape.SPHERE, radius = 38, pos = { x = -500, y = 1200, z = 800 } }
}

-- 触发器
triggers = {
    { config_id = 1001034, name = "MOONWITHER_RECAST", event = EventType.EVENT_TIMER_EVENT, source = defs.realmCooldownTimer, condition = "", action = "finish_realm_cooldown", trigger_count = 0 },
    { config_id = 1001004, name = "REALM_SHADE_DEFEATED", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_realm_shade_defeated", action = "action_realm_shade_defeated", trigger_count = 0 },
    { config_id = 1001033, name = "ENTER_REGION_1033", event = EventType.EVENT_ENTER_REGION, source = "", condition = "", action = "start_realm_lasers", trigger_count = 0 },
	{ config_id = 1001001, name = "ANY_MONSTER_DIE_1001", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_1001", action = "action_EVENT_ANY_MONSTER_DIE_1001" },
	{ config_id = 1001003, name = "GADGET_STATE_CHANGE_1003", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_1003", action = "action_EVENT_GADGET_STATE_CHANGE_1003" },
}

-- 点位
points = {
}

-- 变量
variables = {
    { config_id = 1, name = "realm_shades", value = 0, no_refresh = false },
    { config_id = 2, name = "realm_cooling_down", value = 0, no_refresh = false },
    { config_id = 3, name = "doctor_defeated", value = 0, no_refresh = false }
}

-- 废弃数据
garbages = {
}

--================================================================
--
-- 初始化配置
--
--================================================================

-- 初始化时创建
init_config = {
	suite = 1,
	end_suite = 0,
	rand_suite = false
}

--================================================================
--
-- 小组配置
--
--================================================================

suites = {
    {
        -- suite_id = 1,
        -- description = ,
        monsters = { 1001 },
        gadgets = { 1026, 1025, 1010, 1011 },
        regions = { 1033 },
        triggers = { "MOONWITHER_RECAST", "ENTER_REGION_1033", "ANY_MONSTER_DIE_1001", "GADGET_STATE_CHANGE_1003", "REALM_SHADE_DEFEATED" },
        rand_weight = 100
    }
}

--================================================================
--
-- 触发器
--
--================================================================

-- 触发条件
function finish_realm_cooldown(context, evt)
    return ScriptLib.SetGroupVariableValue(context, "realm_cooling_down", 0)
end

local function close_subspace(context)
    ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1003, "SGV_Subspace_AtkBegin", 0)
    local result = ScriptLib.ReturnFromMoonwitherRealm(context)
    for _, config_id in ipairs(subspace_gadgets) do
        ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.GADGET, config_id)
    end
    return result
end

function start_realm_lasers(context, evt)
    if evt.param1 == 1033 and ScriptLib.GetGroupVariableValue(context, "realm_shades") > 0 then
        return ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1003, "SGV_Subspace_AtkBegin", 1)
    end
    return 0
end

function condition_realm_shade_defeated(context, evt)
    return monster_gadget_map[evt.param1] ~= nil
            and ScriptLib.GetGroupVariableValue(context, "realm_shades") > 0
end

function action_realm_shade_defeated(context, evt)
    local realm = monster_gadget_map[evt.param1]
    ScriptLib.SetEntityServerGlobalValueByConfigId(context, 1001, "SGV_SERVANT_DIE_NO" .. realm.number, 1)
    for _, gadget in ipairs(realm) do
        ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.GADGET, gadget)
    end
    local remaining = ScriptLib.GetGroupVariableValue(context, "realm_shades") - 1
    ScriptLib.SetGroupVariableValue(context, "realm_shades", remaining)
    if remaining ~= 0 then return 0 end

    return close_subspace(context)
end

function condition_EVENT_ANY_MONSTER_DIE_1001(context, evt)
	if evt.param1 ~= 1001 then
		return false
	end
	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_1001(context, evt)
    ScriptLib.SetGroupVariableValue(context, "doctor_defeated", 1)
    ScriptLib.SetGroupVariableValue(context, "realm_shades", 0)
    ScriptLib.CancelGroupTimerEvent(context, base_info.group_id, defs.realmCooldownTimer)
    for _, config_id in ipairs(realm_gadgets) do
        ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.GADGET, config_id)
    end
    for _, config_id in ipairs(realm_shades) do
        ScriptLib.RemoveEntityByConfigId(context, base_info.group_id, EntityType.MONSTER, config_id)
    end
    close_subspace(context)
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 1010, GadgetState.Action01) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_configId")
		return -1
	end
	return 0
end

-- 触发条件
function condition_EVENT_GADGET_STATE_CHANGE_1003(context, evt)
	if 1010 ~= evt.param2 or GadgetState.Action01 ~= evt.param1 then
		return false
	end
	return true
end

-- 触发操作
function action_EVENT_GADGET_STATE_CHANGE_1003(context, evt)
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 1009 }) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : create_gadget")
		return -1
	end
	return 0
end
