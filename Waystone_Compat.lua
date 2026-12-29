-- Translate positional calls to the current API. No routing or ownership
-- rules belong here. Remove this file and its manifest entry together.
local ws = Waystone
local waypoint, mapPoint, spawn = ws.SetWaypoint, ws.SetMapPoint, ws.SetSpawn
local flight, service = ws.SetNearestFlight, ws.SetNearestService

local function positional(value, extra, options)
    return type(value) == "string" or type(value) == "wstring" or extra ~= nil or options ~= nil
end

local function fields(options, label, height, npc)
    if options ~= nil and type(options) ~= "table" then return false end
    return {addonId=options and options.addonId, label=label, height=height, npc=npc}
end

function ws.SetWaypoint(zone, x, y, value, height, npc, options)
    if positional(value, height, options) or npc ~= nil then value = fields(options, value, height, npc) end
    return waypoint(zone, x, y, value)
end

function ws.SetMapPoint(zone, x, y, value, reserved, options)
    if reserved ~= nil then return false, "Invalid map point options." end
    if positional(value, nil, options) then value = fields(options, value) end
    return mapPoint(zone, x, y, value)
end

function ws.SetSpawn(zone, x, y, name, value, options)
    if type(value) == "number" or options ~= nil then value = fields(options, nil, value) end
    return spawn(zone, x, y, name, value)
end

local function position(value, y, options)
    if y == nil and options == nil then return value end
    if options ~= nil and type(options) ~= "table" then return false end
    return {addonId=options and options.addonId, worldX=value, worldY=y}
end

function ws.SetNearestFlight(value, y, options)
    return flight(position(value, y, options))
end

function ws.SetNearestService(name, value, y, options)
    return service(name, position(value, y, options))
end
