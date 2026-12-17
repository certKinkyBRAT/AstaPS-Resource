-- Starforge fallback. The exit has the same transfer position as scene 20342.
-- Use that arena's spawn area until a native 20412 scene script is available.
scene_config = {
    begin_pos = { x = 400, z = 1000 },
    size = { x = 1024, z = 1024 },
    born_pos = { x = 500, y = 250.014, z = 1514 },
    born_rot = { x = 0, y = 180, z = 0 },
    born_point_list = {},
    die_y = 240,
    city_id = 8,
    vision_anchor = { x = 0, z = 0 }
}
for i = 1, 4 do
    local born_point_list_entry = {
        pos = { x = 500 + (i - 1) * 2, y = 250.014, z = 1514 },
        rot = scene_config.born_rot
    }
    scene_config.born_point_list[i] = born_point_list_entry
end
blocks = { 20412 }
block_rects = { { min = { x = 400, z = 1000 }, max = { x = 1424, z = 2024 } } }
dummy_points = {}
routes_config = {}
