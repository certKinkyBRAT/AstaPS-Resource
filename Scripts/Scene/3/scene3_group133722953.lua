-- Icebound Reflection, Kresnik Kristall Mines, after 77113. Independent handbook camp 105.
-- Reconstructed from 7.2 map sightings. Second position estimated from the two map pins.
local base_info = { group_id = 133722953 }

monsters = {
    { config_id = 953001, monster_id = 20090101, pos = { x = 10018.140, y = -494.967, z = 3838.272 }, rot = { x = 0, y = 0, z = 0 }, level = 36, pose_id = 201 },
    { config_id = 953002, monster_id = 20090101, pos = { x = 10029.015, y = -494.967, z = 3851.022 }, rot = { x = 0, y = 0, z = 0 }, level = 36, pose_id = 201 }
}
npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = { 953001, 953002 }, gadgets = {}, regions = {}, triggers = {}, rand_weight = 100 }
}
