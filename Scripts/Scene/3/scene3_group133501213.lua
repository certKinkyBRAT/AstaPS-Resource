-- Warrior's Challenge at NPC 6169. The NPC is supplied by the quest or born data.
local base_info = { group_id = 133501213 }
monsters = {}
npcs = {}
regions = {}
variables = {}
triggers = {}
gadgets = {
    { config_id = 213327, gadget_id = 73002092, pos = { x = -1658.999, y = 114.679, z = 8384.092 }, rot = { x = 0, y = 0, z = 0 }, level = 1, state = 0 }
}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = {}, gadgets = { 213327 }, regions = {}, triggers = {}, rand_weight = 100 }
}
