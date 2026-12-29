local GPS = Waystone
local actions = GPS.PlayerActions
local Links = {}
actions.Links = Links
local previous, active
local prefix = towstring("Waystone:")
local blank = towstring("")

-- Link attributes are copied verbatim. Escape delimiters and embedded
-- link tags, keeping both clients' text in its original wide form.
local escapes = {"~", ";", '"', "<", ">", ":"}
local function encode(text)
    if not text then return blank end
    for i, char in ipairs(escapes) do
        text = wstring.gsub(text, towstring(char), towstring("~"..i))
    end
    return text
end

local function decode(text)
    if text == blank then return nil end
    for i = #escapes, 1, -1 do
        text = wstring.gsub(text, towstring("~"..i), towstring(escapes[i]))
    end
    return text
end

local function visible(text)
    return (wstring.gsub(text, towstring('[<>"%c]'), towstring("'")))
end

function Links.Ready()
    return active and EA_ChatWindow and type(EA_ChatWindow.InsertText) == "function"
        and type(CreateHyperLink) == "function"
end

local function record(d)
    local point = d.mapPoint
    local kind = d.preset or (point and (d.npcName and "S" or "G") or (d.npcName and "N" or "P"))
    return {zone=d.zone, x=point and point.x or d.mapX, y=point and point.y or d.mapY,
        kind=kind, id=d.creatureId or 0, name=d.npcName, label=d.label, height=d.height, source=d.source}
end

function Links.Remember(d)
    local history, p = GPS.settings.history, record(d)
    for i, old in ipairs(history) do
        if old.zone == p.zone and old.x == p.x and old.y == p.y and old.kind == p.kind
            and old.id == p.id and old.name == p.name and old.height == p.height then
            table.remove(history, i)
            break
        end
    end
    table.insert(history, 1, p)
    history[51] = nil
    actions.HistoryChanged()
end

function Links.Coordinates(p)
    if p.kind == "P" or p.kind == "N" then return p.x, p.y end
    return GPS.MapCoordinates(p.zone, p.x, p.y)
end

local function insert(p, tunnel)
    if not Links.Ready() then
        TextLogAddEntry("Chat", 0, towstring("Waypoint links need the chat window."))
        return false
    end
    local data = prefix .. towstring(string.format("1;%d;%.3f;%.3f;%s;%d;%s;",
        p.zone, p.x, p.y, p.kind, p.id, p.height and tostring(p.height) or ""))
    data = data .. encode(p.name) .. towstring(";") .. encode(p.label)
    local title = p.label or p.name
    if tunnel and title then title = title .. towstring(" - " .. tunnel.role) end
    local x, y = Links.Coordinates(p)
    local format = x % 1000 == 0 and y % 1000 == 0 and "%dk, %dk" or "%.3f, %.3f"
    local coords = towstring(string.format(format, x/1000, y/1000))
    local text = towstring("[Waystone: ") .. (title and visible(title) .. towstring(" - ") or blank)
        .. visible(GPS.ZoneName(p.zone)) .. towstring(" (") .. coords .. towstring(")]")
    local link = CreateHyperLink(data, text, {150,221,216}, {})
    if not link or wstring.len(link) > 1024 then
        TextLogAddEntry("Chat", 0, towstring("Shorten the waypoint name before sharing."))
        return false
    end
    EA_ChatWindow.InsertText(link)
    return true
end

function Links.Insert(d)
    return insert(record(d), d.mapPoint and d.mapPoint.tunnel)
end

function Links.InsertPosition(zone, x, y)
    local valid, reason = actions.ValidatePoint(zone, x, y, nil, nil, true)
    if not valid then
        TextLogAddEntry("Chat", 0, towstring(reason))
        return false
    end
    return insert({zone=zone, x=x, y=y, kind="G", id=0})
end

local function resolve(kind, id, zone, x, y)
    local realm = actions.Catalogue(kind)
    local entries = realm and realm[zone]
    if entries then
        for _, spawn in ipairs(entries) do
            if spawn.id == id and spawn[1] == x and spawn[2] == y then return spawn end
        end
    end
end

