-- Use Metatron S01 AVATARTRANS_POS facing CENTER_POS. The quit point's
-- tranPos still points to the Doctor's arena, unlike its local pos.
scene_config = {
    -- Include the four Divine Laws arenas and RipSpace's loading platform.
    begin_pos = { x = -1024, z = -15616 },
    size = { x = 5632, z = 6144 },
    born_pos = { x = 35.55, y = 1292.5, z = -15121.56 },
    born_rot = { x = 0, y = 270, z = 0 },
    born_point_list = {},
    die_y = 1282,
    city_id = 8,
    vision_anchor = { x = 0, z = 0 }
}
local spawn = scene_config.born_pos
for i, offset in ipairs({ {0, 0}, {0, 1.75}, {0, -1.75}, {1.75, 0} }) do
    local born_point_list_entry = {
        pos = { x = spawn.x + offset[1], y = spawn.y, z = spawn.z + offset[2] },
        rot = scene_config.born_rot
    }
    scene_config.born_point_list[i] = born_point_list_entry
end
blocks = { 20412 }
block_rects = { { min = scene_config.begin_pos, max = { x = 4608, z = -9472 } } }
dummy_points = {}
routes_config = {}
