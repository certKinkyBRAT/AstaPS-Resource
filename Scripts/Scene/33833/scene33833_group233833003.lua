-- 基础信息
local base_info = {
	group_id = 233833003
}

--================================================================
--
-- 配置
--
--================================================================

-- 怪物
monsters = {
    { config_id = 3018, monster_id = 20010801, pos = { x = 0.000, y = -0.102, z = -11.000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3101, monster_id = 20011101, pos = { x = 10.462, y = -0.102, z = -3.399 }, rot = { x = 0.000, y = 288.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3102, monster_id = 20011001, pos = { x = 6.466, y = -0.102, z = 8.899 }, rot = { x = 0.000, y = 216.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3103, monster_id = 20010901, pos = { x = -6.466, y = -0.102, z = 8.899 }, rot = { x = 0.000, y = 144.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3104, monster_id = 20010801, pos = { x = -10.462, y = -0.102, z = -3.399 }, rot = { x = 0.000, y = 72.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3105, monster_id = 20011101, pos = { x = 10.913, y = -0.102, z = -1.379 }, rot = { x = 0.000, y = 277.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3106, monster_id = 20011001, pos = { x = 4.684, y = -0.102, z = 9.953 }, rot = { x = 0.000, y = 205.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3107, monster_id = 20010901, pos = { x = -8.019, y = -0.102, z = 7.530 }, rot = { x = 0.000, y = 133.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3108, monster_id = 20010801, pos = { x = -9.639, y = -0.102, z = -5.299 }, rot = { x = 0.000, y = 61.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3109, monster_id = 20011101, pos = { x = 2.061, y = -0.102, z = -10.805 }, rot = { x = 0.000, y = -10.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3110, monster_id = 20011001, pos = { x = 2.736, y = -0.102, z = 10.654 }, rot = { x = 0.000, y = 194.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3111, monster_id = 20010801, pos = { x = -9.288, y = -0.102, z = 5.894 }, rot = { x = 0.000, y = 122.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3112, monster_id = 20011001, pos = { x = -8.476, y = -0.102, z = -7.012 }, rot = { x = 0.000, y = 50.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3113, monster_id = 20010801, pos = { x = 4.049, y = -0.102, z = -10.228 }, rot = { x = 0.000, y = -21.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3114, monster_id = 20011001, pos = { x = 10.978, y = -0.102, z = 0.691 }, rot = { x = 0.000, y = -93.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3115, monster_id = 20010801, pos = { x = -10.228, y = -0.102, z = 4.049 }, rot = { x = 0.000, y = 111.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3116, monster_id = 20011001, pos = { x = -7.012, y = -0.102, z = -8.476 }, rot = { x = 0.000, y = 39.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3117, monster_id = 20010801, pos = { x = 5.894, y = -0.102, z = -9.288 }, rot = { x = 0.000, y = -32.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3118, monster_id = 20011001, pos = { x = 10.654, y = -0.102, z = 2.736 }, rot = { x = 0.000, y = -104.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3119, monster_id = 20010801, pos = { x = 0.691, y = -0.102, z = 10.978 }, rot = { x = 0.000, y = -176.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3120, monster_id = 20011001, pos = { x = -5.299, y = -0.102, z = -9.639 }, rot = { x = 0.000, y = 28.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3121, monster_id = 20010801, pos = { x = 7.530, y = -0.102, z = -8.019 }, rot = { x = 0.000, y = -43.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3122, monster_id = 20011001, pos = { x = 9.953, y = -0.102, z = 4.684 }, rot = { x = 0.000, y = -115.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3123, monster_id = 20010801, pos = { x = -1.379, y = -0.102, z = 10.913 }, rot = { x = 0.000, y = -187.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3124, monster_id = 20011001, pos = { x = -10.805, y = -0.102, z = 2.061 }, rot = { x = 0.000, y = -259.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3125, monster_id = 20010801, pos = { x = 8.899, y = -0.102, z = -6.466 }, rot = { x = 0.000, y = -54.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3126, monster_id = 20011001, pos = { x = 8.899, y = -0.102, z = 6.466 }, rot = { x = 0.000, y = -126.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3127, monster_id = 20010801, pos = { x = -3.399, y = -0.102, z = 10.462 }, rot = { x = 0.000, y = -198.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3128, monster_id = 20011001, pos = { x = -11.000, y = -0.102, z = 0.000 }, rot = { x = 0.000, y = -270.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3129, monster_id = 20010801, pos = { x = -3.399, y = -0.102, z = -10.462 }, rot = { x = 0.000, y = -342.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3130, monster_id = 20011001, pos = { x = 7.530, y = -0.102, z = 8.019 }, rot = { x = 0.000, y = -136.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3131, monster_id = 20010801, pos = { x = -5.299, y = -0.102, z = 9.639 }, rot = { x = 0.000, y = -208.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3132, monster_id = 20011001, pos = { x = -10.805, y = -0.102, z = -2.061 }, rot = { x = 0.000, y = -280.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3133, monster_id = 20010801, pos = { x = -1.379, y = -0.102, z = -10.913 }, rot = { x = 0.000, y = -352.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3134, monster_id = 20011001, pos = { x = 9.953, y = -0.102, z = -4.684 }, rot = { x = 0.000, y = -64.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3135, monster_id = 20010801, pos = { x = -7.012, y = -0.102, z = 8.476 }, rot = { x = 0.000, y = -219.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3136, monster_id = 20011001, pos = { x = -10.228, y = -0.102, z = -4.049 }, rot = { x = 0.000, y = -291.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3137, monster_id = 20010801, pos = { x = 0.691, y = -0.102, z = -10.978 }, rot = { x = 0.000, y = -3.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3138, monster_id = 20011001, pos = { x = 10.654, y = -0.102, z = -2.736 }, rot = { x = 0.000, y = -75.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3139, monster_id = 20010801, pos = { x = 5.894, y = -0.102, z = 9.288 }, rot = { x = 0.000, y = -147.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3140, monster_id = 20011001, pos = { x = -9.288, y = -0.102, z = -5.894 }, rot = { x = 0.000, y = -302.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3141, monster_id = 20010801, pos = { x = 2.736, y = -0.102, z = -10.654 }, rot = { x = 0.000, y = -14.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3142, monster_id = 20011001, pos = { x = 10.978, y = -0.102, z = -0.691 }, rot = { x = 0.000, y = -86.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3143, monster_id = 20010801, pos = { x = 4.049, y = -0.102, z = 10.228 }, rot = { x = 0.000, y = -158.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3144, monster_id = 20011001, pos = { x = -8.476, y = -0.102, z = 7.012 }, rot = { x = 0.000, y = -230.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3145, monster_id = 20010801, pos = { x = 4.684, y = -0.102, z = -9.953 }, rot = { x = 0.000, y = -25.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3146, monster_id = 20011001, pos = { x = 10.913, y = -0.102, z = 1.379 }, rot = { x = 0.000, y = -97.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3147, monster_id = 20010801, pos = { x = 2.061, y = -0.102, z = 10.805 }, rot = { x = 0.000, y = -169.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3148, monster_id = 20011001, pos = { x = -9.639, y = -0.102, z = 5.299 }, rot = { x = 0.000, y = -241.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3149, monster_id = 20010801, pos = { x = -8.019, y = -0.102, z = -7.530 }, rot = { x = 0.000, y = -313.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3150, monster_id = 20011001, pos = { x = 10.462, y = -0.102, z = 3.399 }, rot = { x = 0.000, y = -108.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3151, monster_id = 20010801, pos = { x = -0.000, y = -0.102, z = 11.000 }, rot = { x = 0.000, y = -180.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3152, monster_id = 20011001, pos = { x = -10.462, y = -0.102, z = 3.399 }, rot = { x = 0.000, y = -252.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3153, monster_id = 20010801, pos = { x = -6.466, y = -0.102, z = -8.899 }, rot = { x = 0.000, y = -324.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3154, monster_id = 20011001, pos = { x = 6.466, y = -0.102, z = -8.899 }, rot = { x = 0.000, y = -36.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3155, monster_id = 20010801, pos = { x = -2.061, y = -0.102, z = 10.805 }, rot = { x = 0.000, y = -190.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3156, monster_id = 20011001, pos = { x = -10.913, y = -0.102, z = 1.379 }, rot = { x = 0.000, y = -262.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3157, monster_id = 20010801, pos = { x = -4.684, y = -0.102, z = -9.953 }, rot = { x = 0.000, y = -334.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3158, monster_id = 20011001, pos = { x = 8.019, y = -0.102, z = -7.530 }, rot = { x = 0.000, y = -46.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3159, monster_id = 20010801, pos = { x = 9.639, y = -0.102, z = 5.299 }, rot = { x = 0.000, y = -118.800, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3160, monster_id = 20011001, pos = { x = -10.978, y = -0.102, z = -0.691 }, rot = { x = 0.000, y = -273.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3161, monster_id = 20010801, pos = { x = -2.736, y = -0.102, z = -10.654 }, rot = { x = 0.000, y = -345.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3162, monster_id = 20011001, pos = { x = 9.288, y = -0.102, z = -5.894 }, rot = { x = 0.000, y = -57.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3163, monster_id = 20010801, pos = { x = 8.476, y = -0.102, z = 7.012 }, rot = { x = 0.000, y = -129.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3164, monster_id = 20011001, pos = { x = -4.049, y = -0.102, z = 10.228 }, rot = { x = 0.000, y = -201.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3001, monster_id = 25080101, pos = { x = 0.000, y = -0.102, z = -11.000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3166, monster_id = 25080101, pos = { x = 9.526, y = -0.102, z = 5.500 }, rot = { x = 0.000, y = 240.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3167, monster_id = 25080101, pos = { x = -9.526, y = -0.102, z = 5.500 }, rot = { x = 0.000, y = 120.000, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3168, monster_id = 25080101, pos = { x = 10.913, y = -0.102, z = -1.379 }, rot = { x = 0.000, y = 277.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3169, monster_id = 25080101, pos = { x = -4.263, y = -0.102, z = 10.140 }, rot = { x = 0.000, y = 157.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3170, monster_id = 25080101, pos = { x = -6.651, y = -0.102, z = -8.762 }, rot = { x = 0.000, y = 37.200, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3171, monster_id = 25080101, pos = { x = 2.736, y = -0.102, z = 10.654 }, rot = { x = 0.000, y = 194.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3172, monster_id = 25080101, pos = { x = -10.595, y = -0.102, z = -2.958 }, rot = { x = 0.000, y = 74.400, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3173, monster_id = 25080101, pos = { x = 7.859, y = -0.102, z = -7.696 }, rot = { x = 0.000, y = -45.600, z = 0.000 }, level = 1, disableWander = true },
    { config_id = 3174, monster_id = 25080101, pos = { x = -10.228, y = -0.102, z = 4.049 }, rot = { x = 0.000, y = 111.600, z = 0.000 }, level = 1, disableWander = true }
}

-- NPC
npcs = {
}

-- 装置
gadgets = {
	{ config_id = 3006, gadget_id = 70900205, pos = { x = 6.220, y = -1.157, z = 3.111 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 },
	{ config_id = 3024, gadget_id = 70350450, pos = { x = 0.000, y = -0.093, z = 0.000 }, rot = { x = 0.000, y = 0.000, z = 0.000 }, level = 1 }
}

-- 区域
regions = {
}

-- 触发器
triggers = {
	{ config_id = 1003007, name = "ANY_MONSTER_LIVE_3007", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_3007", action = "action_EVENT_ANY_MONSTER_LIVE_3007" },
	{ config_id = 1003008, name = "CHALLENGE_SUCCESS_3008", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_3008" },
	{ config_id = 1003009, name = "CHALLENGE_FAIL_3009", event = EventType.EVENT_CHALLENGE_FAIL, source = "1", condition = "", action = "action_EVENT_CHALLENGE_FAIL_3009" },
	{ config_id = 1003014, name = "ANY_MONSTER_DIE_3014", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3014", action = "action_EVENT_ANY_MONSTER_DIE_3014" },
	{ config_id = 1003015, name = "ANY_MONSTER_LIVE_3015", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_3015", action = "action_EVENT_ANY_MONSTER_LIVE_3015" },
	{ config_id = 1003016, name = "CHALLENGE_SUCCESS_3016", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "2", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_3016" },
	{ config_id = 1003017, name = "CHALLENGE_FAIL_3017", event = EventType.EVENT_CHALLENGE_FAIL, source = "2", condition = "", action = "action_EVENT_CHALLENGE_FAIL_3017" },
	{ config_id = 1003025, name = "DUNGEON_SETTLE_3025", event = EventType.EVENT_DUNGEON_SETTLE, source = "", condition = "", action = "action_EVENT_DUNGEON_SETTLE_3025" },
	{ config_id = 1003026, name = "ANY_MONSTER_DIE_3026", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3026", action = "action_EVENT_ANY_MONSTER_DIE_3026" },
	{ config_id = 1003032, name = "ANY_MONSTER_DIE_3032", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3032", action = "action_EVENT_ANY_MONSTER_DIE_3032" },
	{ config_id = 1003035, name = "ANY_MONSTER_DIE_3035", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3035", action = "action_EVENT_ANY_MONSTER_DIE_3035" }
}

-- 变量
variables = {
	{ config_id = 1, name = "monster_wave", value = 0, no_refresh = false },
	{ config_id = 2, name = "stage", value = 0, no_refresh = false },
	{ config_id = 3, name = "monster_wave2", value = 0, no_refresh = false }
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
    { monsters = {}, gadgets = {3006,3024}, regions = {}, triggers = {}, rand_weight = 100 },
    { monsters = { 3018, 3101, 3102, 3103, 3104 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_LIVE_3015", "ANY_MONSTER_DIE_3501" }, rand_weight = 100 },
    { monsters = { 3105, 3106, 3107, 3108, 3109 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3502" }, rand_weight = 100 },
    { monsters = { 3110, 3111, 3112, 3113, 3114 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3503" }, rand_weight = 100 },
    { monsters = { 3115, 3116, 3117, 3118, 3119 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3504" }, rand_weight = 100 },
    { monsters = { 3120, 3121, 3122, 3123, 3124 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3505" }, rand_weight = 100 },
    { monsters = { 3125, 3126, 3127, 3128, 3129 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3506" }, rand_weight = 100 },
    { monsters = { 3130, 3131, 3132, 3133, 3134 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3507" }, rand_weight = 100 },
    { monsters = { 3135, 3136, 3137, 3138, 3139 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3508" }, rand_weight = 100 },
    { monsters = { 3140, 3141, 3142, 3143, 3144 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3509" }, rand_weight = 100 },
    { monsters = { 3145, 3146, 3147, 3148, 3149 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3510" }, rand_weight = 100 },
    { monsters = { 3150, 3151, 3152, 3153, 3154 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3511" }, rand_weight = 100 },
    { monsters = { 3155, 3156, 3157, 3158, 3159 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009", "ANY_MONSTER_DIE_3512" }, rand_weight = 100 },
    { monsters = { 3160, 3161, 3162, 3163, 3164 }, gadgets = { 3006,3024 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3008", "CHALLENGE_FAIL_3009" }, rand_weight = 100 },
    { monsters = { 3001, 3166, 3167 }, gadgets = { 3006 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3016", "CHALLENGE_FAIL_3017", "ANY_MONSTER_LIVE_3007", "ANY_MONSTER_DIE_3514" }, rand_weight = 100 },
    { monsters = { 3168, 3169, 3170 }, gadgets = { 3006 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3016", "CHALLENGE_FAIL_3017", "ANY_MONSTER_DIE_3515" }, rand_weight = 100 },
    { monsters = { 3171, 3172, 3173 }, gadgets = { 3006 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3016", "CHALLENGE_FAIL_3017", "ANY_MONSTER_DIE_3516" }, rand_weight = 100 },
    { monsters = { 3174 }, gadgets = { 3006 }, regions = {}, triggers = { "CHALLENGE_SUCCESS_3016", "CHALLENGE_FAIL_3017", "DUNGEON_SETTLE_3025" }, rand_weight = 100 }
}

--================================================================
--
-- 触发器
--
--================================================================

-- 触发条件
function condition_EVENT_ANY_MONSTER_LIVE_3007(context, evt)
	if 3001 ~= evt.param1 then
		return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_LIVE_3007(context, evt)
	-- 创建编号为2（该挑战的识别id),挑战内容为188的区域挑战，具体参数填写方式，见DungeonChallengeData表中的注释，所有填写的值都必须是int类型
	if 0 ~= ScriptLib.ActiveChallenge(context, 2, 188, 233833003, 10, 3024, 0) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge")
		return -1
	end

	-- 针对当前group内变量名为 "monster_wave2" 的变量，进行修改，变化值为 1
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "monster_wave2", 1) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : change_GroupVariable")
	  return -1
	end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_SUCCESS_3008(context, evt)
	-- 爬塔是否允许使用技能（ is_allow_use_skill=0或1,表示不允许或允许使用主动技能）
	if 0 ~= ScriptLib.SetIsAllowUseSkill(context, 0) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_allow_use_skill")
		return -1
	end

	-- 将本组内变量名为 "stage" 的变量设置为 1
	if 0 ~= ScriptLib.SetGroupVariableValueByGroup(context, "stage", 1, 233833001) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable_by_group")
	  return -1
	end

	-- 爬塔更换队伍2
	if 0 ~= ScriptLib.TowerMirrorTeamSetUp(context, 2) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : tower_team_setup")
		return -1
	end

	-- 改变指定group组233833002中， configid为2001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833002, 2001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 设置操作台选项
	if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 233833002, 2001, {176}) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_wok_options_by_configid")
		return -1
	end

	-- 改变指定group组233833009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233833009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_FAIL_3009(context, evt)
		-- 重新生成指定group，指定suite
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 233833003, suite = 1 }) then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : refresh_group_to_suite")
			return -1
		end

	-- 地城失败结算
	if 0 ~= ScriptLib.CauseDungeonFail(context) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : cause_dungeonfail")
		return -1
	end

	-- 改变指定group组233833002中， configid为2001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833002, 2001, GadgetState.GearAction2) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233833009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233833009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_DIE_3014(context, evt)
	-- 判断剩余怪物数量是否是0
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end

	-- 判断变量"monster_wave2"为2
	if ScriptLib.GetGroupVariableValue(context, "monster_wave2") ~= 2 then
			return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_3014(context, evt)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 7)
	-- 针对当前group内变量名为 "monster_wave2" 的变量，进行修改，变化值为 1
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "monster_wave2", 1) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : change_GroupVariable")
	  return -1
	end

	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_LIVE_3015(context, evt)
	if 3018 ~= evt.param1 then
		return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_LIVE_3015(context, evt)
	-- 创建编号为1（该挑战的识别id),挑战内容为188的区域挑战，具体参数填写方式，见DungeonChallengeData表中的注释，所有填写的值都必须是int类型
	if 0 ~= ScriptLib.ActiveChallenge(context, 1, 188, 233833003, 65, 3024, 0) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : active_challenge")
		return -1
	end

	-- 针对当前group内变量名为 "monster_wave" 的变量，进行修改，变化值为 1
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "monster_wave", 1) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : change_GroupVariable")
	  return -1
	end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_SUCCESS_3016(context, evt)
	-- 改变指定group组233833002中， configid为2001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833002, 2001, GadgetState.GearAction1) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 将本组内变量名为 "stage" 的变量设置为 2
	if 0 ~= ScriptLib.SetGroupVariableValueByGroup(context, "stage", 2, 233833001) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable_by_group")
	  return -1
	end

	-- 改变指定group组233833009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233833009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end

-- 触发操作
function action_EVENT_CHALLENGE_FAIL_3017(context, evt)
		-- 重新生成指定group，指定suite
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 233833003, suite = 1 }) then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : refresh_group_to_suite")
			return -1
		end

	-- 改变指定group组233833002中， configid为2001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833002, 2001, GadgetState.GearAction2) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 地城失败结算
	if 0 ~= ScriptLib.CauseDungeonFail(context) then
		ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : cause_dungeonfail")
		return -1
	end

	-- 改变指定group组233833009中， configid为9001的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9001, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	-- 改变指定group组233833009中， configid为9002的gadget的state
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 233833009, 9002, GadgetState.Default) then
	      ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_gadget_state_by_GroupId_ConfigId")
			return -1
		end

	return 0
end

-- 触发操作
function action_EVENT_DUNGEON_SETTLE_3025(context, evt)
		-- 永久关闭CongfigId的Gadget，需要和Groups的RefreshWithBlock标签搭配
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { config_id = 3024 }) then
	    ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : kill_entity_by_configId")
		    return -1
		end


	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_DIE_3026(context, evt)
	-- 判断变量"monster_wave"为2
	if ScriptLib.GetGroupVariableValue(context, "monster_wave") ~= 2 then
			return false
	end

	-- 判断剩余怪物数量是否是0
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_3026(context, evt)
	-- 添加suite4的新内容
	    ScriptLib.AddExtraGroupSuite(context, 233833003, 4)

	-- 将本组内变量名为 "monster_wave" 的变量设置为 3
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "monster_wave", 3) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable")
	  return -1
	end

	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_DIE_3032(context, evt)
	-- 判断变量"monster_wave"为1
	if ScriptLib.GetGroupVariableValue(context, "monster_wave") ~= 1 then
			return false
	end

	-- 判断剩余怪物数量是否是0
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_3032(context, evt)
	-- 添加suite3的新内容
	    ScriptLib.AddExtraGroupSuite(context, 233833003, 3)

	-- 将本组内变量名为 "monster_wave" 的变量设置为 2
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "monster_wave", 2) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : set_groupVariable")
	  return -1
	end

	return 0
end

-- 触发条件
function condition_EVENT_ANY_MONSTER_DIE_3035(context, evt)
	-- 判断剩余怪物数量是否是0
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end

	-- 判断变量"monster_wave2"为1
	if ScriptLib.GetGroupVariableValue(context, "monster_wave2") ~= 1 then
			return false
	end

	return true
end

-- 触发操作
function action_EVENT_ANY_MONSTER_DIE_3035(context, evt)
	-- 添加suite6的新内容
	    ScriptLib.AddExtraGroupSuite(context, 233833003, 6)

	-- 针对当前group内变量名为 "monster_wave2" 的变量，进行修改，变化值为 1
	if 0 ~= ScriptLib.ChangeGroupVariableValue(context, "monster_wave2", 1) then
	  ScriptLib.PrintContextLog(context, "@@ LUA_WARNING : change_GroupVariable")
	  return -1
	end

	return 0
end

triggers[#triggers + 1] = { config_id = 1003501, name = "ANY_MONSTER_DIE_3501", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3501", action = "action_EVENT_ANY_MONSTER_DIE_3501" }
function condition_EVENT_ANY_MONSTER_DIE_3501(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 1 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3501(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 2)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 3)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003502, name = "ANY_MONSTER_DIE_3502", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3502", action = "action_EVENT_ANY_MONSTER_DIE_3502" }
function condition_EVENT_ANY_MONSTER_DIE_3502(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 2 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3502(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 3)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 4)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003503, name = "ANY_MONSTER_DIE_3503", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3503", action = "action_EVENT_ANY_MONSTER_DIE_3503" }
function condition_EVENT_ANY_MONSTER_DIE_3503(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 3 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3503(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 4)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 5)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003504, name = "ANY_MONSTER_DIE_3504", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3504", action = "action_EVENT_ANY_MONSTER_DIE_3504" }
function condition_EVENT_ANY_MONSTER_DIE_3504(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 4 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3504(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 5)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 6)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003505, name = "ANY_MONSTER_DIE_3505", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3505", action = "action_EVENT_ANY_MONSTER_DIE_3505" }
function condition_EVENT_ANY_MONSTER_DIE_3505(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 5 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3505(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 6)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 7)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003506, name = "ANY_MONSTER_DIE_3506", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3506", action = "action_EVENT_ANY_MONSTER_DIE_3506" }
function condition_EVENT_ANY_MONSTER_DIE_3506(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 6 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3506(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 7)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 8)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003507, name = "ANY_MONSTER_DIE_3507", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3507", action = "action_EVENT_ANY_MONSTER_DIE_3507" }
function condition_EVENT_ANY_MONSTER_DIE_3507(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 7 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3507(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 8)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 9)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003508, name = "ANY_MONSTER_DIE_3508", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3508", action = "action_EVENT_ANY_MONSTER_DIE_3508" }
function condition_EVENT_ANY_MONSTER_DIE_3508(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 8 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3508(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 9)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 10)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003509, name = "ANY_MONSTER_DIE_3509", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3509", action = "action_EVENT_ANY_MONSTER_DIE_3509" }
function condition_EVENT_ANY_MONSTER_DIE_3509(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 9 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3509(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 10)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 11)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003510, name = "ANY_MONSTER_DIE_3510", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3510", action = "action_EVENT_ANY_MONSTER_DIE_3510" }
function condition_EVENT_ANY_MONSTER_DIE_3510(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 10 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3510(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 11)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 12)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003511, name = "ANY_MONSTER_DIE_3511", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3511", action = "action_EVENT_ANY_MONSTER_DIE_3511" }
function condition_EVENT_ANY_MONSTER_DIE_3511(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 11 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3511(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 12)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 13)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003512, name = "ANY_MONSTER_DIE_3512", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3512", action = "action_EVENT_ANY_MONSTER_DIE_3512" }
function condition_EVENT_ANY_MONSTER_DIE_3512(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave") == 12 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 0
end
function action_EVENT_ANY_MONSTER_DIE_3512(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave", 13)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 14)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003514, name = "ANY_MONSTER_DIE_3514", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3514", action = "action_EVENT_ANY_MONSTER_DIE_3514" }
function condition_EVENT_ANY_MONSTER_DIE_3514(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave2") == 1 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 1
end
function action_EVENT_ANY_MONSTER_DIE_3514(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave2", 2)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 16)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003515, name = "ANY_MONSTER_DIE_3515", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3515", action = "action_EVENT_ANY_MONSTER_DIE_3515" }
function condition_EVENT_ANY_MONSTER_DIE_3515(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave2") == 2 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 1
end
function action_EVENT_ANY_MONSTER_DIE_3515(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave2", 3)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 17)
    return 0
end

triggers[#triggers + 1] = { config_id = 1003516, name = "ANY_MONSTER_DIE_3516", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_3516", action = "action_EVENT_ANY_MONSTER_DIE_3516" }
function condition_EVENT_ANY_MONSTER_DIE_3516(context, evt)
    return ScriptLib.GetGroupVariableValue(context, "monster_wave2") == 3 and ScriptLib.GetGroupMonsterCount(context) == 0 and ScriptLib.GetGroupVariableValueByGroup(context, "stage", 233833001) == 1
end
function action_EVENT_ANY_MONSTER_DIE_3516(context, evt)
    ScriptLib.SetGroupVariableValue(context, "monster_wave2", 4)
    ScriptLib.AddExtraGroupSuite(context, 233833003, 18)
    return 0
end
