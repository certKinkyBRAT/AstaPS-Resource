-- 基础信息
local base_info = {
	group_id = 233896008
}

--================================================================
--
-- 配置
--
--================================================================

-- 怪物
monsters = {
    { config_id = 8001, monster_id = 22130001, pos = { x = -8.906, y = -0.176, z = -3.009 }, rot = { x = 0.000, y = 71.333, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8101, monster_id = 23079401, pos = { x = -6.020, y = -0.176, z = -7.220 }, rot = { x = 0.000, y = 39.821, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8102, monster_id = 22130001, pos = { x = -1.358, y = -0.176, z = -9.301 }, rot = { x = 0.000, y = 8.308, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8103, monster_id = 22130001, pos = { x = 3.704, y = -0.176, z = -8.640 }, rot = { x = 0.000, y = 336.795, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8104, monster_id = 22130001, pos = { x = -6.905, y = -0.176, z = -6.378 }, rot = { x = 0.000, y = 47.269, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8105, monster_id = 22130001, pos = { x = -2.553, y = -0.176, z = -9.047 }, rot = { x = 0.000, y = 15.756, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8106, monster_id = 22130001, pos = { x = 2.553, y = -0.176, z = -9.047 }, rot = { x = 0.000, y = 344.244, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8107, monster_id = 22130001, pos = { x = 6.905, y = -0.176, z = -6.378 }, rot = { x = 0.000, y = 312.731, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8108, monster_id = 22130001, pos = { x = 1.358, y = -0.176, z = -9.301 }, rot = { x = 0.000, y = 351.692, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 8109, monster_id = 22130001, pos = { x = 6.020, y = -0.176, z = -7.220 }, rot = { x = 0.000, y = 320.179, z = 0.000 }, level = 1, disableWander = true }
}

-- NPC
npcs = {
}

-- 装置
gadgets = {
	{ config_id = 8009, gadget_id = 70900205, pos = { x = 5.917, y = -0.566, z = 2.600 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 }
}

-- 区域
regions = {
}

-- 触发器
triggers = {
	{ config_id = 1008010, name = "ANY_MONSTER_LIVE_8010", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_8010", action = "action_EVENT_ANY_MONSTER_LIVE_8010" },
	{ config_id = 1008011, name = "ANY_MONSTER_DIE_8011", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_8011", action = "action_EVENT_ANY_MONSTER_DIE_8011" },
	{ config_id = 1008012, name = "CHALLENGE_SUCCESS_8012", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "2", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_8012" },
	{ config_id = 1008013, name = "CHALLENGE_FAIL_8013", event = EventType.EVENT_CHALLENGE_FAIL, source = "2", condition = "", action = "action_EVENT_CHALLENGE_FAIL_8013" }
}

-- 变量
variables = {
	{ config_id = 1, name = "monster_wave", value = 0, no_refresh = false }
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
		monsters = { },
		gadgets = { 8009 },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		-- suite_id = 2,
		-- description = suite_2,
		monsters = { 8001, 8101, 8102, 8103 },
		gadgets = { 8009 },
		regions = { },
		triggers = { "ANY_MONSTER_LIVE_8010", "CHALLENGE_SUCCESS_8012", "CHALLENGE_FAIL_8013", "ANY_MONSTER_DIE_8201" },
		rand_weight = 100
	},
	{
		-- suite_id = 3,
		-- description = suite_2,
		monsters = { 8104, 8105, 8106, 8107 },
		gadgets = { 8009 },
		regions = { },
		triggers = { "CHALLENGE_SUCCESS_8012", "CHALLENGE_FAIL_8013", "ANY_MONSTER_DIE_8202" },
		rand_weight = 100
	},
	{
		-- suite_id = 4,
		-- description = suite_2,
		monsters = { 8108, 8109 },
		gadgets = { 8009 },
		regions = { },
		triggers = { "CHALLENGE_SUCCESS_8012", "CHALLENGE_FAIL_8013" },
		rand_weight = 100
	}
}

--================================================================
--
-- 触发器
--
--================================================================

-- 触发条件
function condition_EVENT_ANY_MONSTER_LIVE_8010(context, evt)
	if 8001 ~= evt.param1 then
		return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_LIVE_8010(context, evt)
	-- 将本组内变量名为 "monster_wave" 的变量设置为 1
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "monster_wave", 1) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable")
	  return -1
	end

	-- 创建编号为2（该挑战的识别id),挑战内容为198的区域挑战，param1必须为时间
	-- 从233896005的变量TPL_TIME中取出对应值并开启挑战
	  local tpl_time = ScriptLib.GetGroupVariableValueByGroup(context, "TPL_TIME", 233896005)
	  if tpl_time == nil or tpl_time < 0 then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_by_remainTime")
	    return -1
	  elseif tpl_time < 1 then
	    tpl_time = 0
	  end
	  if 0 ~= ScriptLib.ActiveChallenge(context, 2, 198, tpl_time, 233896008, 10, 0) then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge_by_remainTime")
	    return -1
	  end

	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_DIE_8011(context, evt)
	-- 判断剩余怪物数量是否是0
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end

	-- 判断变量"monster_wave"为1
	if ScriptLib.GetGroupVariableValue(context, "monster_wave") ~= 1 then
			return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_8011(context, evt)
	-- 将本组内变量名为 "monster_wave" 的变量设置为 2
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "monster_wave", 2) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable")
	  return -1
	end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_SUCCESS_8012(context, evt)
	-- 将本组内变量名为 "stage" 的变量设置为 2
	if 0 ~= ScriptLib.SetGroupVariableValueByGroup(context, "stage", 2, 233896005) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable_by_group")
	  return -1
	end

	-- 改变指定group组233896009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233896009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233896009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233896009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_FAIL_8013(context, evt)
		-- 重新生成指定group，指定suite
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 233896008, suite = 1 }) then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : refresh_group_to_suite")
			return -1
		end

	-- 地城失败结算
	if 0 ~= ScriptLib.CauseDungeonFail(context) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : cause_dungeonfail")
		return -1
	end

	-- 改变指定group组233896009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233896009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233896009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233896009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end
triggers[#triggers + 1] = { config_id = 1008201, name = "ANY_MONSTER_DIE_8201", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_8201", action = "action_EVENT_ANY_MONSTER_DIE_8201" }
function condition_EVENT_ANY_MONSTER_DIE_8201(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 1 and ScriptLib.GetGroupMonsterCount(context) == 0
end
function action_EVENT_ANY_MONSTER_DIE_8201(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 2)
    ScriptLib.AddExtraGroupSuite(context, 233896008, 3)
    return 0
end

triggers[#triggers + 1] = { config_id = 1008202, name = "ANY_MONSTER_DIE_8202", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_8202", action = "action_EVENT_ANY_MONSTER_DIE_8202" }
function condition_EVENT_ANY_MONSTER_DIE_8202(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 2 and ScriptLib.GetGroupMonsterCount(context) == 0
end
function action_EVENT_ANY_MONSTER_DIE_8202(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 3)
    ScriptLib.AddExtraGroupSuite(context, 233896008, 4)
    return 0
end
