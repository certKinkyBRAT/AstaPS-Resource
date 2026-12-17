-- Keep one actor across all stages for dungeon pass condition 409.
local base_info = { group_id = 220412001 }
monsters = {
    -- Metatron's opening combat skills require BattleSetting pose 101.
    { config_id = 1001, monster_id = 29170103, level = 1, pose_id = 101,
      pos = { x = 22, y = 1292, z = -15120.94 }, rot = { x = 0, y = 90, z = 0 } }
}
gadgets = {
    { config_id = 1002, gadget_id = 70210106, level = 1, persistent = true,
      pos = { x = 22, y = 1292, z = -15120.94 }, rot = { x = 0, y = 90, z = 0 },
      boss_chest = { monster_config_id = 1001, resin = 60, life_time = 1800, take_num = 1 } }
}
npcs = {}
regions = {}
points = {}
variables = {}
garbages = {}
triggers = {
    { config_id = 1001003, name = "ANY_MONSTER_DIE_1003", event = EventType.EVENT_ANY_MONSTER_DIE,
      source = "", condition = "boss_defeated", action = "show_reward" }
}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = { 1001 }, gadgets = {}, regions = {}, triggers = { "ANY_MONSTER_DIE_1003" }, rand_weight = 100 }
}

function boss_defeated(context, evt)
    return evt.param1 == 1001
end

function show_reward(context, evt)
    return ScriptLib.CreateGadget(context, { config_id = 1002 })
end
