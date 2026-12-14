-- Icebound Reflection, Crystal-Tree Grotto, paired guards. Independent handbook camp 105.
-- Reconstructed from 7.2 map sightings. Second position estimated from the two map pins.
local base_info = { group_id = 133724957 }

monsters = {
    { config_id = 957001, monster_id = 20090101, pos = { x = 10643.810, y = -66.431, z = 3947.951 }, rot = { x = 0, y = 0, z = 0 }, level = 36, pose_id = 201 },
    { config_id = 957002, monster_id = 20090101, pos = { x = 10652.560, y = -66.431, z = 3941.826 }, rot = { x = 0, y = 0, z = 0 }, level = 36, pose_id = 201 }
}
npcs = {}
gadgets = {}
regions = {}
triggers = {}
variables = {}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = { 957001, 957002 }, gadgets = {}, regions = {}, triggers = {}, rand_weight = 100 }
}
