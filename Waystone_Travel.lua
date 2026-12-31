local GPS = Waystone
local actions = GPS.PlayerActions
local Travel = {}
GPS.Travel = Travel

local panel = "WaystonePanelTravel"
local hint = "WaystoneWindowTravelHint"
local flightHint = "WaystoneWindowFlightHint"
local shownLanding
local origins = actions.Routes.origins
local goal, tracking, opened
local zoneNames, halls
local watching = false
local items, reports, reportSummary, offers, inventoryDirty, nextReady, lastTick, lastRequest, lastWar
local binds, camps, indexedSide, lastBind
local labels, hintText, hintKind = {}, nil, nil
local itemIcons = {Book=327, Guild=248, Second=27007}
local scrolls = {
    [1]={{65824,162,"Guild Recall Scroll","Sigmar's Hammer"}, {4578,62,"War Room Guild Scroll","The War Room"}},
    [2]={{65825,161,"Guild Recall Scroll","The Viper Pit"}, {4577,61,"WAAAGH Room Scroll","WAAAGH! Room"}},
}
local bookId = 11919
local aliases = {[133]=1,[134]=23,[135]=45,[136]=67,[137]=89,[138]=111,[141]=254,[142]=282}
local bindZones = {[139]=110,[140]=110,[200]=104,[201]=104,[244]=62,[245]=61,
    [246]=62,[247]=61,[248]=162,[249]=161,[294]=207,[295]=207}

local function indexRallies(side)
    if side == indexedSide then return end
    binds, camps, indexedSide, lastBind = {}, {}, side, nil
    local rallies = GPS.Services and GPS.Services.I and GPS.Services.I[side]
    for zone, list in pairs(rallies or {}) do
        for _, npc in ipairs(list) do
            if npc.bind then binds[npc.bind] = {zone=zone, npc=npc} end
            if npc.role == "Warcamp" then camps[zone] = npc end
        end
    end
end

local function bookLocation()
    local id = GameData.Player.bindLocation
    if lastBind and lastBind.id == id then return lastBind end
    local bind = binds[aliases[id] or id]
    local zone = bind and bind.zone or bindZones[id]
    local name = id and id > 0 and GetStringFromTable and GetStringFromTable("BindLocations", id)
    if not name or name == towstring("") then name = bind and towstring(bind.npc.title) or towstring("Unknown bind") end
    lastBind = {id=id, zone=zone, npc=bind and bind.npc, name=name}
    return lastBind
end

local function inventory(side, now)
    local bag = GetInventoryItemData and GetInventoryItemData()
    if not bag then return end
    local found, expiry = {}, nil
    for _, item in pairs(bag) do
        local id = item.uniqueID
        if id == bookId or id == scrolls[side][1][1] or id == scrolls[side][2][1] then
            local stack = found[id] or {count=0,level=item.level or 0}
            found[id] = stack
            stack.count = stack.count + (item.stackCount or 1)
            for _, bonus in ipairs(item.bonus or {}) do
                local left = bonus.cooldownTimeLeft
                if bonus.type == (GameDefs and GameDefs.ITEMBONUS_USE or 3) and type(left) == "number" and left >= 0 then
                    local ready = now + math.ceil(left)
                    if not stack.ready or ready < stack.ready then stack.ready = ready end
                end
            end
        end
    end
    for _, stack in pairs(found) do
        if stack.ready and stack.ready > now and (not expiry or stack.ready < expiry) then expiry = stack.ready end
    end
    return found, expiry
end

