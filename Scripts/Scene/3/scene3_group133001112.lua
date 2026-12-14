-- Eagle's Gate. Keep the original approach region and unlock without the one-off battle.
local base_info = { group_id = 133001112 }
monsters = {}
npcs = {}
gadgets = {}
regions = {
    { config_id = 101, shape = RegionShape.SPHERE, radius = 31.8, pos = { x = 1339.578, y = 299.389, z = -1861.089 }, area_id = 2 }
}
triggers = {
    { config_id = 1000101, name = "ENTER_REGION_101", event = EventType.EVENT_ENTER_REGION, source = "", condition = "condition_EVENT_ENTER_REGION_101", action = "action_EVENT_ENTER_REGION_101" }
}
variables = {}
init_config = { suite = 1, end_suite = 0, rand_suite = false }
suites = {
    { monsters = {}, gadgets = {}, regions = { 101 }, triggers = { "ENTER_REGION_101" }, rand_weight = 100 }
}

function condition_EVENT_ENTER_REGION_101(context, evt)
    return evt.param1 == 101 and ScriptLib.GetRegionEntityCount(context, { region_eid = evt.source_eid, entity_type = EntityType.AVATAR }) > 0
end

function action_EVENT_ENTER_REGION_101(context, evt)
    return ScriptLib.UnlockEaglesGate(context)
end
