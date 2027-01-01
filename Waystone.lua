Waystone = {}
local GPS = Waystone
-- The panel and link handlers capture these during loading. Public calls
-- accept only addon options, never the panel's request or saved record.
local actions = {}
GPS.PlayerActions = actions
local window = "WaystoneWindow"
local arrow = window .. "Arrow"
local preview = "WaystonePreview"
local mapDisplay = "EA_Window_WorldMapZoneViewMapDisplay"
local mapPin = "WaystoneMapPin"
local events = SystemData.Events
local directions = {"N", "NE", "E", "SE", "S", "SW", "W", "NW"}
-- The destination stays fixed while the arrow follows a flight master,
-- guild entrance, portal or tunnel along the route.
local destination, target, registered, waitingNearest
local defaults = {scale=100, launcher=true, locked=false, clickthrough=false, eta=true,
    gem=true, flames=true, chime=true, trail=false, mmnavigator=false, myRanks=false,
    confirmSet=false, confirmReplace=true, confirmClear=false, confirmChatSet=false, confirmChatReplace=true}

function actions.LoadSettings(reset)
    local settings = GPS.settings
    if type(settings) ~= "table" then settings = {} end
    if type(settings.history) ~= "table" then settings.history = {} end
    if settings.flames == nil then settings.flames = settings.ring end
    settings.ring = nil
    if settings.confirmChat ~= nil then
        if settings.confirmChatSet == nil then settings.confirmChatSet = settings.confirmChat end
        if settings.confirmChatReplace == nil then settings.confirmChatReplace = settings.confirmChat end
        settings.confirmChat = nil
    end
    for key, value in pairs(defaults) do
        if reset or type(settings[key]) ~= type(value) then settings[key] = value end
    end
    if settings.scale < 80 or settings.scale > 140 or settings.scale % 10 ~= 0 then settings.scale = 100 end
    GPS.settings = settings
end

local function applyArrow()
    WindowSetScale(window, WindowGetScale("Root") * GPS.settings.scale / 100)
    local interactive = not GPS.settings.clickthrough
    WindowSetMovable(window, interactive and not GPS.settings.locked)
    if WindowSetHandleInput then WindowSetHandleInput(window, interactive) end
end

local function ensureWindow(name)
    if DoesWindowExist(name) then return true end
    CreateWindow(name, false)
    return DoesWindowExist(name)
end

local function hidePreview()
    if DoesWindowExist(preview) and WindowGetShowing(preview) then
        WindowStopAlphaAnimation(preview)
        WindowSetShowing(preview, false)
    end
end

-- A separate window lets the sample fade without affecting a live route.
function actions.PreviewSize()
    if not ensureWindow(window) then return end
    applyArrow()
    if target and WindowGetShowing(arrow) then return end
    if not ensureWindow(preview) then return end
    WindowSetScale(preview, WindowGetScale(window))
    WindowClearAnchors(preview)
    if target then
        WindowAddAnchor(preview, "top", window .. "Backing", "bottom", 0, -4)
    else
        WindowAddAnchor(preview, "top", window, "top", 0, 0)
    end
    LabelSetText(preview .. "Title", towstring("Preview  " .. GPS.settings.scale .. "%"))
    WindowSetShowing(preview, true)
    WindowStartAlphaAnimation(preview, Window.AnimationType.SINGLE_NO_RESET_HIDE, 1, 0, 0.25, true, 2.75, 0)
end

-- Scene origins by Zomega. Columns 3 and 4 give the cropped city map
-- origins by Jim 'Ninjas' D and Ian MacLeod.
local origins = {
    [1] = {1032192, 860160}, [2] = {1236992, 892928}, [3] = {1368064, 958464},
    [4] = {1368064, 1024000}, [5] = {1368064, 892928}, [6] = {737280, 843776},
    [7] = {1032192, 794624}, [8] = {1236992, 827392}, [9] = {1368064, 827392},
    [10] = {1368064, 761856}, [11] = {802816, 843776}, [26] = {1302528, 892928},
    [27] = {1433600, 892928}, [100] = {819200, 819200}, [101] = {1015808, 819200},
    [102] = {1212416, 819200}, [103] = {1409024, 753664}, [104] = {1409024, 688128},
    [105] = {1409024, 819200}, [106] = {819200, 884736}, [107] = {1015808, 884736},
    [108] = {1212416, 884736}, [109] = {1409024, 884736}, [110] = {1409024, 950272},
    [120] = {1343488, 819200}, [191] = {196608, 1490944}, [200] = {1015808, 1015808},
    [201] = {819200, 1212416}, [202] = {1409024, 1409024}, [203] = {884736, 1605632},
    [204] = {819200, 1605632}, [205] = {950272, 1605632}, [206] = {1015808, 1081344},
    [207] = {819200, 1277952}, [208] = {1409024, 1474560}, [209] = {1015808, 1605632},
    [210] = {1081344, 1605632}, [220] = {950272, 1474560}, [413] = {229376, 229376},
    [61] = {1368064, 1024000, 1369904, 1025900}, [62] = {196608, 1474560, 199532, 1477283},
    [161] = {409600, 98304, 411300, 99932}, [162] = {98304, 98304, 100857, 100264},
}

-- Guild interiors have a scene grid but no zone map.
local hallCity = {[198]=162, [178]=161}
origins[198] = {1310720,1540096}
origins[178] = {327680,229376}
local hallRoutes = {
    [162]={inside=198, arrival={17538,49487}, exit={17661,49485,28012,"Sigmar's Hammer Exit"}},
    [161]={inside=178, arrival={29558,28488}, exit={29555,28540,20386,"The Viper Pit Exit"}},
    [62]={deck=28, portal={30859,34788,10989,"Flight portal"}, arrival={5933,20813},
        toRoom={5927,20676,nil,"War Room portal"}},
    [61]={portal={28625,23839,10323,"Flight portal"}, arrival={22063,25903},
        toRoom={22106,25914,nil,"WAAAGH! Room portal"}},
}

local function guildAccess()
    local guild = GameData.Guild
    return guild and (guild.m_GuildID or 0) > 0 and (guild.m_GuildRank or 0) >= 6
end

local areaNames = {}
local function inArea(zone, id)
    local area = GameData.Player.area
    if not id or not area or not area.name or not GetZoneAreaName then return false end
    local key = zone*1000 + id
    local name = areaNames[key]
    if not name then
        name = GetZoneAreaName(zone,id)
        if not name or name == towstring("") then return false end
        areaNames[key] = name
    end
    return area.name == name
end

-- Wurrog's deck has no area name. Both portals land within 110 feet
-- of the flight master, on a separate platform from the guild room.
local function onDeck(zone, x, y)
    local path = hallRoutes[zone]
    if not path or not path.portal then return false end
    if inArea(zone,path.deck) then return true end
    if not x or not y then return false end
    local o = origins[zone]
    return (x-o[1]-path.arrival[1])^2 + (y-o[2]-path.arrival[2])^2 <= 2400^2
end

-- The zone can change before the player coordinates during a hall transfer.
-- Connected outdoor maps can share a grid across the border.
local function staleCityPosition(zone,x,y)
    if not hallCity[zone] and not hallRoutes[zone] then return false end
    local o = origins[zone]
    return x < o[1] or y < o[2] or x > o[1]+65536 or y > o[2]+65536
end

-- Cities and Zandri have separate scenes even where their numeric offsets overlap.
local region = {}
for _, maps in ipairs({
    {6,11}, {1,7}, {2,8}, {3,4,5,9,10,26,27},
    {100,106}, {101,107}, {102,108}, {103,104,105,109,110,120},
    {200,206}, {201,207}, {202,208}, {203,204,205,209,210,220},
}) do
    for _, id in ipairs(maps) do region[id] = maps end
end

function GPS.ZoneName(id)
    local name = type(id) == "number" and id > 0 and id % 1 == 0 and GetZoneName and GetZoneName(id)
    return name and towstring((wstring.gsub(name, towstring("%^.*$"), towstring("")))) or towstring("Unknown zone")
end

function GPS.Connected(a, b)
    if type(a) ~= "number" or type(b) ~= "number" then return false end
    return a == b or (region[a] ~= nil and region[a] == region[b])
end

-- Each fortress has one adjoining campaign zone. Flights can lead out,
-- but a fortress is never a shortcut from another map.
local fortExit = {[4]=3,[10]=9,[104]=103,[110]=109,[204]=203,[210]=209}
local tierFour = {[region[3]]=true,[region[105]]=true,[region[205]]=true}
local garden, zandri = 413, 191
local trainer = {C=true, R=true, T=true}

-- During a siege, city services move to the evacuation camp. Missing
-- campaign data and SHUTDOWN both leave services in the capital.
local citySite = {[162]=true,[161]=true,[110]=true,[104]=true}
local function inactiveSite()
    local order = tonumber(GameData.Player.realm) == 1
    local ids, states = GameData.CityId, SystemData.CityStates
    local id = ids and ids[order and "EMPIRE" or "CHAOS"]
    local city = id and GetCampaignCityData and GetCampaignCityData(id)
    local phase = city and city.cityState
    if phase and states and (phase == states.STARTUP or phase == states.OPEN
        or phase == states.PILLAGE or phase == states.KINGUNLOCKED or phase == states.MARTIAL) then
        return order and 162 or 161
    end
    return order and 110 or 104
end

local routes = {origins=origins, halls=hallRoutes, onDeck=onDeck, inArea=inArea,
    guildAccess=guildAccess, inactiveSite=inactiveSite}
actions.Routes = routes

-- Keep physical connections for manual waypoints. Services treat a fort
-- as its own map, with an outbound exception for flights below.
local function inRange(kind, zone, other, guildZones)
    if zone == other then return true end
    if kind and (kind == "X" or fortExit[zone] or fortExit[other]) then return false end
    return GPS.Connected(zone, other) or (guildZones and guildZones[other])
end

-- Keep the service list and Nearest in the same order. Only trainer
-- searches can prefer a flight over another map in the same region.
local currentMap, viaGarden, connected, capital, secondCapital, distant = 1, 2, 3, 4, 5, 6
local function zonePriority(kind, zone, other, guildZones)
    if zone == other then return currentMap end
    if kind == "F" and fortExit[zone] == other then return connected end
    if inRange(kind, zone, other, guildZones) then return connected end
    if trainer[kind] and zone ~= zandri and not fortExit[zone] then
        if other == garden and (kind == "C" or kind == "R") then return viaGarden end
        if tierFour[region[zone]] then
            local order = tonumber(GameData.Player.realm) == 1
            if other == (order and 162 or 161) then return capital end
            if other == (order and 62 or 61) then return secondCapital end
        end
    end
    return distant
end

