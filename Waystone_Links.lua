local GPS = Waystone
local Links = {}
GPS.Links = Links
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

function Links.Insert(d)
    local point = d.mapPoint
    local kind = d.preset or (point and (d.npcName and "S" or "G") or (d.npcName and "N" or "P"))
    local x, y = point and point.x or d.mapX, point and point.y or d.mapY
    local data = prefix .. towstring(string.format("1;%d;%.3f;%.3f;%s;%d;%s;",
        d.zone, x, y, kind, d.creatureId or 0, d.height and tostring(d.height) or ""))
    data = data .. encode(d.npcName) .. towstring(";") .. encode(d.label)
    local title = d.label or d.npcName
    if point and point.tunnel then title = title .. towstring(" - " .. point.tunnel.role) end
    local coords = d.coords
    if d.mapX % 1000 == 0 and d.mapY % 1000 == 0 then
        coords = towstring(string.format("%dk, %dk", d.mapX/1000, d.mapY/1000))
    end
    local text = towstring("[Waystone: ") .. (title and visible(title) .. towstring(" - ") or blank)
        .. visible(GPS.ZoneName(d.zone)) .. towstring(" (") .. coords .. towstring(")]")
    local link = CreateHyperLink(data, text, {150,221,216}, {})
    if not link or wstring.len(link) > 1024 then
        TextLogAddEntry("Chat", 0, towstring("Shorten the waypoint name before sharing."))
        return false
    end
    EA_ChatWindow.InsertText(link)
    return true
end

local function resolve(kind, id, zone, x, y)
    local catalog
    if kind == "M" then catalog = GPS.Merchants
    elseif kind == "F" then catalog = GPS.FlightMasters
    elseif GPS.Services then catalog = GPS.Services[kind] end
    local realm = catalog and catalog[tonumber(GameData.Player.realm)]
    local entries = realm and realm[zone]
    if entries then
        for _, spawn in ipairs(entries) do
            if spawn.id == id and spawn[1] == x and spawn[2] == y then return spawn end
        end
    end
end

local function follow(data)
    if wstring.len(data) > 1024 or wstring.find(data, towstring('[<>"%c]')) then return end
    local _, _, zone, x, y, kind, id, height, name, label = wstring.find(data,
        towstring("^Waystone:1;(%d+);(%d+%.?%d*);(%d+%.?%d*);(%u);(%d+);(%d*);([^;]*);([^;]*)$"))
    if not zone then return end
    zone, x, y, id = tonumber(zone), tonumber(x), tonumber(y), tonumber(id)
    name, label = decode(name), decode(label)
    height = tonumber(height)
    local ok
    if id > 0 then
        local code = tostring(kind)
        local spawn = resolve(code, id, zone, x, y)
        if spawn then ok = GPS.SetPreset(code, zone, spawn) end
        if not ok then return GPS.SetMapPoint(zone, x, y, label or name) end
    elseif kind == towstring("G") then
        return GPS.SetMapPoint(zone, x, y, label)
    elseif kind == towstring("P") then
        return GPS.SetWaypoint(zone, x, y, label)
    elseif kind == towstring("N") then
        ok = GPS.SetWaypoint(zone, x, y, name, height, true)
    elseif kind == towstring("S") then
        ok = GPS.SetSpawn(zone, x, y, name, height)
    end
    if ok and label ~= name then GPS.SetLabel(label) end
    return ok
end

local function click(data, flags, x, y)
    if active and (type(data) == "string" or type(data) == "wstring")
        and wstring.find(towstring(data), prefix, 1, true) == 1 then
        if not follow(towstring(data)) then
            TextLogAddEntry("Chat", 0, towstring("Cannot open this waypoint."))
        end
        return
    end
    return previous(data, flags, x, y)
end

function Links.Init()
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