function Links.InsertRow(entry)
    local p = entry.saved
    if p then
        return insert(p, p.kind == "X" and resolve(p.kind, p.id, p.zone, p.x, p.y))
    end
    local s = entry.spawn
    return insert({zone=entry.id, x=s[1], y=s[2], height=s[3], kind=entry.kind,
        id=s.id, name=entry.name, label=entry.name}, entry.kind == "X" and s)
end

local function valid(p)
    if type(p) ~= "table" or type(p.id) ~= "number" or type(p.kind) ~= "string"
        or (p.source ~= "Chat" and p.source ~= "Waystone" and p.source ~= "Map" and p.source ~= "Addon") then return false end
    for _, key in ipairs({"name", "label"}) do
        local value = p[key]
        if value and type(value) ~= "string" and type(value) ~= "wstring" then return false end
    end
    if p.id > 0 then return actions.ValidatePoint(p.zone, p.x, p.y, nil, nil, true) end
    local npc = p.kind == "N" or p.kind == "S"
    if not npc and p.kind ~= "P" and p.kind ~= "G" then return false end
    return actions.ValidatePoint(p.zone, p.x, p.y, p.name, p.height, p.kind == "S" or p.kind == "G", npc)
end

local function parse(data)
    if wstring.len(data) > 1024 or wstring.find(data, towstring('[<>"%c]')) then return end
    local _, _, zone, x, y, kind, id, height, name, label = wstring.find(data,
        towstring("^Waystone:1;(%d+);(%d+%.?%d*);(%d+%.?%d*);(%u);(%d+);([^;]*);([^;]*);([^;]*)$"))
    if not zone then return end
    local elevation = tonumber(tostring(height))
    if height ~= blank and not (elevation and elevation >= 0 and elevation <= 65535) then return end
    local p = {zone=tonumber(zone), x=tonumber(x), y=tonumber(y), kind=tostring(kind), id=tonumber(id),
        name=decode(name), label=decode(label), height=elevation, source="Chat"}
    if valid(p) then return p end
end

-- Resolve a saved or shared preset against the current character and catalogue.
function Links.Recall(p, fromHistory)
    local zone, x, y, kind, id = p.zone, p.x, p.y, p.kind, p.id
    local name, label, height = p.name, p.label, p.height
    -- History retains the original source, but replay is a player selection.
    local request = {source=p.source, saved=p, close=fromHistory, chatLink=not fromHistory and p.source=="Chat"}
    local ok, reason
    if id > 0 then
        local spawn = resolve(kind, id, zone, x, y)
        ok, reason = actions.SetPreset(kind, zone, spawn, request)
    elseif kind == "G" then
        -- Keep a location accepted at our feet until we leave and return.
        ok, reason = actions.SetMapPoint(zone, x, y, label, p.source == "Chat" and not label, request)
    elseif kind == "P" then
        ok, reason = actions.SetWaypoint(zone, x, y, label, nil, nil, request)
    elseif kind == "N" then
        ok, reason = actions.SetWaypoint(zone, x, y, name, height, true, request)
    elseif kind == "S" then
        ok, reason = actions.SetSpawn(zone, x, y, name, height, request)
    end
    if not ok then
        TextLogAddEntry("Chat", 0, towstring(reason or "Cannot open this waypoint."))
        return false
    end
    return true
end

local function click(data, flags, x, y)
    if active and (type(data) == "string" or type(data) == "wstring")
        and wstring.find(towstring(data), prefix, 1, true) == 1 then
        local p = parse(towstring(data))
        if p then
            Links.Recall(p)
        else
            TextLogAddEntry("Chat", 0, towstring("Cannot open this waypoint."))
        end
        return
    end
    return previous(data, flags, x, y)
end

function Links.Init()
    local history = GPS.settings.history
    for i=#history,1,-1 do
        if i > 50 or not valid(history[i]) then table.remove(history, i) end
    end
    if not previous and EA_ChatWindow and type(EA_ChatWindow.OnHyperLinkLButtonUp) == "function" then
        previous = EA_ChatWindow.OnHyperLinkLButtonUp
        EA_ChatWindow.OnHyperLinkLButtonUp = click
    end
    active = previous ~= nil
end

function Links.Shutdown()
    active = false
    if EA_ChatWindow and EA_ChatWindow.OnHyperLinkLButtonUp == click then
        EA_ChatWindow.OnHyperLinkLButtonUp = previous
        previous = nil
    end
end
