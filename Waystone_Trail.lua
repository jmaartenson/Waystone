local Trail = {}
Waystone.Trail = Trail

local world = {display="EA_Window_WorldMapZoneViewMapDisplay", count=0}
local minimaps = {
    {parent="CMapWindow", display="CMapWindowMapDisplay", count=0},
    {parent="RectMapWindow", display="RectMapWindowDisplay", count=0},
    {parent="Minmap", display="MinmapMapDisplay", count=0},
    {parent="EA_Window_OverheadMap", display="EA_Window_OverheadMapMapDisplay", round=true, count=0},
}
local spans = {[0]=8192, [1]=6144, [2]=4096}
local activeMini

local function trim(map, count)
    for i = count+1, map.count do
        local name = map[i].name
        if DoesWindowExist(name) then WindowSetShowing(name, false) end
    end
    map.count = count
end

local function hide(map)
    if not map then return end
    trim(map, 0)
    map.x = nil
end

function Trail.Clear()
    hide(world)
    hide(activeMini)
    activeMini = nil
end

-- Reuse each map's children. Only change a dot when its pixel or scale changes.
local function place(map, index, x, y)
    local dot = map[index]
    if not dot then
        dot = {name="WaystoneTrail"..map.display..index}
        map[index] = dot
    end
    local name = dot.name
    if index > map.count and not DoesWindowExist(name) then
        CreateWindowFromTemplate(name, "WaystoneTrailDotTemplate", map.display)
        if not DoesWindowExist(name) then return false end
        dot.scale = nil
    end
    if dot.scale ~= map.scale then
        WindowSetScale(name, map.scale)
        dot.scale, dot.x = map.scale, nil
    end
    x, y = math.floor(x+0.5), math.floor(y+0.5)
    if x ~= dot.x or y ~= dot.y then
        WindowSetOffsetFromParent(name, x-4, y-4)
        dot.x, dot.y = x, y
    end
    if index > map.count then WindowSetShowing(name, true) end
    return true
end

local function line(map, x, y, dx, dy, spacing)
    local length = math.sqrt(dx*dx + dy*dy)
    -- Reserve space for the player arrow and destination marker.
    local limit = length - 8
    if map.round then
        limit = math.min(limit, math.min(map.width, map.height)/2 - 6)
    elseif map ~= world then
        -- Size the gaps from the visible part, even for a faraway target.
        limit = math.min(limit, math.max(map.width, map.height))
    end
    local count = 0
    if limit >= 16 then
        local step = math.max(spacing, limit/80)
        for distance = 16, limit, step do
            local px, py = x+dx*distance/length, y+dy*distance/length
            if px < 5 or py < 5 or px > map.width-5 or py > map.height-5 then break end
            if not place(map, count+1, px, py) then break end
            count = count+1
        end
    end
    trim(map, count)
end

local function changed(map, x, y, tx, ty, zoom)
    local w, h = WindowGetDimensions(map.display)
    local scale = WindowGetScale(map.display)
    if not w or not h or w < 16 or h < 16 or not scale or scale <= 0 then return hide(map) end
    if map.x == x and map.y == y and map.tx == tx and map.ty == ty and map.zoom == zoom
        and map.width == w and map.height == h and map.scale == scale then return false end
    map.x, map.y, map.tx, map.ty, map.zoom = x, y, tx, ty, zoom
    map.width, map.height, map.scale = w, h, scale
    return true
end

local function minimap()
    if not GetOverheadMapZoomLevel then return end
    for _, map in ipairs(minimaps) do
        if DoesWindowExist(map.display) and WindowGetShowing(map.display)
            and (not DoesWindowExist(map.parent) or WindowGetShowing(map.parent)) then return map end
    end
end

local function drawWorld(t, origin)
    local view = EA_Window_WorldMap
    if not view or not GameDefs or not GameDefs.MapLevel or not MapGetPointForCoordinates
        or not DoesWindowExist(world.display)
        or view.currentLevel ~= GameDefs.MapLevel.ZONE_MAP or view.currentMap ~= t.playerZone
        or not WindowGetShowing("EA_Window_WorldMap") then return hide(world) end
    local x, y = t.x-origin[1], t.y-origin[2]
    local tx, ty = t.worldX-origin[1], t.worldY-origin[2]
    if not changed(world, x, y, tx, ty) then return end
    -- On a connected map, project only as far as the shared grid edge.
    if t.zone ~= t.playerZone then
        local dx, dy = tx-x, ty-y
        local f = 1
        if tx < 1 and dx < 0 then f = (1-x)/dx elseif tx > 65535 and dx > 0 then f = (65535-x)/dx end
        if ty < 1 and dy < 0 then f = math.min(f, (1-y)/dy)
        elseif ty > 65535 and dy > 0 then f = math.min(f, (65535-y)/dy) end
        tx, ty = x+dx*f, y+dy*f
    end
    local ax, ay = MapGetPointForCoordinates(world.display, x, y)
    local bx, by = MapGetPointForCoordinates(world.display, tx, ty)
    if not ax or not ay or not bx or not by then return hide(world) end
    line(world, ax, ay, bx-ax, by-ay, 15)
end

function Trail.Draw(t, origin)
    -- Use world positions even if the camera still uses the previous zone.
    if not t.x or t.positionZone ~= t.playerZone or t.arrived or not t.worldX then return Trail.Clear() end
    if t.x < origin[1] or t.x > origin[1]+65536 or t.y < origin[2] or t.y > origin[2]+65536 then
        return Trail.Clear()
    end
    drawWorld(t, origin)
    local map = minimap()
    if map ~= activeMini then hide(activeMini); activeMini = map end
    if not map then return end
    local zoom = GetOverheadMapZoomLevel()
    local span = zoom and spans[math.floor(zoom+0.5)]
    if not span then return hide(map) end
    local dx, dy = t.worldX-t.x, t.worldY-t.y
    if changed(map, dx, dy, nil, nil, zoom) then
        local unit = map.width/span
        line(map, map.width/2, map.height/2, dx*unit, dy*unit, 11)
    end
end
