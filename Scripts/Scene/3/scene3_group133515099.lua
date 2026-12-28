-- Warrior's Challenge at NPC 6423. The NPC is supplied by the quest or born data.
local base_info = { group_id = 133515099 }
monsters = {}
npcs = {}
regions = {}
variables = {}
triggers = {}
gadgets = {
    { config_id = 99005, gadget_id = 73002092, pos = { x = -2396.456, y = 225.299, z = 9765.566 }, rot = { x = 0, y = 0, z = 0 }, level = 1, state = 0 }
}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = {}, gadgets = { 99005 }, regions = {}, triggers = {}, rand_weight = 100 }
}