local function readReport()
    local list = CurrentEventsGetList and CurrentEventsGetList()
    local rows, zones, count = {}, {}, 0
    local types = SystemData.CurrentEventType
    for _, e in ipairs(list or {}) do
        if e.zone and e.zone > 0 and e.tier and types then
            if not zones[e.zone] then
                zones[e.zone] = GPS.ZoneName(e.zone)
                count = count+1
            end
            rows[#rows+1] = {zone=e.zone, tier=e.tier, rvr=e.type == types.RVR, place=zones[e.zone]}
        end
    end
    table.sort(rows, function(a,b)
        if a.tier ~= b.tier then return a.tier > b.tier end
        if a.zone ~= b.zone then return a.zone < b.zone end
        return a.rvr and not b.rvr
    end)
    if count == 0 then return rows, "No reported destinations" end
    if count == 1 then return rows, rows[1].place end
    return rows, (goal and zones[goal.zone]) or count.." zones"
end

local function status(seconds)
    if not seconds then return "Unknown" end
    if seconds <= 0 then return "Ready" end
    if not opened then return "Cooldown" end
    return string.format("%d:%02d", math.floor(seconds/60), seconds%60)
end

local function reportStatus()
    if not CurrentEventsGetTimers then return "Unknown" end
    local left, total = CurrentEventsGetTimers()
    if not total or total <= 0 or not left or left < 0 then return "Unknown" end
    return status(math.ceil(left))
end

local function requestReport(now, interval)
    if CurrentEventsUpdate and (not lastRequest or now-lastRequest >= interval) then
        lastRequest = now
        CurrentEventsUpdate()
    end
end

local function itemStatus(id, now)
    if not items then return "Unknown" end
    local stack = items[id]
    if not stack or stack.count < 1 then return "Not carried" end
    if stack.level > (GameData.Player.level or 0) then return "Rank "..stack.level end
    if id ~= bookId then
        local rank = GameData.Guild and GameData.Guild.m_GuildRank
        if not rank or rank < 17 then return "Guild rank 17" end
    end
    return status(stack.ready and stack.ready-now)
end

local function label(key, value)
    if labels[key] == value then return false end
    labels[key] = value
    LabelSetText(panel..key, towstring(value))
    return true
end

-- These labels use the same zone names until Travel is refreshed or closed.
local function zoneName(id)
    if not zoneNames[id] then zoneNames[id] = GPS.ZoneName(id) end
    return zoneNames[id]
end

local function setStatus(key, value, blocked)
    if blocked and value == "Ready" then value = blocked end
    if not label(key, value) then return end
    if value == "Ready" then LabelSetTextColor(panel..key, 148,222,218)
    elseif value:find("%d:") then LabelSetTextColor(panel..key, 255,207,117)
    else LabelSetTextColor(panel..key, 182,172,156) end
end

local function setIcon(parent, kind)
    local icon = parent.."Icon"
    local texture, x, y
    if kind == "Report" then
        -- Current-Event-Button on the minimap.
        texture, x, y = "EA_HUD_01", 413, 669
    elseif kind and GetIconData then
        texture, x, y = GetIconData(itemIcons[kind])
    end
    local visible = texture ~= nil and texture ~= ""
    if visible then
        local size = kind == "Report" and 37 or 64
        DynamicImageSetTexture(icon, texture, x, y)
        DynamicImageSetTextureDimensions(icon, size, size)
    end
    WindowSetShowing(icon, visible)
    WindowSetShowing(parent.."Frame", visible and kind ~= "Report")
    return visible
end

local function showHint(text, kind)
    if text == hintText and kind == hintKind then return end
    hintText, hintKind = text, kind
    if text then
        local icon = setIcon(hint,kind)
        LabelSetText(hint.."Text", text)
        local width = LabelGetTextDimensions(hint.."Text") or 0
        WindowSetDimensions(hint, math.min(264, width > 0 and width or 264) + (icon and 28 or 0), 31)
    end
    if DoesWindowExist("WaystoneWindow") then WindowSetShowing(hint, text ~= nil) end
end

local function showLanding(zone)
    if zone == shownLanding then return end
    if zone then
        LabelSetText(flightHint.."Text", towstring("Fly to ")..GPS.ZoneName(zone))
    end
    if not zone or not shownLanding then
        WindowSetShowing(flightHint, zone ~= nil)
        -- Keep a faster alternative below the flight instruction.
        WindowClearAnchors(hint)
        WindowAddAnchor(hint, "bottom", "WaystoneWindow", "top", 0, zone and 33 or 1)
    end
    shownLanding = zone
end

local function distance(x,y,tx,ty)
    return math.sqrt((x-tx)^2+(y-ty)^2)/12
end

-- Approximate the ride after a transfer. For a known zone without a
-- precise arrival, only consider it from outside the destination region.
local function remaining(zone, site, direct)
    if not zone or not origins[zone] or not GPS.Connected(zone, goal.zone) then return end
    if not site then
        if not direct and zone == goal.zone then return 1600 end
        return
    end
    local o = origins[zone]
    return distance(o[1]+site[1], o[2]+site[2], goal.worldX, goal.worldY)
end

local function recommendation(side, flight, landing, x, y, paths, bind, war, now, blocked)
    if not goal then return "Set a waypoint for a suggestion" end
    local player = GameData.Player
    local direct = GPS.Connected(player.zone, goal.zone)
    if tracking.arrived then return "Arrived" end
    if direct and not x then return "Move to compare routes" end
    local best = direct and distance(x,y,goal.worldX,goal.worldY) or math.huge
    local route = direct and "Travel directly" or (flight and "Check flights" or "No known route")
    if not direct and not x and not tracking.waiting then route = "Move to locate a flight master" end
    if blocked then
        return direct and route or "Travel unavailable right now"
    end
    if tracking.exit and not tracking.shortcut then return "Leave the guild hall" end
    if tracking.fixedHall then
        if not flight or not flight.door then return "Move to locate the entrance" end
        if flight == tracking.flights.portal then return "Use the flight portal" end
        return towstring("Enter ")..towstring(flight.door[4])
    end
    local shortcut, kind, place
    -- Compare in feet. The allowances cover casting, loading and talking
    -- to a flight master, so a nearby waypoint wins over a marginal jump.
    local guide = false
    if flight and landing and landing ~= player.zone and landing ~= flight.zone and x
        and (not direct or (offers and goal.zone ~= player.zone and goal.preset ~= "F")) then
        local arrivals = GPS.FlightMasters[side][landing]
        local site = (player.zone~=413 and camps[landing]) or (arrivals and arrivals[1])
        local ride = remaining(landing,site,direct)
        if ride then
            local cost = distance(x,y,flight.worldX,flight.worldY) + (flight.extra or 0)/12 + ride + 340
            -- Allow some leeway before diverting a rider. Once committed,
            -- keep the flight until riding the rest is actually cheaper.
            if cost + (tracking.shortcut == "flight" and 0 or 160) < best then
                best = cost
                if opened then route = towstring(offers and "Fly to " or "Check flights to ") .. zoneName(landing) end
                if direct then guide = "flight" end
            end
        end
    end
    if paths and goal.preset~="X" then
        local cost,step = actions.Routes.Best(paths,goal.zone,goal.worldX,goal.worldY,best)
        if step then
            best,guide = cost,step
            route = step.instruction
        end
    end
    if guide ~= (tracking.shortcut or false) then tracking = actions.GuideShortcut(guide) end
    local function consider(zone, site, overhead, option, name)
        local ride = remaining(zone, site, direct)
        if ride and ride+overhead < best then
            best, kind, place = ride+overhead, option, name
        end
    end
    if bind then consider(bind.zone,bind.npc,240,"Book",bind.name) end
    if war == "Ready" then
        for _, event in ipairs(reports) do
            local zone = event.zone
            consider(zone,event.rvr and camps[zone] or nil,280,"Report",event.place)
        end
    end
    for i, scroll in ipairs(scrolls[side]) do
        local id, zone = scroll[1], scroll[2]
        local localRoom = zone==player.zone and paths and (paths.stage=="room" or paths.stage=="deck")
        if not localRoom and halls[zone] and itemStatus(id,now) == "Ready" then
            -- A scroll lands inside the hall. Allow for leaving it, and
            -- prefer the free connection when the difference is small.
            local overhead = tracking.step and not tracking.tunnel and 480 or 320
            consider(zone,halls[zone][1],overhead,i == 1 and "Guild" or "Second")
        end
    end
    if kind == "Book" then
        return towstring("Book to ")..place, towstring("Or use your Book of Binding"), kind
    elseif kind == "Report" then
        return towstring("War Report - ")..place, towstring("Or use War Report for ")..place, kind, place
    elseif kind then
        local scroll = scrolls[side][kind == "Guild" and 1 or 2]
        local count = items[scroll[1]].count
        local item = kind == "Guild" and "Guild Recall" or (side == 1 and "a War Room scroll" or "a WAAAGH scroll")
        route = kind == "Guild" and "Guild Recall x"..count.." - "..scroll[4] or scroll[3].." x"..count
        shortcut = towstring("Or use "..item.." ("..count.." left)")
    end
    return route, shortcut, kind
end

local function travelBlockReason()
    local player = GameData.Player
    if player.inCombat then return "In combat" end
    if player.isBeingThrown or player.isDead then return "Unavailable" end
end

function actions.SetFlightOffers(list)
    offers = list and #list > 0 and list or nil
end

local function refresh(now)
    local side = tonumber(GameData.Player.realm)
    local blocked = travelBlockReason()
    if not scrolls[side] or (not opened and blocked) then
        showLanding(nil)
        return showHint(nil)
    end
    indexRallies(side)
    if inventoryDirty or (nextReady and now >= nextReady) then
        items, nextReady = inventory(side,now)
        inventoryDirty = false
    end
    if not reports then reports, reportSummary = readReport() end
    local war = reportStatus()
    if war == "Ready" and lastWar ~= war then requestReport(now,60) end
    lastWar = war
    local book = itemStatus(bookId,now)
    if not halls or not SystemData.Events.CAMPAIGN_CITY_UPDATED then
        halls = actions.ServiceLocations("W") or {}
    end
    local flight, landing, x, y, paths = actions.TravelFlight(offers,halls,opened)
    local bind = bookLocation()
    if (bind.zone == 161 or bind.zone == 162) and not halls[bind.zone] then book = "City closed" end
    local route, shortcut, kind, reportPlace = recommendation(side,flight,landing,x,y,paths,
        book == "Ready" and bind,war,now,blocked)
    local active = tracking and not tracking.waiting and not blocked
    -- At an automatic departure the distance line already shows the landing.
    if active and landing and landing ~= GameData.Player.zone and landing ~= tracking.zone
        and not tracking.exit and not tracking.door
        and (goal.flightZone or tracking.flight) and not (tracking.status and tracking.status == tracking.landing) then
        showLanding(landing)
    else
        showLanding(nil)
    end
    if active then showHint(shortcut,kind) else showHint(nil) end
    if not opened then return end
    label("Route",route)
    label("Goal",goal and ((goal.label or goal.npcName or goal.coords)..towstring(" - ")..zoneName(goal.zone)) or "ROUTE")
    local via = flight and flight.door and towstring(flight.door[4])
    label("Flight",flight and (towstring("Flight master - ")..flight.name..(via and towstring(" via ")..via or towstring(" - ")..zoneName(flight.zone)))
        or (not x and "Move to locate a flight master" or "No nearby flight master"))
    label("BookPlace",bind.zone and bind.name..towstring(" - ")..zoneName(bind.zone) or bind.name)
    setStatus("BookStatus",book,blocked)
    for i, scroll in ipairs(scrolls[side]) do
        local key = i == 1 and "Guild" or "Second"
        local stack = items and items[scroll[1]]
        label(key.."Name",scroll[3]..(stack and " x"..stack.count or ""))
        label(key.."Place",towstring(scroll[4].." - ")..zoneName(scroll[2]))
        local state = halls[scroll[2]] and itemStatus(scroll[1],now) or "City closed"
        setStatus(key.."Status",state,blocked)
    end
    label("ReportPlace",reportPlace or reportSummary)
    setStatus("ReportStatus",war,blocked)
    local disabled = not (not blocked and EA_Window_CurrentEvents and EA_Window_CurrentEvents.Show)
    if labels.reportDisabled ~= disabled then
        ButtonSetDisabledFlag(panel.."OpenReport",disabled)
        labels.reportDisabled = disabled
    end
end

function Travel.Update()
    local now = GetGameTime()
    if lastTick == now then return end
    lastTick = now
    refresh(now)
end

function Travel.InventoryChanged() inventoryDirty = true end
function Travel.ReportChanged() reports = nil end
function Travel.CityChanged() halls = nil end

local listeners = {
    UPDATE_PROCESSED="Waystone.Travel.Update",
    PLAYER_INVENTORY_SLOT_UPDATED="Waystone.Travel.InventoryChanged",
    PLAYER_COOLDOWN_TIMER_SET="Waystone.Travel.InventoryChanged",
    INTERACT_SHOW_FLIGHTMASTER="Waystone.FlightOpened",
    CURRENT_EVENTS_LIST_UPDATED="Waystone.Travel.ReportChanged",
    CAMPAIGN_CITY_UPDATED="Waystone.Travel.CityChanged",
}

local function watch(reuse, reportInterval)
    local enabled = opened or (tracking and not tracking.waiting) or false
    if not GetGameTime then return end
    if enabled ~= watching then
        local listen = enabled and RegisterEventHandler or UnregisterEventHandler
        for event, handler in pairs(listeners) do
            local id = SystemData.Events[event]
            if id then listen(id,handler) end
        end
        watching = enabled
    end
    if not enabled then
        showLanding(nil)
        showHint(nil)
        items, reports, offers, nextReady, halls = nil, nil, nil, nil, nil
        return
    end
    if not reuse then
        inventoryDirty, reports, lastBind, halls = true,nil,nil,nil
        actions.SetFlightOffers(GetFlightMasterData and GetFlightMasterData())
    end
    lastTick = GetGameTime()
    if reportInterval then requestReport(lastTick,reportInterval) end
    refresh(lastTick)
end

function actions.TrackTravel(d, t)
    -- A tracker can move its waypoint repeatedly in the same zone. Keep
    -- the current travel data, but recompute the route on each update.
    local reuse = watching and d and d.automatic and goal and d ~= goal and d.addonId == goal.addonId
        and d.zone == goal.zone and tracking.playerZone == t.playerZone
    -- Showing the arrow can expose its children before the first hint.
    if t and not tracking then
        WindowSetShowing(hint, false)
        WindowSetShowing(flightHint, false)
    end
    goal, tracking = d,t
    watch(reuse, t and not t.waiting and not GameData.Player.inCombat and 60)
end

function Travel.Refresh()
    if not opened then return end
    zoneNames = {}
    watch(false,1)
end

function actions.ShowTravel()
    opened = true
    if not labels.BookName then
        for key in pairs(itemIcons) do setIcon(panel..key,key) end
        setIcon(panel.."Report","Report")
        label("BookName","Book of Binding")
        label("ReportName","War Report")
        ButtonSetText(panel.."Refresh",towstring("Refresh"))
        ButtonSetText(panel.."OpenReport",towstring("War Report"))
    end
    Travel.Refresh()
end

function actions.HideTravel()
    if not opened then return end
    opened, zoneNames = false, nil
    if not tracking or tracking.waiting then watch() end
end

function Travel.WarReport()
    if EA_Window_CurrentEvents and EA_Window_CurrentEvents.Show and not travelBlockReason() then
        GPS.Panel.Close()
        EA_Window_CurrentEvents.Show()
    end
end