function actions.ZoneList(current, kind, locations)
    local list = {}
    local guildZones = kind and kind~="F" and routes.GuildZones and routes.GuildZones(current)
    for id in pairs(locations or origins) do
        if locations or not hallCity[id] then
            local name = GPS.ZoneName(id)
            local order = zonePriority(kind, current, id, guildZones)
            local rank = order == currentMap and 1 or (order == connected and 2 or 3)
            list[#list+1] = {id=id, name=name, rank=rank, key=wstring.lower(name), order=order}
        end
    end
    table.sort(list, function(a, b)
        if a.order ~= b.order then return a.order < b.order end
        if a.key ~= b.key then return a.key < b.key end
        return a.id < b.id
    end)
    return list
end

function GPS.ZoneList(current)
    return actions.ZoneList(current)
end

-- Opposite points sit at different depths.
-- Their harmonic mean removes the perspective bias from each axis.
local function axis(x, y, z, center, dx, dy)
    local plus, a = WorldToScreen(x + dx, y + dy, z)
    local minus, b = WorldToScreen(x - dx, y - dy, z)
    if not plus or not minus then return end
    a, b = a - center, center - b
    if a*b <= 0 then return (a+b)/2 end
    return 2*a*b/(a+b)
end

local function headingAt(x, y, z)
    local visible, center, centerY = WorldToScreen(x, y, z)
    if not visible then return end
    local east = axis(x, y, z, center, 48, 0)
    local south = axis(x, y, z, center, 0, 48)
    if not east or not south or east*east + south*south < 16 then return end
    return math.deg(math.atan2(south, east)), centerY
end

local function camera(t, elapsed)
    if t.retry > 0 then
        t.retry = t.retry - elapsed
        if t.retry > 0 then return end
    end
    -- Reuse a visible height. When it leaves the view, search nearby
    -- first and spread the rest of the 16-bit height range over ticks.
    if t.z then
        local heading, centerY = headingAt(t.sceneX, t.sceneY, t.z)
        if heading then
            t.tried, t.missed = 0, 0
            return heading, centerY
        end
        -- Recheck the cached height first on the next tick.
        t.missed = t.missed + elapsed
        t.start = t.z
    end
    -- A seamless crossing can keep the previous scene. Probe the other
    -- origins only during acquisition, sharing one search budget.
    local maps = region[t.playerZone]
    local budget = maps and math.floor(24 / #maps) or 24
    for _ = 1, budget do
        local n = t.tried
        local step = n % 2 == 0 and n / 2 or -(n+1) / 2
        local z = -((step * 128 - t.start) % 65536)
        local heading, centerY
        if z ~= t.z then heading, centerY = headingAt(t.sceneX, t.sceneY, z) end
        if not heading and maps then
            for _, id in ipairs(maps) do
                local origin = origins[id]
                if origin ~= t.origin then
                    local x, y = t.x - origin[1], t.y - origin[2]
                    heading, centerY = headingAt(x, y, z)
                    if heading then
                        t.sceneX, t.sceneY, t.origin = x, y, origin
                        break
                    end
                end
            end
        end
        if heading then
            t.z, t.tried, t.missed = z, 0, 0
            return heading, centerY
        end
        t.tried = n + 1
        if t.tried == 512 then
            t.retry, t.tried = 2, 0
            return
        end
    end
    if t.z and t.missed < 0.2 then return t.heading end
end

-- Estimate time from the distance actually closed during the last second.
-- A stopped player or one moving away has no meaningful arrival time.
local function updateEta(t, elapsed)
    t.seconds = t.seconds + elapsed
    if t.seconds < 1 then return end
    local speed = (t.sample - t.feet) / t.seconds
    t.sample, t.seconds = t.feet, 0
    if speed > 1 then
        t.speed = t.speed and (t.speed + speed)/2 or speed
        t.eta = math.ceil(t.feet / t.speed)
    else
        t.speed, t.eta = nil, nil
    end
end

-- AttachWindowToWorldObject needs the live ID from a hover or target.
local marker, foot = "WaystoneMarker", "WaystoneFoot"
local slots = {"mouseovertarget", "selffriendlytarget", "selfhostiletarget"}

local function stopTargetListener(t)
    if t.listening then
        UnregisterEventHandler(events.PLAYER_TARGET_UPDATED, "Waystone.TargetUpdated")
        t.listening = nil
    end
end

local function stopMarker(t)
    if not t.near then return end
    stopTargetListener(t)
    if t.attached then DetachWindowFromWorldObject(marker, t.id) end
    WindowSetShowing(marker, false)
    WindowSetShowing(foot, false)
    t.near, t.id, t.attached, t.high, t.visible, t.noBase = nil, nil, nil, nil, nil, nil
    t.px, t.py, t.mx, t.my = nil, nil, nil, nil
end

-- NPC spawn positions use the full zone grid, independent of the current
-- camera origin and of the cropped map coordinates used for manual input.
local departureCache = {[1]={}, [2]={}}
local function departure(zone, spawn, door, extra)
    local step = door or spawn
    local area = door and spawn.hall or zone
    local origin = origins[area]
    return {zone=zone, spawn=spawn, name=towstring(spawn[4]), door=door, extra=extra,
        worldX=origin[1]+step[1], worldY=origin[2]+step[2], height=step[3]}
end

local function walk(a,b)
    return math.sqrt((a[1]-b[1])^2 + (a[2]-b[2])^2)
end

-- Cache the approaches. Guild access and the player's room can change mid-route.
local function addHall(list,city,side,realm)
    local path = hallRoutes[city]
    local halls = GPS.Services and GPS.Services.W and GPS.Services.W[side]
    local door = halls and halls[city] and halls[city][1]
    if not path or not door then return end
    local zone = path.inside or city
    for _, spawn in ipairs(realm[zone] or {}) do
        if spawn.hall == city then
            local extra = walk(path.arrival,spawn)
            if path.portal then
                list.deck = departure(zone,spawn)
                list.portal = departure(zone,spawn,path.portal,extra)
                extra = extra + walk(door,path.portal)
            end
            list.gate = departure(zone,spawn,door,extra)
        end
    end
end

local function hallStep(list,city,x,y)
    if not list.gate or not guildAccess() then return end
    if list.deck and onDeck(city,x,y) then return list.deck end
    if list.portal and inArea(city,list.gate.door.enterArea) then return list.portal end
    return list.gate
end

local function departures(zone)
    local side = tonumber(GameData.Player.realm)
    local realm = GPS.FlightMasters and GPS.FlightMasters[side]
    if not realm or not origins[zone] then return end
    local outside = fortExit[zone]
    local blocked = citySite[zone] and inactiveSite() == zone
    if blocked and not outside then return end
    local maps = not outside and region[zone]
    if outside and (blocked or not realm[zone]) then zone = outside end
    -- A single exit map and its entire region have different flight lists.
    local cache, key = departureCache[side], maps or zone
    if cache[key] then return cache[key] end
    local list = {}
    for _, id in ipairs(maps or {zone}) do
        local spawns = realm[id]
        if spawns and inRange("F", zone, id) then
            for _, spawn in ipairs(spawns) do
                if not spawn.hall or hallCity[id] then list[#list+1] = departure(id,spawn) end
            end
        end
    end
    if hallRoutes[zone] then addHall(list,zone,side,realm) end
    if #list > 0 then
        cache[key] = list
        return list
    end
end

local function nearest(list, x, y, zone, localFirst, paths)
    local best, distance, priority
    for _, flight in ipairs(list) do
        local rank = localFirst and flight.zone ~= zone and 2 or 1
        local dx, dy = flight.worldX-x, flight.worldY-y
        local cost = dx*dx + dy*dy
        if paths then
            local feet = routes.Best(paths,flight.zone,flight.worldX,flight.worldY,math.sqrt(cost)/12)
            cost = (feet*12)^2
        end
        if not best or rank < priority or (rank == priority and cost < distance) then
            best, distance, priority = flight, cost, rank
        end
    end
    local via = hallStep(list,zone,x,y)
    if via then
        local dx, dy = via.worldX-x, via.worldY-y
        if via ~= list.gate or math.sqrt(dx*dx+dy*dy) + via.extra < math.sqrt(distance) then return via end
    end
    return best
end

local function chooseDeparture(t, x, y)
    local best = (t.fixedHall and hallStep(t.flights,t.playerZone,x,y))
        or nearest(t.flights, x, y, t.playerZone, trainer[destination.preset])
    if best == t.flight then return end
    stopMarker(t)
    t.landing, t.offered, t.chimed = nil, nil, nil
    local door = best.door
    local title = door and towstring(door[4]) or towstring("Flight master")
    t.flight, t.zone, t.height, t.door = best, door and best.spawn.hall or best.zone, best.height, door
    t.npc = wstring.lower(door and title or best.name)
    t.objectName = door and door.objectName and wstring.lower(towstring(door.objectName))
    LabelSetText(window .. "Title", title)
    t.worldX, t.worldY = best.worldX, best.worldY
    t.floor, t.eta, t.speed, t.sample, t.seconds = nil, nil, nil, nil, 0
    actions.RefreshActive()
end

local function foundMarker(t)
    if t.chimed then return end
    t.chimed = true
    if not t.flights and not t.exit then destination.chimed = true end
    local sound = GameData.Sound and GameData.Sound.HELP_TIPS_NEW
    if GPS.settings.chime and type(sound) == "number" and type(PlaySound) == "function" then PlaySound(sound) end
end

local function matchTarget(t, unit)
    local info = TargetInfo
    local static = t.mailbox or t.tunnel or t.door
    if static then
        local types = SystemData.TargetObjectType
        if not types or not types.STATIC or not info.UnitType or info:UnitType(unit) ~= types.STATIC then return end
    elseif not info:UnitIsNPC(unit) then
        return
    end
    local id = info:UnitEntityId(unit)
    local name = info:UnitName(unit)
    if not name or type(id) ~= "number" or id <= 0 then return end
    local clean = wstring.lower((wstring.gsub(name, towstring("%^.*$"), towstring(""))))
    if clean == t.npc or clean == t.objectName then
        t.id = id
        stopTargetListener(t)
        -- Keep entrance markers at the opening even on hover.
        if static and t.height and WorldToScreen then
            t.noBase = not t.mailbox
            return
        end
        t.attached = true
        WindowSetShowing(marker, false)
        AttachWindowToWorldObject(marker, id)
        if GPS.settings.gem then foundMarker(t) end
    end
end

function GPS.TargetUpdated(unit)
    if target and target.listening then matchTarget(target, unit) end
end

local gemSize, flameWidth = 48
local function startMarker(t)
    if not ensureWindow(marker) or not ensureWindow(foot) then return end
    if not t.height and gemSize ~= 48 then
        WindowSetDimensions(marker .. "Gem", 48, 48)
        gemSize = 48
    end
    WindowSetShowing(marker .. "Gem", GPS.settings.gem)
    WindowSetShowing(foot .. "Flames", GPS.settings.flames and t.height ~= nil)
    t.near = true
    if events.PLAYER_TARGET_UPDATED and AttachWindowToWorldObject and DetachWindowFromWorldObject
        and TargetInfo and TargetInfo.UnitIsNPC and TargetInfo.UnitName
        and TargetInfo.UnitEntityId then
        for _, unit in ipairs(slots) do
            matchTarget(t, unit)
            if t.id then return end
        end
        t.listening = true
        RegisterEventHandler(events.PLAYER_TARGET_UPDATED, "Waystone.TargetUpdated")
    end
end

-- The camera pivots roughly six feet above the player. Estimate the floor
-- from the local vertical projection, only close to a known spawn.
local function floorHint(t, y)
    local res = SystemData.screenResolution
    if not t.z or not res or not WorldToScreen then return end
    -- The camera center can still be visible when the heading probes fail.
    if not y then
        local ok, _, row = WorldToScreen(t.sceneX, t.sceneY, t.z)
        if not ok then return end
        y = row
    end
    local step = y > res.y/2 and -24 or 24
    local visible, _, other = WorldToScreen(t.sceneX, t.sceneY, t.z + step)
    if not visible or math.abs(other-y) < 3 then return end
    local pivot = -t.z + (y - res.y/2) * step / (other-y)
    local difference = t.height - (pivot - 72)
    if difference > 144 then return "Above" end
    if difference < -144 then return "Below" end
    return "Here"
end

local function updateProximity(t, centerY)
    if not t.npc then return end
    if t.playerZone ~= t.zone or t.feet > 120 then
        t.floor = nil
        stopMarker(t)
        return
    end
    t.floor = t.height and floorHint(t, centerY)
    if not t.near then startMarker(t) end
    -- A flight master on a platform can be visible from the stairs.
    -- Keep listening for a match even when hiding the estimated spawn.
    if not t.id and (t.floor == "Above" or t.floor == "Below") then
        if t.high then WindowSetShowing(marker, false); t.high = false end
        if t.visible then WindowSetShowing(foot, false); t.visible = false end
    end
end

-- Some models hide the native base anchor. Fall back to the projected
-- spawn after one failed attempt, until we attach to another object.
local function placeFlames(t, visible, px, py, scale, elapsed)
    if visible and t.id and not t.noBase and MoveWindowToWorldObject then
        MoveWindowToWorldObject(foot, t.id, 0)
        t.noBase = not WindowGetShowing(foot)
        t.px, t.visible = nil, not t.noBase
    end
    if visible and (not t.id or t.noBase or not MoveWindowToWorldObject)
        and (px ~= t.px or py ~= t.py or t.scale ~= scale) then
        WindowSetOffsetFromParent(foot, px/scale - 1, py/scale - 1)
        t.px, t.py = px, py
    end
    if visible ~= t.visible then WindowSetShowing(foot, visible) end
    t.visible = visible
    if not visible then return end
    t.fireTime = ((t.fireTime or 0) + elapsed) % 1.6
    local frame = math.floor(t.fireTime * 20)
    if frame ~= t.fireFrame then
        DynamicImageSetTexture(foot .. "Flames", "Waystone_Flames", frame%8*128, math.floor(frame/8)*64)
        t.fireFrame = frame
    end
end

local function sizeMarker(rise, large)
    if GPS.settings.gem then
        local minimum = large and 72 or 48
        local size = math.floor(math.max(minimum, math.min(large and 104 or 80, rise*0.2)))
        if math.abs(size - gemSize) >= 3 or (size == minimum and gemSize ~= minimum) then
            WindowSetDimensions(marker .. "Gem", size, size)
            gemSize = size
        end
    end
    if not GPS.settings.flames then return end
    local width = math.floor(math.max(large and 108 or 54, math.min(480, rise*0.68)))
    if flameWidth and math.abs(width - flameWidth) < 5 then return end
    flameWidth = width
    local fire = foot .. "Flames"
    WindowSetDimensions(fire, width, width/2)
    -- The base of the fire is 17 pixels above the bottom of a 64-pixel frame.
    WindowClearAnchors(fire)
    WindowAddAnchor(fire, "center", foot, "bottom", 0, width*17/128)
end

local function projectMarker(t, elapsed)
    if not t.height or (not t.id and (t.floor == "Above" or t.floor == "Below")) then return end
    local flames = GPS.settings.flames
    if not flames and not GPS.settings.gem then return end
    if t.attached and not flames and t.elapsed ~= 0 then return end
    local x, y, z = t.worldX - t.origin[1], t.worldY - t.origin[2], -t.height
    local scale = WindowGetScale(marker)
    -- Project both markers from the lip so they follow the arch at any zoom.
    local large = t.door or (t.tunnel and t.tunnel.large)
    if t.tunnel then z = z - (large and 36 or 18) end
    local rise = t.door and t.door.rise or (t.mailbox and 160 or (large and 240 or 120))
    local high, mx, my = WorldToScreen(x, y, z - rise)
    local visible, px, py = WorldToScreen(x, y, z)
    if high and visible then
        sizeMarker(math.abs(py-my)/scale * (t.mailbox and 0.75 or 1), large)
    elseif visible or high then
        -- When zoomed in, only part of the NPC may fit on screen.
        local step = large and 48 or 24
        local ok, _, other = WorldToScreen(x, y, z - (visible and step or rise-step))
        if ok then sizeMarker(math.abs(other - (visible and py or my))*5/scale, large) end
    end
    if flames then placeFlames(t, visible, px, py, scale, elapsed) end
    if not t.attached then
        if high and (mx ~= t.mx or my ~= t.my or t.scale ~= scale) then
            WindowSetOffsetFromParent(marker, mx/scale - 24, my/scale - 84)
            t.mx, t.my = mx, my
        end
        if high ~= t.high then WindowSetShowing(marker, high) end
        t.high = high
    end
    t.scale = scale
    if not t.chimed and ((flames and t.visible) or (GPS.settings.gem and t.high)) then
        foundMarker(t)
    end
end

local function fadeArrow(t, lost)
    t.faded = lost
    local alpha = lost and 0.6 or 1
    local shade = lost and 158 or 255
    if WindowSetTintColor then WindowSetTintColor(arrow, shade, shade, shade) end
    if WindowStartAlphaAnimation and Window and Window.AnimationType and Window.AnimationType.SINGLE_NO_RESET then
        WindowStopAlphaAnimation(arrow)
        WindowStartAlphaAnimation(arrow, Window.AnimationType.SINGLE_NO_RESET,
            WindowGetAlpha(arrow), alpha, 0.18, true, 0, 0)
        t.animated = true
    elseif WindowSetAlpha then
        WindowSetAlpha(arrow, alpha)
    end
end

local function drawArrow(t, heading)
    -- Hold the last frame through a lost camera fix. With no camera API
    -- at all, the north-up arrow is the only available bearing.
    local lost = not heading and type(WorldToScreen) == "function"
    if lost and t.frame then
        if not t.faded then fadeArrow(t, true) end
        return
    end
    local frame = math.floor((t.bearing - (heading or 0)) / 3 + 0.5) % 120
    if frame ~= t.frame then
        DynamicImageSetTexture(arrow, "Waystone_Arrow", (frame % 10)*96, math.floor(frame/10)*80)
        if not t.frame then
            hidePreview()
            WindowSetShowing(arrow, true)
        end
        t.frame = frame
    end
    if lost or t.faded then fadeArrow(t, lost) end
end

-- Standard flight destinations used until the flight master reports offers.
local landings = {[garden]=true}
for _, id in ipairs({1,2,3,5,6,7,8,9,11,100,101,102,103,105,106,107,108,109,200,201,202,203,205,206,207,208,209}) do
    landings[id] = true
end

local function canFly(offer, requireFare)
    local money = GameData.Player.money
    local known = offer.cost and (offer.cost == 0 or money ~= nil)
    return offer.zoneAvailable and (not requireFare or known)
        and (not offer.cost or not money or offer.cost <= money)
end

local function landingZone(offers, requireFare)
    local d = destination
    -- A Nearest Flight request has the departure NPC's coordinates. Never
    -- use those to rank alternate landings in the destination region.
    local requested = d.flightZone or d.zone
    local zone = hallCity[requested] or (d.flightZone and fortExit[requested]) or requested
    local best, distance
    if offers then
        for _, offer in ipairs(offers) do
            local id = offer.zoneNum
            if origins[id] and canFly(offer,requireFare) then
                if id == zone then return id end
                if not d.flightZone and GPS.Connected(zone, id) then
                    local dx = d.worldX - origins[id][1] - 32768
                    local dy = d.worldY - origins[id][2] - 32768
                    local squared = dx*dx + dy*dy
                    if not distance or squared < distance then best, distance = id, squared end
                end
            end
        end
    else
        local side = tonumber(GameData.Player.realm)
        if landings[zone] or (zone==zandri and (d.flightZone or (GameData.Player.zone==garden and d.preset=="M")))
            or (side == 1 and (zone == 162 or zone == 62))
            or (side == 2 and (zone == 161 or zone == 61)) then best = zone end
    end
    return best
end

local function landingHint(offers)
    local best = landingZone(offers)
    if best then return towstring("Fly to ") .. GPS.ZoneName(best) end
    return towstring("Choose a flight")
end

local function draw(t, heading)
    t.heading = heading
    if t.npc and t.playerZone == t.zone and (t.feet <= 5 or (t.offered and t.feet <= 20)) then
        local status = t.floor or "Check height"
        if not t.height then status = t.id and "Arrived" or "Hover over the NPC" end
        if t.step then
            status = t.step.action
        elseif t.exit then
            status = "Leave the guild hall"
        elseif t.flights and t.door then
            status = t.flight == t.flights.portal and "Use the portal" or "Enter the guild hall"
        elseif t.flights and (not t.floor or t.floor == "Here") then
            t.landing = t.landing or landingHint()
            status = t.landing
        elseif status == "Here" then
            status = "Arrived"
        end
        if status ~= t.status then
            t.status, t.frame, t.lastFeet = status, nil, nil
            WindowSetShowing(arrow, false)
            LabelSetText(window .. "Distance", towstring(status))
        end
        return
    end
    t.status = nil
    drawArrow(t, heading)
    local northUp = not heading
    if t.northUp ~= northUp or t.feet ~= t.lastFeet or t.direction ~= t.lastDirection or t.eta ~= t.lastEta or t.floor ~= t.lastFloor then
        local label = t.direction .. "   " .. t.feet .. " ft"
        if northUp then
            label = label .. (WorldToScreen and "   No heading" or "   N up")
        elseif t.floor == "Above" or t.floor == "Below" then
            label = label .. "   " .. t.floor
        elseif GPS.settings.eta and t.eta then
            label = label .. string.format("   %d:%02d", math.floor(t.eta/60), t.eta%60)
        end
        t.lastEta, t.lastFloor = t.eta, t.floor
        LabelSetText(window .. "Distance", towstring(label))
        t.northUp, t.lastFeet, t.lastDirection = northUp, t.feet, t.direction
    end
end

function GPS.FlightOpened()
    if not GetFlightMasterData then return end
    local offers = GetFlightMasterData()
    if actions.SetFlightOffers then actions.SetFlightOffers(offers) end
    local t = target
    if not t or not t.flight or not t.feet or t.feet > 120 then return end
    t.landing, t.offered = landingHint(offers), true
    draw(t, t.heading)
end

-- Only claim the MMNavigator name while opted in and the name is free.
local clearNow
local navigator = {isWPEnabled=false}
local function setNavigator(enabled)
    if enabled and MMNavigator ~= nil and MMNavigator ~= navigator then
        enabled, GPS.settings.mmnavigator = false, false
        TextLogAddEntry("Chat", 0, towstring("MMNavigator is already active."))
    end
    navigator.isWPEnabled = enabled
    if enabled then
        MMNavigator = navigator
    else
        if MMNavigator == navigator then MMNavigator = nil end
        if actions.PendingPin() then GPS.Panel.CancelConfirm() end
        if destination and destination.pinId then clearNow() end
    end
end

local function updateListener(t)
    -- A waypoint at the player's feet has no bearing until they step away.
    local needed = t.arrived or (t.feet and (type(WorldToScreen) == "function" or GPS.settings.trail))
    if needed and not t.updating then
        RegisterEventHandler(events.UPDATE_PROCESSED, "Waystone.Update")
        t.updating = true
    elseif not needed and t.updating then
        UnregisterEventHandler(events.UPDATE_PROCESSED, "Waystone.Update")
        t.updating = nil
    end
end

function actions.ApplySettings()
    setNavigator(GPS.settings.mmnavigator)
    if DoesWindowExist(window) then applyArrow() end
    if not target then return end
    if actions.Trail and target.x and not target.waiting then
        if GPS.settings.trail then actions.Trail.Draw(target, origins) else actions.Trail.Clear() end
        updateListener(target)
    end
    if target.near then
        WindowSetShowing(marker .. "Gem", GPS.settings.gem)
        WindowSetShowing(foot .. "Flames", GPS.settings.flames and target.height ~= nil)
        if not GPS.settings.flames and target.visible then
            WindowSetShowing(foot, false)
            target.visible, target.px = nil, nil
        end
    end
    if target.feet and not target.arrived then
        target.lastFeet = nil
        draw(target, target.heading)
    end
end

-- Keep the display label separate from the name used for NPC matching.
function GPS.GetWaypoint()
    local d = destination
    if not d then return end
    local flight = target.flight
    return {
        zone = d.zone, x = d.mapX, y = d.mapY, height = d.height, fromMap = d.mapPoint ~= nil,
        name = d.npcName, label = d.label, coords = d.coords, addonId = d.addonId, flightZone = d.flightZone,
        waiting = target.waiting == true or target.flights ~= nil or target.exit == true,
        flightMaster = flight and {zone=flight.zone, name=flight.name, height=flight.spawn[3],
            via=flight.door and towstring(flight.door[4]),
            x=flight.spawn[1], y=flight.spawn[2]},
    }
end

function actions.ShortcutName()
    if target and target.step then return towstring(target.step.entry[4]) end
end

local function stopTracking(t)
    if GPS.settings.trail and actions.Trail then actions.Trail.Clear() end
    stopMarker(t)
    if t.areaWatch then UnregisterEventHandler(events.PLAYER_AREA_CHANGED, "Waystone.AreaChanged") end
    if t.cityWatch then UnregisterEventHandler(events.CAMPAIGN_CITY_UPDATED, "Waystone.CityChanged") end
    if t.flightWatch then
        UnregisterEventHandler(events.INTERACT_SHOW_FLIGHTMASTER, "Waystone.FlightOpened")
    end
    if t.faded and WindowSetTintColor then WindowSetTintColor(arrow, 255, 255, 255) end
    if t.animated then WindowStopAlphaAnimation(arrow) end
    if (t.animated or t.faded) and WindowSetAlpha then WindowSetAlpha(arrow, 1) end
    if t.updating then UnregisterEventHandler(events.UPDATE_PROCESSED, "Waystone.Update") end
    UnregisterEventHandler(events.PLAYER_POSITION_UPDATED, "Waystone.Move")
end

function actions.CancelNearest()
    actions.StopPickerWait()
    if not waitingNearest then return end
    waitingNearest = nil
    UnregisterEventHandler(events.PLAYER_POSITION_UPDATED, "Waystone.NearestPosition")
    UnregisterEventHandler(events.PLAYER_ZONE_CHANGED, "Waystone.NearestZoneChanged")
end

local function releaseWaypoint(replacing)
    actions.CancelNearest()
    hidePreview()
    GPS.Panel.CancelLocationShare()
    GPS.Panel.CancelConfirm()
    if not target then return end
    if destination.nearest and events.LOADING_END then
        UnregisterEventHandler(events.LOADING_END, "Waystone.NearestLoaded")
    end
    if destination.mapPoint and DoesWindowExist(mapPin) then WindowSetShowing(mapPin, false) end
    if not target.waiting then stopTracking(target) end
    UnregisterEventHandler(events.PLAYER_ZONE_CHANGED, "Waystone.ZoneChanged")
    target, destination = nil, nil
    -- A replacement refreshes Travel and the panel with the new route.
    if replacing then return end
    if GPS.Travel then actions.TrackTravel() end
    actions.RefreshActive()
end

function GPS.OnHidden()
    releaseWaypoint()
end

-- Automatic arrival, loading and shutdown never require a player response.
clearNow = function()
    releaseWaypoint()
    if DoesWindowExist(window) and WindowGetShowing(window) then WindowSetShowing(window, false) end
end

local function callerId(options)
    if options == nil then return "Addon" end
    if type(options) ~= "table" then return nil end
    local id = options.addonId
    if id == nil or id == 0 or id == "0" then return "Addon" end
    if type(id) == "string" then return string.find(id, "%S") and id or "Addon" end
    if type(id) == "number" and id > 0 and id % 1 == 0 then return id end
end

function actions.ClearWaypoint()
    actions.CancelNearest()
    if destination then actions.ConfirmClear(clearNow, not GPS.settings.confirmClear) end
end

-- A menu confirms the waypoint it was opened for, never a later replacement.
function actions.MenuClear()
    local selected = destination
    return function()
        if selected and destination == selected then actions.ConfirmClear(clearNow, true) end
    end
end

function GPS.ClearWaypoint(options)
    local id = callerId(options)
    if not id or (waitingNearest and waitingNearest.addonId ~= id) then return end
    if waitingNearest then actions.CancelNearest() end
    if destination and destination.addonId == id and actions.CanRequest() then
        actions.ConfirmClear(clearNow, true)
    end
end

function GPS.NearestLoaded()
    if target and target.step and target.feet and target.feet<=60 then
        target.stepLoaded = true
        return
    end
    if destination and destination.crossingUntil then
        local untilTime = destination.crossingUntil
        destination.crossingUntil = nil
        if GameData.Player.zone==destination.zone and GetGameTime()<=untilTime then return end
    end
    if destination and destination.hall and GameData.Player.zone == destination.zone then return end
    if target and target.fixedHall and target.door then return end
    if destination and destination.nearest then clearNow() end
end

-- A tunnel loading screen is part of the walk to the flight master.
-- LOADING_END may come before or just after the first position across it.
local function crossed(t,zone)
    if destination.nearest and t.step and t.step.dest==zone and not t.stepLoaded
        and t.feet and t.feet<=60 and GetGameTime then
        destination.crossingUntil=GetGameTime()+5
    end
end

local function startTracking(zone, previous, position)
    local t = target
    t.waiting, t.playerZone = nil, zone
    t.origin = origins[zone]
    t.elapsed, t.seconds, t.start, t.tried, t.retry, t.missed = 0, 0, -16384, 0, 0, 0
    -- Restore the arrow's full height after displaying a waiting plate.
    WindowSetDimensions(window, 150, (t.flights or t.tunnel or t.exit) and 156 or 136)
    applyArrow()
    RegisterEventHandler(events.PLAYER_POSITION_UPDATED, "Waystone.Move")
    if ((t.door and t.door.enterArea) or (t.flights and t.flights.portal)
        or (t.step and t.step.kind=="street")) and events.PLAYER_AREA_CHANGED then
        t.areaWatch = true
        RegisterEventHandler(events.PLAYER_AREA_CHANGED, "Waystone.AreaChanged")
    end
    if events.CAMPAIGN_CITY_UPDATED and (destination.cityService or (t.flights and citySite[zone])
        or (t.step and not t.tunnel)) then
        t.cityWatch = true
        RegisterEventHandler(events.CAMPAIGN_CITY_UPDATED, "Waystone.CityChanged")
    end
    -- Travel owns the menu listener while its timed checks are available.
    if t.flights and events.INTERACT_SHOW_FLIGHTMASTER and not (GPS.Travel and GetGameTime) then
        t.flightWatch = true
        RegisterEventHandler(events.INTERACT_SHOW_FLIGHTMASTER, "Waystone.FlightOpened")
    end
    WindowSetShowing(window, true)
    WindowSetShowing(arrow, false)
    LabelSetText(window .. "Distance", towstring("Move to locate"))
    if previous and previous.playerZone == zone and previous.x then
        t.z, t.heading = previous.z, previous.heading
        t.origin = previous.origin
    end
    if position and position.playerZone == zone and position.x then
        GPS.Move(position.x, position.y)
    else
        local pos = type(LibSurveyor) == "table" and LibSurveyor.PlayerLocation
        if type(pos) == "table" and pos.zoneId == zone and GameData.Player.zone == zone then
            GPS.Move(pos.worldX, pos.worldY)
        end
    end
end

local plate
local function showDestination()
    local d = destination
    if plate == "flight" or plate == "exit" then
        local area, name = GPS.ZoneName(d.zone), d.label or d.npcName
        local line = area
        if name and name ~= area then
            -- Reserve the end of the line for the zone on long custom labels.
            local limit = math.max(12, 39 - wstring.len(area))
            if wstring.len(name) > limit then name = wstring.sub(name, 1, limit-3) .. towstring("...") end
            line = name .. towstring(" (") .. area .. towstring(")")
        end
        LabelSetText(window .. "Destination", towstring("To ") .. line)
    else
        LabelSetText(window .. "Title", d.label or d.coords)
        if plate == "tunnel" then LabelSetText(window .. "Destination", towstring(d.mapPoint.tunnel.role)) end
    end
end

local function route(zone, previous, shortcut, request)
    local d = destination
    -- Start the arrow at the position that determined the nearest destination.
    local position = request and request.x and request or previous
    local step = type(shortcut) == "table" and shortcut
    local exit = step and step.entry or (hallCity[zone] == d.zone and hallRoutes[d.zone].exit)
    local fixedHall = d.preset == "F" and zone == d.hall and not onDeck(zone, position and position.x, position and position.y)
    local direct = not fixedHall and not shortcut and GPS.Connected(d.zone, zone)
    local flights
    if not direct and not exit then flights = departures(zone) end
    local tunnel = direct and d.mapPoint and d.mapPoint.tunnel
    local mode = exit and "exit" or flights and "flight" or tunnel and "tunnel" or nil
    if plate ~= mode then
        plate = mode
        WindowSetDimensions(window .. "Backing", plate and 322 or 232, plate and 68 or 48)
        WindowSetDimensions(window .. "Title", plate and 272 or 190, 22)
        WindowSetShowing(window .. "Destination", plate ~= nil)
        if flights then LabelSetText(window .. "Title", towstring("Flight master")) end
    end
    showDestination()
    if exit then
        LabelSetText(window .. "Title", towstring(step and step.kind~="exit" and exit[4] or "Guild hall exit"))
        local isTunnel = step and step.kind=="tunnel"
        local from = step and step.zone or zone
        local origin = origins[from]
        target = {zone=from, worldX=origin[1]+exit[1], worldY=origin[2]+exit[2], height=exit[3],
            npc=wstring.lower(towstring(exit[4])), door=not isTunnel and exit, tunnel=isTunnel and exit,
            objectName=exit.objectName and wstring.lower(towstring(exit.objectName)),
            exit=true, step=step, shortcut=shortcut}
    elseif direct then
        local door = d.mapPoint and d.mapPoint.hall
        local object = tunnel or door
        target = {zone=d.zone, worldX=d.worldX, worldY=d.worldY, height=d.height, npc=d.npc,
            chimed=d.chimed, mailbox=d.preset == "L", door=door, tunnel=tunnel,
            objectName=object and object.objectName and wstring.lower(towstring(object.objectName))}
    elseif flights then
        target = {flights=flights, shortcut=shortcut, fixedHall=fixedHall}
    else
        -- No usable departure: retain only the zone listener.
        target = {waiting=true, playerZone=zone}
        WindowSetShowing(arrow, false)
        WindowSetDimensions(window, 150, 48)
        applyArrow()
        LabelSetText(window .. "Distance", towstring("Waiting for ") .. GPS.ZoneName(d.zone))
        WindowSetShowing(window, true)
        if GPS.Travel then actions.TrackTravel(d, target) end
        return
    end
    startTracking(zone, previous, position)
    if shortcut == nil and GPS.Travel then actions.TrackTravel(d, target) end
end

-- Travel can switch legs without replacing the waypoint, pin or history.
function actions.GuideShortcut(shortcut)
    local t = target
    if not t or t.waiting or t.arrived then return t end
    stopTracking(t)
    route(t.playerZone, t, shortcut)
    actions.RefreshActive()
    return target
end

-- The two war rooms are areas within their capitals. The event argument
-- is an influence ID, so compare the current area with its localized name.
function GPS.AreaChanged()
    local t, area = target, GameData.Player.area
    if not t or not t.areaWatch or GameData.Player.zone ~= t.playerZone then return end
    if t.step then
        if t.step.kind=="street" or (t.door and inArea(t.zone,t.door.enterArea)) then
            stopTracking(t)
            route(t.playerZone,t)
            actions.RefreshActive()
        end
        return
    elseif t.flights then
        if t.x then
            t.positionZone = nil
            GPS.Move(t.x, t.y)
        end
        return
    end
    local name = area and area.name
    if not name or name == towstring("") then return end
    if name == destination.npcName or (GetZoneAreaName and name == GetZoneAreaName(t.zone, t.door.enterArea)) then
        clearNow()
    end
end

function GPS.CityChanged()
    local t = target
    if not t or not t.cityWatch then return end
    if destination.cityService and (destination.hall or destination.zone) == inactiveSite() then
        clearNow()
    elseif t.step or (t.flights and t.flights ~= departures(t.playerZone)) then
        -- An evacuation camp opened or closed. Keep the final destination.
        stopTracking(t)
        route(t.playerZone, t)
    end
end

-- Position and zone events can arrive in either order during a crossing.
function GPS.ZoneChanged(zone)
    local t = target
    if not t then return end
    zone = zone or GameData.Player.zone
    if zone == t.playerZone then return end
    crossed(t,zone)
    local point = destination.mapPoint
    if point then point.here = nil end
    if t.arrived or (destination.nearest and zone ~= destination.zone and not inRange("F", t.playerZone, zone))
        or (point and point.hall and point.hall.enterZone and point.hall.enterZone == zone)
        or (destination.cityService and (destination.hall or destination.zone) == inactiveSite()) then
        clearNow()
        return
    end
    if not t.waiting and not t.shortcut and inRange(t.flights and "F" or nil, t.playerZone, zone) then
        -- Crossing the map seam need not change the camera's origin.
        stopMarker(t)
        if GPS.settings.trail and actions.Trail then actions.Trail.Clear() end
        t.playerZone = zone
        t.retry, t.tried, t.missed, t.floor = 0, 0, 0, nil
        if GPS.Travel then actions.TrackTravel(destination, t) end
    else
        if not t.waiting then stopTracking(t) end
        route(zone)
    end
    actions.RefreshActive()
end

function GPS.Update(elapsed)
    local t = target
    if not t or not t.updating then return end
    if not WindowGetShowing(window) then clearNow(); return end
    if GameData.Player.zone ~= t.playerZone then GPS.ZoneChanged() end
    if target ~= t then return end
    elapsed = elapsed or SystemData.UpdateProcessed.Time
    if GPS.settings.trail and actions.Trail and not t.arrived then
        t.trailTime = (t.trailTime or 0) + elapsed
        if t.trailTime >= 0.1 then
            t.trailTime = 0
            actions.Trail.Draw(t, origins)
        end
    end
    t.elapsed = t.elapsed + elapsed
    if t.arrived then
        if t.elapsed >= 1.5 then clearNow() end
    elseif WorldToScreen and t.elapsed >= 1/30 then
        updateEta(t, t.elapsed)
        local heading, centerY = camera(t, t.elapsed)
        updateProximity(t, centerY)
        draw(t, heading)
        t.elapsed = 0
    end
    if t.near and type(WorldToScreen) == "function" then projectMarker(t, elapsed) end
end

-- The first position after using a tunnel can precede the zone event.
-- Crossings land on the other map. Warcamp tunnels land in the opposite
-- half of the same map.
local function atTunnelExit(t, x, y)
    local maps = region[t.zone]
    local exit = t.zone
    if maps and #maps == 2 then exit = maps[1] == t.zone and maps[2] or maps[1] end
    local o = origins[exit]
    x, y = x - o[1], y - o[2]
    if x < 0 or y < 0 or x >= 65536 or y >= 65536 then return false end
    return exit ~= t.zone or (y < 32768) ~= (t.tunnel[2] < 32768)
end

function GPS.Move(x, y)
    local t = target
    if not t or t.waiting or t.arrived or type(x) ~= "number" or type(y) ~= "number" or (x == 0 and y == 0) then return end
    if GameData.Player.zone ~= t.playerZone then
        GPS.ZoneChanged()
        t = target
        if not t or t.waiting or t.arrived then return end
    end
    if t.x == x and t.y == y and t.positionZone == t.playerZone then return end
    if staleCityPosition(t.playerZone,x,y) then return end
    -- An automatic crossing keeps the destination. A tunnel selected as the
    -- destination itself still clears after use.
    if (t.fixedHall and onDeck(t.playerZone,x,y))
        or (t.step and t.x and t.step.dest==t.playerZone and (x-t.step.tx)^2+(y-t.step.ty)^2 <= 1200^2
            and (t.step.kind=="portal" or t.tunnel)) then
        crossed(t,t.playerZone)
        stopTracking(t)
        t.x,t.y = x,y
        route(t.playerZone,t)
        actions.RefreshActive()
        return
    end
    if t.tunnel and not t.step and t.feet and t.feet <= 60 and atTunnelExit(t, x, y) then
        clearNow()
        return
    end
    t.positionZone = t.playerZone
    if t.flights then chooseDeparture(t, x, y) end
    t.x, t.y = x, y
    t.sceneX, t.sceneY = x - t.origin[1], y - t.origin[2]
    local dx, dy = t.worldX - x, t.worldY - y
    local distance = math.sqrt(dx*dx + dy*dy) / 12
    if destination.mapPoint and destination.mapPoint.here then
        if distance <= 5 then
            if not t.placed then
                LabelSetText(window .. "Distance", towstring("Waypoint placed"))
                t.placed = true
            end
            return
        end
        destination.mapPoint.here = nil
    end
    if distance <= 5 and t.playerZone == t.zone and not t.npc then
        t.arrived, t.elapsed = true, 0
        if GPS.settings.trail and actions.Trail then actions.Trail.Clear() end
        WindowSetShowing(arrow, false)
        LabelSetText(window .. "Distance", towstring("Arrived"))
    else
        t.feet = math.floor(distance + 0.5)
        t.bearing = math.deg(math.atan2(dx, -dy))
        t.direction = directions[math.floor((t.bearing + 22.5)/45) % 8 + 1]
        if not t.sample then
            t.sample = t.feet
            if type(WorldToScreen) == "function" then t.heading = camera(t, 0) end
        end
        if t.near and t.feet > 120 then stopMarker(t) end
        if not WorldToScreen and t.npc then updateProximity(t) end
        draw(t, t.heading)
    end
    if not t.updating then updateListener(t) end
end

local function cleanLabel(label)
    if type(label) == "string" or type(label) == "wstring" then
        local clean = towstring((wstring.gsub(towstring(label), towstring("%s+"), towstring(" "))))
        local _, _, trimmed = wstring.find(clean, towstring("^%s*(%S.-)%s*$"))
        return trimmed
    end
end

local function labelActive(label)
    if not destination then return false end
    if destination.label == label then return true end
    destination.label = label
    local last = GPS.settings.history[1]
    if last and not destination.automatic then
        last.label = destination.label
        actions.HistoryChanged()
    end
    showDestination()
    actions.RefreshActive()
    return true
end

function actions.LabelActive(label)
    return labelActive(cleanLabel(label))
end

function GPS.SetLabel(label, options)
    local id = callerId(options)
    if not id or not actions.RenamePending then return false end
    if label ~= nil and type(label) ~= "string" and type(label) ~= "wstring" then return false end
    label = cleanLabel(label)
    if waitingNearest and waitingNearest.addonId == id then
        waitingNearest.title = label or false
        return true
    end
    if actions.RenamePending(label, nil, id) then return true end
    if not destination or destination.addonId ~= id then return false end
    return labelActive(label)
end

local function finite(value)
    return type(value) == "number" and math.abs(value) < math.huge
end

function GPS.MapCoordinates(zone, x, y)
    if not (finite(x) and finite(y)) then return nil end
    local origin = origins[zone]
    if origin and origin[3] then return x + origin[1] - origin[3], y + origin[2] - origin[4] end
    return x, y
end

local mapListening, pendingClick, canUsePreset

-- Validate before changing the route or opening a dialog.
function actions.ValidatePoint(zone, x, y, label, height, mapPoint, npc)
    local origin = origins[zone]
    if not origin then
        return false, "Waystone doesn't support this zone."
    end
    local limit = origin[3] and not mapPoint and 44064 or 65536
    if not (type(x) == "number" and type(y) == "number" and x >= 0 and x <= limit and y >= 0 and y <= limit) then
        return false, "That point is outside the zone map."
    end
    if label ~= nil and type(label) ~= "string" and type(label) ~= "wstring" then
        return false, "Expected a waypoint name or nil."
    end
    local npcName
    if npc or height ~= nil then
        if height ~= nil and (type(height) ~= "number" or not (height >= 0 and height <= 65535)) then
            return false, "Enter a height from 0 to 65535."
        end
        if label then
            local _, _, name = wstring.find(towstring(label), towstring("^%s*(%S.-)%s*$"))
            npcName = name
        end
        if not npcName then return false, "Enter the NPC's name." end
    end
    return true, npcName
end

local function activate(d, request)
    if request.playerZone and request.playerZone ~= GameData.Player.zone then
        return false, "Your zone changed. Choose a new location."
    end
    if d.preset then
        local valid, reason = canUsePreset(d.preset, d.zone, request.spawn)
        if not valid then return false, reason end
    end
    if not ensureWindow(window) then return false, "Could not show the waypoint arrow." end
    if request.close then GPS.Panel.Close() end
    local previous = target
    releaseWaypoint(true)
    destination = d
    RegisterEventHandler(events.PLAYER_ZONE_CHANGED, "Waystone.ZoneChanged")
    if d.nearest and events.LOADING_END then RegisterEventHandler(events.LOADING_END, "Waystone.NearestLoaded") end
    route(GameData.Player.zone, previous, nil, request)
    actions.RefreshActive()
    if d.mapPoint and mapListening and DoesWindowExist(mapDisplay) then GPS.MapPointsLoaded(mapDisplay) end
    if actions.Links and not d.automatic then actions.Links.Remember(d) end
    return true
end

-- Compare the final waypoint, including its label and tracking behaviour.
-- Links serialize the full grid to three decimal places.
local function alreadyFollowing(d)
    local old = destination
    return old and old.zone == d.zone and old.preset == d.preset and old.creatureId == d.creatureId
        and (old.mapPoint ~= nil) == (d.mapPoint ~= nil)
        and old.pinId == d.pinId and old.nearest == d.nearest and old.height == d.height
        and old.flightZone == d.flightZone
        and old.npc == d.npc and (old.label or old.npcName) == (d.label or d.npcName)
        and math.abs(old.mapX-d.mapX) < 0.001 and math.abs(old.mapY-d.mapY) < 0.001
end

local emptyOptions = {}
local function addonRequest(options)
    local id = callerId(options)
    if id then return {addonId=id}, options or emptyOptions end
    return nil, emptyOptions
end

local function requestError(request)
    if not GPS.settings or not actions.ConfirmWaypoint then return "Waystone is not ready." end
    if not request then return "Invalid Waystone options." end
    if not request.addonId then return end
    if not actions.CanRequest() then return "Finish the open Waystone request first." end
    if waitingNearest and waitingNearest.addonId ~= "Addon" and waitingNearest.addonId ~= request.addonId then
        return "Another addon is waiting for your position."
    end
end

local function setWaypoint(zone, x, y, label, height, mapPoint, npc, request)
    local reason = requestError(request)
    if reason then return false, reason end
    local valid, npcName = actions.ValidatePoint(zone, x, y, label, height, mapPoint, npc)
    if not valid then return false, npcName end
    local origin = origins[zone]

    -- The stock map projects into the full scene grid, even in cropped
    -- cities. Keep stored coordinates relative to the same origin as /way.
    if mapPoint then x, y = GPS.MapCoordinates(zone, x, y) end
    if request.saved and npcName then label = request.saved.label end
    if request.title ~= nil then label = request.title end
    local d = {
        zone = zone, mapPoint = mapPoint, label = cleanLabel(label), preset = request.preset,
        creatureId = request.spawn and request.spawn.id, pinId = request.pinId,
        source = request.source or "Addon", addonId = request.addonId, nearest = request.nearest,
        flightZone = request.flightZone,
        cityService = mapPoint and mapPoint.cityService,
        worldX = x + (origin[3] or origin[1]), worldY = y + (origin[4] or origin[2]),
        mapX = x, mapY = y, height = height, npcName = npcName, npc = npcName and wstring.lower(npcName),
        hall = request.spawn and request.spawn.hall,
        coords = towstring(string.format("%.3f, %.3f", x/1000, y/1000)),
    }
    if alreadyFollowing(d) then return false, "You're already following this waypoint." end
    -- Only a direct addon call can refresh an unclaimed or matching route.
    d.automatic = d.addonId ~= nil and (not destination or destination.addonId == "Addon"
        or destination.addonId == d.addonId)
    local oldX, oldY = target and target.x, target and target.y
    return actions.ConfirmWaypoint(d, function()
        -- Keep the selected destination, but use newer movement if the
        -- player walked while the Nearest prompt was open.
        if request.x and target and (oldX ~= target.x or oldY ~= target.y) then
            request.x, request.y = target.x, target.y
        end
        return activate(d, request)
    end, request.chatLink)
end

function actions.SetWaypoint(zone, x, y, label, height, npc, request)
    return setWaypoint(zone, x, y, label, height, nil, npc, request)
end

function actions.SetMapPoint(zone, x, y, label, here, request)
    return setWaypoint(zone, x, y, label, nil, {x=x, y=y, here=here}, nil, request)
end

-- NPC spawns use the full zone grid, including the cropped parts of cities.
function actions.SetSpawn(zone, x, y, name, height, request)
    return setWaypoint(zone, x, y, name, height, {x=x, y=y}, true, request)
end

function GPS.SetWaypoint(zone, x, y, options)
    local request, opts = addonRequest(options)
    if opts.npc ~= nil and type(opts.npc) ~= "boolean" then return false, "Expected true, false or nil for npc." end
    return actions.SetWaypoint(zone, x, y, opts.label, opts.height, opts.npc, request)
end

function GPS.SetMapPoint(zone, x, y, options)
    local request, opts = addonRequest(options)
    return actions.SetMapPoint(zone, x, y, opts.label, nil, request)
end

function GPS.SetSpawn(zone, x, y, name, options)
    local request, opts = addonRequest(options)
    return actions.SetSpawn(zone, x, y, name, opts.height, request)
end

-- Consult the Tome on demand. A recurring event can return under a new ID.
local function liveTitles()
    if not GetLiveEventList then return end
    local ok, entries = pcall(GetLiveEventList)
    if not ok or type(entries) ~= "table" then return end
    local titles = {}
    for _, event in ipairs(entries) do
        if type(event) == "table" and event.id and not event.ended then
            local title = event.title
            if (not title or title == towstring("")) and GetLiveEventData then
                local found, data = pcall(GetLiveEventData, event.id)
                if found and type(data) == "table" and not data.ended then title = data.title end
            end
            if title then titles[string.lower(tostring(title))] = true end
        end
    end
    return titles
end

-- Rear zones can still have keep owners. Check the front as well as
-- ownership. Tiers two and three split a single battle across two maps.
local function activeFront(zone)
    if not GetCampaignZoneData or not GetCampaignPairingData then return false end
    local area = GetCampaignZoneData(zone)
    if not area or area.isLocked ~= false or not area.pairingId then return false end
    local pair = GetCampaignPairingData(area.pairingId)
    if not pair or pair.isLocked then return false end
    if pair.contestedZone == zone then return true end
    if area.tierId == 2 or area.tierId == 3 then
        if GPS.Connected(pair.contestedZone, zone) then return true end
        -- Some clients report only the T4 front in the pairing data.
        for _, id in ipairs(region[zone] or {}) do
            if DoesWindowExist("SoR_" .. id) then return true end
        end
    end
    return false
end

local function friendlyKeep(id)
    local keep = GetKeepData and GetKeepData(id)
    return keep and keep.realmOwner == tonumber(GameData.Player.realm)
end

local function filterSpawns(zone, spawns, blocked, titles, firstOnly)
    local matches, owners
    for _, spawn in ipairs(spawns) do
        local show = zone ~= blocked or spawn.role == "Fortress"
        if show and spawn.hall then
            show = spawn.hall ~= blocked and guildAccess()
        elseif show and titles then
            show = titles[string.lower(spawn.role)]
        elseif show and spawn.keep then
            -- Only active fronts need a keep lookup table.
            if owners == nil then owners = activeFront(zone) and {} or false end
            if owners and owners[spawn.keep] == nil then
                owners[spawn.keep] = friendlyKeep(spawn.keep) or false
            end
            show = owners and owners[spawn.keep]
        end
        if show then
            matches = matches or {}
            matches[#matches+1] = spawn
            if firstOnly then break end
        end
    end
    return matches
end

-- Link resolution also needs entries hidden from the current service list.
function actions.Catalogue(kind)
    local service = kind == "F" and GPS.FlightMasters or kind == "M" and GPS.Merchants
        or GPS.Services and GPS.Services[kind]
    return service and service[tonumber(GameData.Player.realm)]
end

function actions.ServiceLocations(kind, firstOnly, fromZone)
    local locations = actions.Catalogue(kind)
    if not locations then return end
    local blocked = (locations[162] or locations[161] or locations[110] or locations[104]
        or locations[178] or locations[198]) and inactiveSite()
    local dynamic = kind == "Y" or kind == "K" or kind == "C" or kind == "D"
    local flights = kind == "F"
    local hasGuildNPCs = flights or kind == "Q" or kind == "Z"
    if not fromZone and not dynamic and not hasGuildNPCs and not locations[blocked] then return locations end
    local titles = kind == "Y" and liveTitles()
    if kind == "Y" and not titles then return end
    -- Share unchanged lists. Only check guild access on maps with hall NPCs.
    local guildZones = fromZone and not flights and routes.GuildZones and routes.GuildZones(fromZone,blocked)
    local active
    for zone, spawns in pairs(locations) do
        local available = spawns
        if fromZone and fromZone~=garden and zonePriority(kind, fromZone, zone, guildZones) == distant then
            available = nil
        elseif dynamic or zone == blocked or (hasGuildNPCs and (hallCity[zone] or hallRoutes[zone])) then
            available = filterSpawns(zone, spawns, blocked, titles, firstOnly)
        end
        if available then
            active = active or {}
            active[zone] = available
            if firstOnly then return active end
        end
    end
    return active
end

canUsePreset = function(kind, zone, spawn)
    if spawn.hall and not guildAccess() then
        return false, "This guild hall is unavailable."
    end
    local site = spawn.hall or zone
    local cityService = citySite[site] and spawn.role ~= "Fortress"
    if cityService and site == inactiveSite() then
        return false, "Reopen the list to find the current location."
    end
    if spawn.keep and not (activeFront(zone) and friendlyKeep(spawn.keep)) then
        return false, "Choose an active keep your side holds."
    end
    if kind == "Y" then
        local titles = liveTitles()
        if not titles or not titles[string.lower(spawn.role)] then
            return false, "The Tome doesn't list this event as active."
        end
    end
    return true, cityService
end

function actions.SetPreset(kind, zone, spawn, request)
    local valid, cityService
    if spawn then valid, cityService = canUsePreset(kind, zone, spawn) end
    if not valid then
        -- A shared or saved entry can outlive its catalogue or event.
        local saved = request and request.saved
        if saved and not (spawn and spawn.hall) then
            return actions.SetMapPoint(zone, saved.x, saved.y, saved.label or saved.name, nil, request)
        end
        return false, cityService or "This location is unavailable."
    end
    local point = {x=spawn[1], y=spawn[2], cityService=cityService}
    if kind == "W" then point.hall = spawn end
    if kind == "X" then point.tunnel = spawn end
    request = request or {source="Waystone"}
    request.preset, request.spawn = kind, spawn
    return setWaypoint(zone, point.x, point.y, spawn[4], spawn[3], point, true, request)
end

function GPS.Share()
    if not destination then
        TextLogAddEntry("Chat", 0, towstring("Set a waypoint first."))
        return false
    end
    return actions.Links and actions.Links.Insert(destination) or false
end

local function playerPosition(zone, x, y)
    if not x then
        local pos = LibSurveyor and LibSurveyor.PlayerLocation
        if target and target.positionZone == zone and target.playerZone == zone and target.x then
            x, y = target.x, target.y
        elseif pos and pos.zoneId == zone and pos.worldX and pos.worldY
            and not staleCityPosition(zone,pos.worldX,pos.worldY) then
            x, y = pos.worldX, pos.worldY
        end
    end
    if x and y and (x ~= 0 or y ~= 0) then return x, y end
end

-- Travel advice uses the same departure and landing as the arrow.
function actions.TravelFlight(offers, halls, opened)
    local zone = GameData.Player.zone
    local x, y = playerPosition(zone)
    local paths = x and routes.From and routes.From(zone,x,y,halls)
    local flight = target and target.flight
    -- The Travel tab always lists a departure. The arrow needs one only
    -- when a flight can be part of the route.
    local landing
    if destination and (destination.flightZone or destination.zone ~= zone) then
        landing = landingZone(offers, GPS.Connected(zone, destination.zone))
    end
    if not flight and x and (opened or (landing and destination.preset ~= "F")) then
        local choices = departures(zone)
        if choices then flight = nearest(choices, x, y, zone, false, paths) end
    end
    return flight, landing, x, y, paths
end

-- A missing position can be retried on the next movement event.
function actions.ShareLocation(x, y)
    local zone = GameData.Player.zone
    local o = origins[zone]
    if not o then
        TextLogAddEntry("Chat", 0, towstring("Waystone doesn't support this zone."))
        return false
    end
    if not actions.Links or not actions.Links.Ready() then return false end
    x, y = playerPosition(zone, x, y)
    if x then return actions.Links.InsertPosition(zone, x-o[1], y-o[2]) end
end

local function nearestError(x, y, request)
    local reason = requestError(request)
    if reason then return reason end
    if (x ~= nil or y ~= nil) and not (finite(x) and finite(y)) then
        return "Invalid player coordinates."
    end
end

function actions.SetNearestFlight(x, y, request)
    local reason = nearestError(x, y, request)
    if reason then return false, reason end
    local zone = GameData.Player.zone
    local list = departures(zone)
    if not list then return false, "No friendly flight master in this region." end
    x, y = playerPosition(zone, x, y)
    if not x then return false end
    local flight = nearest(list, x, y, zone, false, routes.From and routes.From(zone,x,y))
    request.nearest, request.playerZone, request.x, request.y = true, zone, x, y
    return actions.SetPreset("F", flight.zone, flight.spawn, request)
end

-- All flights share the approach to the departure. Compare the walk from
-- each public landing. Only the Garden also has free portals to compare.
local function flightChoice(matches,zone,x,y)
    if not matches[1] or matches[1].kind=="X" then return false end
    local list = departures(zone)
    if not list then return false end
    local flights = GPS.FlightMasters[tonumber(GameData.Player.realm)]
    local offers = GetFlightMasterData and GetFlightMasterData()
    local available
    if offers and #offers>0 then
        available = {}
        for _,offer in ipairs(offers) do
            if canFly(offer) then available[offer.zoneNum]=true end
        end
    end
    local approach,paths = 0,nil
    if zone==garden then
        x,y = playerPosition(zone,x,y)
        local fm = list[1]
        if not x then x,y=fm.worldX,fm.worldY end
        approach = math.sqrt((x-fm.worldX)^2+(y-fm.worldY)^2)/12 + 340
        paths = routes.From and routes.From(zone,x,y)
    end
    local blocked = inactiveSite()
    local best,cost,via
    for _,entry in ipairs(matches) do
        local id,s = entry.id,entry.spawn
        local landing = hallCity[id] or id
        local site = flights[landing] and flights[landing][1]
        if site and landing~=blocked and not fortExit[id] and not GPS.Connected(zone,id)
            and (id~=zandri or (zone==garden and entry.kind=="M")) then
            local total,step = math.huge,nil
            if not site.hall and (not available or available[landing]) then
                if id==landing then
                    total = approach + walk(site,s)/12
                elseif s.hall and zone~=garden then
                    -- The hall interior and its capital have different map grids.
                    local gate = GPS.Services.W[tonumber(GameData.Player.realm)][landing][1]
                    total = (walk(site,gate) + walk(hallRoutes[landing].arrival,s))/12
                end
            end
            if paths and (hallCity[id] or hallRoutes[id]) then
                local o=origins[id]
                total,step=routes.Best(paths,id,o[1]+s[1],o[2]+s[2],total)
            end
            if total < (cost or math.huge) then best,cost,via=entry,total,step end
        end
    end
    if best then return true,hallCity[best.id] or best.id,nil,best,via end
    return false
end

-- Use the same filtered matches for the button, the route hint and the click.
-- A preferred zone restricts the distance comparison to that map.
function actions.NearestOptions(matches, zone, x, y)
    if zone==garden then
        for _,entry in ipairs(matches) do
            if entry.id==garden then return true,garden end
        end
        return flightChoice(matches,zone,x,y)
    end
    local best, preferred = distant
    local guildZones = routes.GuildZones and routes.GuildZones(zone)
    for _, entry in ipairs(matches) do
        local rank = zonePriority(entry.kind, zone, entry.id, guildZones)
        if rank == currentMap or rank == connected then
            if not trainer[entry.kind] then return true, nil, guildZones end
            if rank == currentMap then return true, zone end
            if rank < best then best, preferred = rank, nil end
        elseif rank < best and departures(zone) then
            best, preferred = rank, entry.id
        end
    end
    if best < distant then return true, preferred, guildZones end
    return flightChoice(matches,zone,x,y)
end

function actions.SetNearestPreset(matches, x, y, request)
    local zone = GameData.Player.zone
    local available, preferred, guildZones, remote = actions.NearestOptions(matches, zone, x, y)
    if not available then return false, "No route to a matching location." end
    x, y = playerPosition(zone, x, y)
    if not x then return false end
    request = request or {source="Waystone"}
    request.playerZone, request.x, request.y = zone, x, y
    if remote then return actions.SetPreset(remote.kind,remote.id,remote.spawn,request) end
    local fromX, fromY = x, y
    if preferred and preferred ~= zone then
        -- Compare the walk from the destination flight master, never
        -- coordinates from two unrelated regions.
        local arrivals = departures(preferred)
        if not arrivals then return false, "No friendly flight master at the destination." end
        fromX, fromY = arrivals[1].worldX, arrivals[1].worldY
    end
    local paths
    if routes.From and (not preferred or preferred==zone) then paths=routes.From(zone,x,y) end
    local best, distance
    for _, entry in ipairs(matches) do
        if entry.id == preferred or (not preferred and inRange(entry.kind, zone, entry.id, guildZones)) then
            local o, s = origins[entry.id], entry.spawn
            local dx, dy = o[1]+s[1]-fromX, o[2]+s[2]-fromY
            local cost = (preferred or GPS.Connected(zone,entry.id)) and math.sqrt(dx*dx+dy*dy)/12 or math.huge
            if paths and entry.kind~="X" then cost=routes.Best(paths,entry.id,o[1]+s[1],o[2]+s[2],cost) end
            if cost < (distance or math.huge) then best, distance = entry, cost end
        end
    end
    if not best then return false, "No matching locations in this region." end
    return actions.SetPreset(best.kind, best.id, best.spawn, request)
end

actions.serviceNames = {
    F="flight master", M="seller", C="career trainer", R="renown trainer", T="craft trainer",
    B="personal banker", V="guild vault", O="guild registrar", S="name registrar", U="auctioneer", L="mailbox", A="craft supplier",
    H="barber surgeon", Q="quartermaster", J="talisman merchant", D="siege weapon merchant", K="upgrade merchant",
    Z="mount vendor", I="rally master", X="skaven tunnel", W="guild hall", E="weekly herald", Y="seasonal herald",
}

function actions.MountRank()
    local level = GameData.Player.level or 0
    if level >= 38 then return 38 end
    if level >= 16 then return 16 end
end

local function resolveNearest(request, x, y)
    if request.kind == "F" then return actions.SetNearestFlight(x, y, request) end
    local reason = nearestError(x, y, request)
    if reason then return false, reason end
    -- Use the picker's routing rules without building display or search text.
    local kind, matches, here = request.kind, {}, GameData.Player.zone
    local rank = kind == "Z" and actions.MountRank()
    if kind == "Z" and not rank then return false, "These mounts require career rank 16 or higher." end
    -- A local rank 16 seller must not rule out a flight for a rank 38 mount.
    local locations = actions.ServiceLocations(kind, false, not rank and here)
    -- Avoid looking up distant keeps and events when a nearby service exists.
    if not locations and here~=garden and kind~="X" and departures(here) then
        locations = actions.ServiceLocations(kind)
    end
    for zone, spawns in pairs(locations or {}) do
        for _, spawn in ipairs(spawns) do
            if not spawn.hidden and (not rank or spawn.mountRank == rank) then
                matches[#matches+1] = {id=zone, kind=kind, spawn=spawn}
            end
        end
    end
    return actions.SetNearestPreset(matches, x, y, request)
end

-- Wait only for a valid request with no position. Resolve the service again
-- on movement because availability may have changed since the caller asked.
local function requestNearest(kind, options)
    local request, opts = addonRequest(options)
    if not request then return false, "Invalid Waystone options." end
    if kind == "F" and opts.flightZone ~= nil then
        local id = opts.flightZone
        if not finite(id) or id <= 0 or id % 1 ~= 0 then return false, "Invalid flight zone." end
        request.flightZone = id
    end
    request.kind = kind
    local ok, reason = resolveNearest(request, opts.worldX, opts.worldY)
    if ok or reason then return ok, reason end
    if not waitingNearest then
        RegisterEventHandler(events.PLAYER_POSITION_UPDATED, "Waystone.NearestPosition")
        RegisterEventHandler(events.PLAYER_ZONE_CHANGED, "Waystone.NearestZoneChanged")
    end
    request.playerZone = GameData.Player.zone
    waitingNearest = request
    return true
end

function GPS.NearestZoneChanged(zone)
    if waitingNearest and waitingNearest.playerZone ~= (zone or GameData.Player.zone) then actions.CancelNearest() end
end

function GPS.NearestPosition(x, y)
    local request = waitingNearest
    if not request or not finite(x) or not finite(y) or (x == 0 and y == 0) then return end
    actions.CancelNearest()
    if request.playerZone == GameData.Player.zone then resolveNearest(request, x, y) end
end

function GPS.SetNearestFlight(options)
    return requestNearest("F", options)
end

function GPS.SetNearestService(name, options)
    if type(name) == "string" or type(name) == "wstring" then
        name = string.lower(tostring(name)):match("^%s*(.-)%s*$")
        for _, category in ipairs(GPS.Categories or {}) do
            if actions.serviceNames[category[1]] == name then return requestNearest(category[1], options) end
        end
    end
    return false, "Unknown Waystone service."
end

local mapHint = mapPin .. "Hint"
local pinLabel
function GPS.HideMapLabel()
    if not pinLabel then return end
    pinLabel = nil
    WindowSetShowing(mapHint, false)
end

-- The pin only updates while visible. Leave all mouse input and the
-- shared tooltip to the map, including when a point is under the pin.
function GPS.UpdateMapPin()
    local over, mouse = SystemData.MouseOverWindow, SystemData.MousePosition
    if not destination or not destination.mapPoint or not over or over.name ~= mapDisplay
        or EA_Window_WorldMap.currentMap ~= destination.zone then return GPS.HideMapLabel() end
    local left, top = WindowGetScreenPosition(mapPin)
    if mouse.x < left or mouse.y < top then return GPS.HideMapLabel() end
    local scale = WindowGetScale(mapPin)
    if mouse.x >= left + 34*scale or mouse.y >= top + 34*scale then return GPS.HideMapLabel() end

    local text = destination.label or destination.coords
    if text == pinLabel then return end
    pinLabel = text
    LabelSetText(mapHint .. "Text", text)
    local width = LabelGetTextDimensions(mapHint .. "Text") or 0
    width = math.min(360, width > 0 and width or 360) + 24
    WindowSetDimensions(mapHint, width, 34)
    -- The map may be scaled independently. Clamp in the pin's UI units.
    local x, y = WindowGetScreenPosition(mapDisplay)
    local mapWidth = WindowGetDimensions(mapDisplay) * WindowGetScale(mapDisplay) / scale
    local center = (left-x)/scale + 17
    local offset = math.max(width/2-center, math.min(0, mapWidth-center-width/2))
    local below = top-y < 38*scale
    WindowClearAnchors(mapHint)
    WindowAddAnchor(mapHint, below and "bottom" or "top", mapPin, below and "top" or "bottom", offset, below and 4 or -4)
    WindowSetShowing(mapHint, true)
end

-- Project the final pin on the viewed map even during an intermediate leg.
function GPS.MapPointsLoaded(display)
    local point = destination and destination.mapPoint
    if display ~= mapDisplay or not point then return end
    local map = EA_Window_WorldMap
    local x, y
    if map.currentLevel == GameDefs.MapLevel.ZONE_MAP and map.currentMap == destination.zone then
        x, y = MapGetPointForCoordinates(display, point.x, point.y)
    end
    if not x or not y then
        if DoesWindowExist(mapPin) then WindowSetShowing(mapPin, false) end
        return
    end
    if not DoesWindowExist(mapPin) then CreateWindowFromTemplate(mapPin, "WaystoneMapPinTemplate", display) end
    if not DoesWindowExist(mapPin) then return end
    WindowClearAnchors(mapPin)
    WindowAddAnchor(mapPin, "topleft", display, "bottom", x, y+1)
    WindowSetShowing(mapPin, true)
end

local function cancelMapClick()
    if not pendingClick then return end
    UnregisterEventHandler(events.UPDATE_PROCESSED, "Waystone.OpenMapMenu")
    pendingClick = nil
end

local function displayedZone()
    local map = EA_Window_WorldMap
    if map and map.currentLevel == GameDefs.MapLevel.ZONE_MAP and WindowGetShowing("EA_Window_WorldMap") then
        return map.currentMap
    end
end

local function mapPointName(zone)
    local display = EA_Window_WorldMapZoneViewMapDisplay
    local points = display and display.MouseoverPoints
    if not points or not GetMapPointData then return end
    local types = SystemData.MapPips
    for _, index in ipairs(points) do
        local p = GetMapPointData(mapDisplay, index)
        if p and (not p.zone or p.zone == 0 or p.zone == zone) then
            local label = p.name
            if types and p.pointType and p.id then
                if p.pointType == types.QUEST_AREA and DataUtils and DataUtils.GetQuestData then
                    local quest = DataUtils.GetQuestData(p.id)
                    label = quest and quest.name or label
                elseif p.pointType == types.LIVE_EVENT_WAYPOINT and GetLiveEventData then
                    local event = GetLiveEventData(p.id)
                    label = event and event.title or label
                end
            end
            if type(label) == "string" or type(label) == "wstring" then
                local name = cleanLabel((wstring.gsub(towstring(label), towstring("%^.*$"), towstring(""))))
                if name then return name end
            end
        end
    end
end

function GPS.MapRightClick()
    cancelMapClick()
    if not SystemData.MouseOverWindow or SystemData.MouseOverWindow.name ~= mapDisplay then return end
    local zone = displayedZone()
    if not origins[zone] then return end
    local scale = WindowGetScale(mapDisplay)
    if not scale or scale <= 0 then return end
    local left, top = WindowGetScreenPosition(mapDisplay)
    local width, height = WindowGetDimensions(mapDisplay)
    local mouse = SystemData.MousePosition
    local x, y = (mouse.x-left)/scale, (mouse.y-top)/scale
    if x < 0 or y < 0 or x >= width or y >= height then return end
    x, y = MapGetCoordinatesForPoint(mapDisplay, x, y)
    if not x or not y then return end
    -- Let the other right-click handlers finish first. Their order varies.
    pendingClick = {zone=zone, x=x, y=y, label=mapPointName(zone)}
    RegisterEventHandler(events.UPDATE_PROCESSED, "Waystone.OpenMapMenu")
end

function GPS.OpenMapMenu()
    local point = pendingClick
    cancelMapClick()
    if not point or displayedZone() ~= point.zone then return end
    local menu = EA_Window_ContextMenu
    if WindowGetShowing("EA_Window_ContextMenu1") and menu.activeWindow ~= "WaystoneMap" then
        local owner = menu.activeWindow
        if owner ~= "WARCommander_contextMenu" and owner ~= "PigeonMap_contextMenu" and owner ~= mapDisplay then return end
        menu.AddMenuDivider()
    else
        menu.CreateContextMenu("WaystoneMap")
    end
    menu.AddMenuItem(towstring("Set Waystone waypoint"), function()
        local ok, reason = actions.SetMapPoint(point.zone, point.x, point.y, point.label, nil, {source="Map"})
        if not ok then TextLogAddEntry("Chat", 0, towstring(reason)) end
    end, false, true)
    menu.Finalize()
end

-- Sightings use calibrated chat offsets. Map clicks already carry map coordinates.
local callerReports = {
    target=true, targetgroup=true, targetwb=true, killtarget=true, position=true, ress=true,
}

function navigator.isWaypoint(id)
    return MMNavigator == navigator and navigator.isWPEnabled and destination ~= nil
        and destination.pinId ~= nil and destination.pinId == id
end

function navigator.AddAsWaypoint(pin)
    if MMNavigator ~= navigator or not navigator.isWPEnabled or type(pin) ~= "table"
        or type(pin.id) ~= "number" or pin.id <= 0 or pin.id % 1 ~= 0 then return false end
    local origin = origins[pin.zoneId]
    if not origin then return false end
    local x, y = pin.zoneX, pin.zoneY
    if (pin.pinType == "WARCommander" and callerReports[pin.subType]) or (x == nil and y == nil) then
        if type(pin.worldX) ~= "number" or type(pin.worldY) ~= "number" then return false end
        x, y = pin.worldX - (origin[3] or origin[1]), pin.worldY - (origin[4] or origin[2])
    end
    local pending, area, px, py = actions.PendingPin()
    if pending == pin.id then
        if area == pin.zoneId and px == x and py == y then
            return actions.RenamePending(cleanLabel(pin.label), pin.id, "Addon")
        end
        GPS.Panel.CancelConfirm()
    end
    if navigator.isWaypoint(pin.id) and destination.zone == pin.zoneId and destination.mapX == x and destination.mapY == y then
        return actions.LabelActive(pin.label)
    end
    return actions.SetWaypoint(pin.zoneId, x, y, pin.label, nil, nil, {pinId=pin.id, addonId="Addon"})
end

function navigator.OnWaypointPinEdit(pin)
    if type(pin) ~= "table" or not pin.id then return false end
    if not navigator.isWaypoint(pin.id) and actions.PendingPin() ~= pin.id then return false end
    return navigator.AddAsWaypoint(pin)
end

function navigator.RemoveAsWaypoint(pin)
    if type(pin) ~= "table" or not pin.id then return false end
    local pending = actions.PendingPin() == pin.id
    if pending then GPS.Panel.CancelConfirm() end
    if navigator.isWaypoint(pin.id) then
        GPS.ClearWaypoint()
        return true
    end
    return pending
end

navigator.OnWaypointPinDelete = navigator.RemoveAsWaypoint

-- Leave ordinary map clicks to the caller.
function navigator.DoClickMap()
    return false
end

-- Interpret the pair together, including points close to a map edge.
function actions.InputCoordinates(x, y)
    if x <= 65.536 and y <= 65.536 then return x*1000, y*1000 end
    if x%1 == 0 and y%1 == 0 then return x, y end
    return nil, "Enter a pair like 37 63 or 37000 63000."
end

local function command(args)
    -- A final space also matches the separator before an omitted name.
    args = towstring(args or "") .. towstring(" ")
    if wstring.find(args, towstring("^%s*$")) then GPS.Panel.Toggle(); return end
    local lower = wstring.lower(args)
    if wstring.find(lower, towstring("^%s*share%s*$")) then GPS.Share(); return end
    if wstring.find(lower, towstring("^%s*history%s*$")) then GPS.Panel.History(); return end
    if wstring.find(lower, towstring("^%s*settings%s*$")) then GPS.Panel.Open(true); return end
    if wstring.find(lower, towstring("^%s*clear%s*$")) then actions.ClearWaypoint(); return end
    local tag, _, name = wstring.find(args, towstring("^%s*[Tt][Aa][Gg]%s+(.*)$"))
    if tag then
        if not actions.LabelActive(name) then TextLogAddEntry("Chat", 0, towstring("Set a waypoint first.")) end
        return
    end
    local _, _, x, y, z, label = wstring.find(args,
        towstring("^%s*[Nn][Pp][Cc]%s+(%d+%.?%d*)%s+(%d+%.?%d*)%s+(%d+)%s+(%S.*)$"))
    if not x then
        _, _, x, y, label = wstring.find(args, towstring("^%s*[Nn][Pp][Cc]%s+(%d+%.?%d*)%s+(%d+%.?%d*)%s+(%S.*)$"))
    end
    local npc = x ~= nil
    if not x then
        _, _, x, y, label = wstring.find(args, towstring("^%s*(%d+%.?%d*)%s*,%s*(%d+%.?%d*)%s+(.*)$"))
    end
    if not x then
        _, _, x, y, label = wstring.find(args, towstring("^%s*(%d+%.?%d*)%s+(%d+%.?%d*)%s+(.*)$"))
    end
    if not x then
        TextLogAddEntry("Chat", 0, towstring("/way  |  /way 32.5 18 Rally  |  /way tag New name  |  /way share  |  /way clear"))
        TextLogAddEntry("Chat", 0, towstring("/way npc X Y [height] Name  |  /way history  |  /way settings"))
        return
    end
    x, y = actions.InputCoordinates(tonumber(x), tonumber(y))
    if not x then TextLogAddEntry("Chat", 0, towstring(y)); return end
    local ok, reason = actions.SetWaypoint(GameData.Player.zone, x, y, label, tonumber(z), npc, {source="Waystone"})
    if not ok then TextLogAddEntry("Chat", 0, towstring(reason)) end
end

function GPS.OnInitialize()
    actions.LoadSettings()
    if actions.Links then actions.Links.Init() end
    setNavigator(GPS.settings.mmnavigator)
    actions.RefreshLauncher()
    if not mapListening and events.R_BUTTON_DOWN_PROCESSED and events.WORLD_MAP_POINTS_LOADED
        and EA_Window_WorldMap and EA_Window_ContextMenu and MapGetCoordinatesForPoint and MapGetPointForCoordinates then
        RegisterEventHandler(events.R_BUTTON_DOWN_PROCESSED, "Waystone.MapRightClick")
        RegisterEventHandler(events.WORLD_MAP_POINTS_LOADED, "Waystone.MapPointsLoaded")
        mapListening = true
    end
    if not registered then registered = LibSlash.RegisterWSlashCmd("way", command) end
end

function GPS.OnShutdown()
    if actions.Links then actions.Links.Shutdown() end
    cancelMapClick()
    if mapListening then
        UnregisterEventHandler(events.R_BUTTON_DOWN_PROCESSED, "Waystone.MapRightClick")
        UnregisterEventHandler(events.WORLD_MAP_POINTS_LOADED, "Waystone.MapPointsLoaded")
        mapListening = nil
    end
    GPS.Panel.Close()
    clearNow()
    setNavigator(false)
    if registered then
        LibSlash.UnregisterSlashCmd("way")
        registered = nil
    end
end
