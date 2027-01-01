local GPS = Waystone
local actions = GPS.PlayerActions
-- The module scripts share player actions through local references.
GPS.PlayerActions = nil
local Panel = {}
GPS.Panel = Panel

local root = "WaystonePanel"
local form, options = root .. "Form", root .. "Options"
local confirmations = root .. "Confirmations"
local zones = root .. "Zones"
local directory = root .. "Directory"
local results = directory .. "Results"
local zone, destinationZone, npc, shareZone
local confirm = "WaystoneConfirm"
local pending, proposal
local fields = {"X", "Y", "Name", "Height"}
local hereLabel = towstring("Share location")
local tabs = {Destination="Waypoint", Flights="Flights", Merchants="Gear", Journey="Travel"}
local choices = {
    Launcher = "Show Waystone button",
    Locked = "Lock arrow position",
    ClickThrough = "Click through arrow",
    Eta = "Show estimated arrival time",
    Trail = "Show map trail",
    Gem = "Show jewel above NPCs",
    Flames = "Show blue flames at NPC feet",
    Chime = "Chime when a marker appears",
    MMNavigator = "Enable MMNavigator compatibility",
}
local prompts = {
    Set = {"Setting a waypoint", "From Waystone, History or the map."},
    Replace = {"Replacing a waypoint", "When you choose a different destination."},
    Clear = {"Clearing a waypoint", "Right-click menus always clear immediately."},
    ChatSet = {"Setting a waypoint from chat", "When you have no active waypoint."},
    ChatReplace = {"Replacing a waypoint from chat", "When you're already following a destination."},
}

local function releaseFocus()
    WindowAssignFocus(directory .. "Search", false)
    WindowAssignFocus(zones .. "Search", false)
    for _, key in ipairs(fields) do WindowAssignFocus(form .. key, false) end
end

local function hint(message, field)
    local label = form .. "Hint"
    LabelSetText(label, towstring(message))
    if field then
        LabelSetTextColor(label, 255, 142, 110)
        WindowAssignFocus(form .. field, true)
    else
        LabelSetTextColor(label, 193, 184, 164)
    end
end

local function setMode(isNpc)
    npc = isNpc
    ButtonSetPressedFlag(form .. "NpcCheck", npc)
    WindowSetShowing(form .. "Height", npc)
    WindowSetShowing(form .. "HeightLabel", npc)
    WindowSetDimensions(form .. "Name", npc and 266 or 404, 34)
    LabelSetText(form .. "NameLabel", towstring(npc and "NPC name" or "Label (optional)"))
    if npc then
        hint("Height is optional.")
    elseif not GPS.Connected(zone, destinationZone) then
        hint("Waystone will look for a route to this zone.")
    else
        hint("You can paste both coordinates into X.")
    end
end

local function refreshSettings()
    local settings = GPS.settings
    for key in pairs(choices) do
        ButtonSetPressedFlag(options .. key .. "Check", settings[string.lower(key)])
    end
    LabelSetText(options .. "Percent", towstring(settings.scale .. "%"))
    ButtonSetDisabledFlag(options .. "Smaller", settings.scale <= 80)
    ButtonSetDisabledFlag(options .. "Larger", settings.scale >= 140)
end

local function apply()
    actions.ApplySettings()
    actions.RefreshLauncher()
    refreshSettings()
end

function Panel.ToggleOption()
    local name = SystemData.ActiveWindow.name
    if name == zones .. "MyRanks" then Panel.ToggleRanks(); return end
    if name == form .. "Npc" then
        releaseFocus()
        setMode(not npc)
        return
    end
    if string.sub(name, 1, #confirmations) == confirmations then
        local row = string.sub(name, #confirmations + 1)
        if not prompts[row] then return end
        local key = "confirm" .. row
        GPS.settings[key] = not GPS.settings[key]
        ButtonSetPressedFlag(name .. "Check", GPS.settings[key])
        return
    end
    local suffix = string.sub(name, #options + 1)
    if choices[suffix] then
        local key = string.lower(suffix)
        GPS.settings[key] = not GPS.settings[key]
        apply()
    end
end

local function resize(step)
    local scale = GPS.settings.scale + step
    if scale < 80 or scale > 140 then return end
    GPS.settings.scale = scale
    actions.PreviewSize()
    refreshSettings()
end

function Panel.Smaller()
    resize(-10)
end

function Panel.Larger()
    resize(10)
end

function Panel.Defaults()
    local scale = GPS.settings.scale
    actions.LoadSettings(true)
    apply()
    if scale ~= GPS.settings.scale then actions.PreviewSize() end
end

local function formatCoordinates(x, y)
    return towstring(string.format("(%.3f, %.3f)", x/1000, y/1000))
end

local function fill(point)
    setMode(point ~= nil and point.name ~= nil)
    TextEditBoxSetText(form .. "X", towstring(point and string.format("%.3f", point.x/1000) or ""))
    TextEditBoxSetText(form .. "Y", towstring(point and string.format("%.3f", point.y/1000) or ""))
    TextEditBoxSetText(form .. "Name", towstring(point and (point.name or point.label) or ""))
    TextEditBoxSetText(form .. "Height", towstring(point and point.height and tostring(point.height) or ""))
end

function Panel.CancelLocationShare()
    if not shareZone then return end
    UnregisterEventHandler(SystemData.Events.PLAYER_POSITION_UPDATED, "Waystone.Panel.ShareOnMove")
    UnregisterEventHandler(SystemData.Events.PLAYER_ZONE_CHANGED, "Waystone.Panel.CancelLocationShare")
    shareZone = nil
    if zone then
        ButtonSetText(form .. "Here", hereLabel)
        hint("")
    end
end

function actions.RefreshActive()
    local visible = zone and WindowGetShowing(form)
    if not visible and not pending then return end
    local point = GPS.GetWaypoint()
    if pending and point then LabelSetText(confirm .. "CurrentName", point.label or point.name or towstring("Map location")) end
    if not visible then return end
    local tracking = towstring("ACTIVE WAYPOINT")
    local via = actions.ShortcutName() or (point and point.flightMaster and (point.flightMaster.via or point.flightMaster.name))
    if point and via then
        tracking = towstring("To ") .. GPS.ZoneName(point.zone) .. towstring(" via ") .. via
    elseif point and point.waiting and point.zone ~= zone then
        tracking = towstring("Waiting for ") .. GPS.ZoneName(point.zone)
    elseif point then
        tracking = GPS.ZoneName(point.zone)
    end
    LabelSetText(form .. "Tracking", tracking)
    LabelSetText(form .. "Target", point and (point.label or point.name or point.coords) or towstring("None"))
    LabelSetText(form .. "Position", point and (point.label or point.name) and point.coords or towstring(""))
    ButtonSetDisabledFlag(form .. "Clear", not point)
    local canShare = actions.Links and actions.Links.Ready()
    ButtonSetDisabledFlag(form .. "Share", not point or not canShare)
    ButtonSetDisabledFlag(form .. "Here", not canShare)
end

local pageSize = 7
local list, matches, page
local awaitingPosition, lastQuery
local pickerKind, detailed, nearby, merchantFilter
local groups, directoryItems, directorySlots, selectedGroup, directoryNPCs

local slotNames = {
    HELM="Helm", SHOULDER="Shoulders", BODY="Chest", GLOVES="Gloves", BELT="Belt",
    BOOTS="Boots", BACK="Cloak", JEWELLERY1="Jewellery", JEWELLERY3="Ring 3", JEWELLERY4="Ring 4",
    TROPHY1="Trophy", NONE="Exchange",
    EITHER_HAND="Either hand", MAIN_HAND="Main hand", OFF_HAND="Off hand", RANGED_WEAPON="Ranged",
}
local aliases = {}
for code, words in pairs({
    HELM="head helm helmet", SHOULDER="shoulder shoulders pauldrons", BODY="chest body torso",
    GLOVES="glove gloves hand hands", BELT="belt waist", BOOTS="boot boots feet",
    BACK="cloak cape back", JEWELLERY="jewel jewellery jewelry ring rings", TROPHY1="trophy trophies",
    JEWELLERY3="jewellery3 jewelry3 ring3", JEWELLERY4="jewellery4 jewelry4 ring4",
    MAIN_HAND="mainhand main mh", OFF_HAND="offhand off oh", EITHER_HAND="eitherhand either",
    RANGED_WEAPON="ranged range",
}) do
    for word in string.gmatch(words, "%S+") do aliases[word] = code end
end

local stockNames = {}
local function stockText(slots)
    if not stockNames[slots] then
        local labels = {}
        for code in string.gmatch(slots, "[^|]+") do labels[#labels+1] = slotNames[code] or code end
        stockNames[slots] = towstring(table.concat(labels, ", "))
    end
    return stockNames[slots]
end

local weaponTypes = {}
for _, name in ipairs({"axe","hammer","sword","spear","shield","gun","pistol","staff","charm","bow","dagger"}) do
    weaponTypes[name] = string.upper(name)
end

local function merchantTerms(query)
    local terms, offset = {}, 1
    query = wstring.gsub(query, towstring("main[%s%-]+hand"), towstring("mainhand"))
    query = wstring.gsub(query, towstring("off[%s%-]+hand"), towstring("offhand"))
    query = wstring.gsub(query, towstring("either[%s%-]+hand"), towstring("eitherhand"))
    query = wstring.gsub(query, towstring("two[%s%-]+handed"), towstring("twohanded"))
    query = wstring.gsub(query, towstring("scarabs"), towstring("scarab"))
    query = wstring.gsub(query, towstring("cartouches"), towstring("cartouche"))
    query = wstring.gsub(query, towstring("^of%s+"), towstring(""))
    query = wstring.gsub(query, towstring("%s+of%s+"), towstring(" "))
    while true do
        local first, last, word = wstring.find(query, towstring("([^%s,]+)"), offset)
        if not first then break end
        -- Use plain strings for the ASCII keywords, but keep the original
        -- wide search term for matching names on WAR.exe.
        local key = tostring(word)
        if key == "ward" then
            terms.ward = true
        elseif key == "weapon" or key == "weapons" then
            terms.weapon = true
        elseif key == "2h" or key == "twohanded" then
            terms.twoHanded = true
        elseif weaponTypes[key] then
            terms.weaponType = weaponTypes[key]
        else
            terms[#terms+1] = {word=word, slot=aliases[key]}
        end
        offset = last + 1
    end
    return terms
end

local function displayedWard(entry)
    if not entry.spawn.ward or not merchantFilter then return entry.ward end
    for _, term in ipairs(merchantFilter) do
        if term.slot and not string.find(entry.spawn.fragments, term.slot, 1, true) then return towstring("") end
    end
    return entry.ward
end

local function merchantMatches(entry, terms)
    local s = entry.spawn
    if terms.ward and not s.ward then return false end
    if terms.weapon and not s.weapons then return false end
    local slots = terms.ward and s.fragments or s[6]
    local hand
    for _, term in ipairs(terms) do
        if term.slot then
            if not string.find(slots, term.slot, 1, true) then return false end
            hand = term.slot
        elseif not wstring.find(entry.key, term.word, 1, true) then
            return false
        end
    end
    if terms.twoHanded or terms.weaponType then
        if s.item and not terms.twoHanded then
            return string.find(string.upper(s.item), terms.weaponType, 1, true) ~= nil
        end
        if not s.weapons then return false end
        local pattern = (hand or "") .. ":" .. (terms.weaponType or "%u+")
        return string.find(s.weapons, pattern .. (terms.twoHanded and "_2H" or "")) ~= nil
    end
    return #terms > 0 or terms.ward or terms.weapon
end

local function showWaiting(waiting)
    if waiting then
        WindowAssignFocus(zones .. "Search", false)
        local noun = actions.serviceNames[pickerKind] or "location"
        LabelSetText(zones .. "Locate", towstring("Take a step to find the nearest " .. noun .. "."))
    end
    ButtonSetText(zones .. "Nearest", towstring(waiting and "Cancel" or "Nearest"))
    WindowSetShowing(zones .. "Locate", waiting)
    WindowSetShowing(zones .. "Caption", not waiting)
    WindowSetShowing(zones .. "Search", not waiting)
    WindowSetShowing(zones .. "Clear", not waiting and lastQuery ~= towstring(""))
    WindowSetShowing(zones .. "Page", not waiting)
end

function actions.StopPickerWait()
    if awaitingPosition then
        UnregisterEventHandler(SystemData.Events.PLAYER_POSITION_UPDATED, "Waystone.Panel.OnPosition")
        awaitingPosition = nil
        showWaiting(false)
    end
end

local function showPage(number)
    local pages = math.max(1, math.ceil(#matches/pageSize))
    page = math.max(1, math.min(pages, number))
    local parent = directoryItems and results or zones
    local template = pickerKind == "History" and "History" or detailed and "Merchant" or "Row"
    local prefix = parent .. (directoryItems and "Row" or template)
    for i = 1, pageSize do
        local row = prefix .. i
        local entry = matches[(page-1)*pageSize + i]
        WindowSetShowing(row, entry ~= nil)
        if entry and (directoryItems or entry.saved) then
            local s = entry.spawn
            LabelSetText(row .. "Name", entry.name or entry.label)
            LabelSetText(row .. "Group", towstring(entry.group))
            LabelSetText(row .. "Source", entry.source or towstring("Browse service"))
            LabelSetText(row .. "Loc", s and formatCoordinates(GPS.MapCoordinates(entry.id, s[1], s[2]))
                or entry.coords or towstring(""))
        elseif entry then
            WindowSetShowing(row .. "Name", entry.spawn ~= nil)
            WindowSetShowing(row .. "Loc", entry.spawn ~= nil)
            if entry.spawn then
                ButtonSetText(row, towstring(""))
                LabelSetText(row .. "Name", entry.name)
                LabelSetText(row .. "Loc", formatCoordinates(GPS.MapCoordinates(entry.id, entry.spawn[1], entry.spawn[2])))
                LabelSetText(row .. "Group", entry.group)
                if detailed then
                    LabelSetText(row .. "Stock", entry.stock)
                    LabelSetText(row .. "Ward", displayedWard(entry))
                    LabelSetText(row .. "Slots", entry.slots)
                end
            else
                local where = entry.rank == 1 and "Current" or (entry.rank == 2 and "Connected" or "")
                ButtonSetText(row, entry.name)
                LabelSetText(row .. "Group", towstring(where))
            end
            ButtonSetPressedFlag(row, not entry.spawn and entry.id == destinationZone)
        end
    end
    WindowSetShowing(parent .. "Empty", #matches == 0)
    ButtonSetDisabledFlag(parent .. "Prev", page == 1)
    ButtonSetDisabledFlag(parent .. "Next", page == pages)
    local count = #matches == 1 and "1 result" or #matches .. " results"
    LabelSetText(parent .. "Page", towstring(pages > 1 and ("Page " .. page .. " of " .. pages) or count))
    WindowSetShowing(parent .. "Prev", pages > 1)
    WindowSetShowing(parent .. "Next", pages > 1)
end

local function searchQuery(input)
    local _, _, query = wstring.find(input, towstring("^%s*(%S.-)%s*$"))
    if query then return towstring(wstring.lower(query)) end
end

-- A name or zone narrows the current rank. An explicit rank or price overrides it.
local function mountResults(query)
    local rank, price = actions.MountRank(), nil
    if query then
        local text = tostring(query)
        local number = tonumber(text:match("^rank%s+(%d+)$") or text)
        if number == 16 or number == 38 then
            rank, query = number, nil
        else
            price = number or tonumber(text:match("^(%d+)%s*g$") or text:match("^(%d+)%s*gold$") or "")
            if price then rank, query = nil, nil end
        end
    end
    local result = {}
    for _, entry in ipairs(list) do
        local s = entry.spawn
        if (not rank or s.mountRank == rank) and (not price or s.gold == price)
            and (not query or wstring.find(entry.key, query, 1, true)) then
            result[#result+1] = entry
        end
    end
    return result, rank, not rank and not price
end

function Panel.FilterZones()
    if not list then return end
    local input = TextEditBoxGetText(zones .. "Search")
    if input == lastQuery then return end
    actions.StopPickerWait()
    lastQuery = input
    WindowSetShowing(zones .. "Clear", input ~= towstring(""))
    local query = searchQuery(input)
    local mountRank, browsing
    matches, merchantFilter = list, nil
    if pickerKind == "Z" then
        matches, mountRank, browsing = mountResults(query)
    elseif query then
        if pickerKind == "M" then merchantFilter = merchantTerms(query) end
        -- Chapter 1 should not also find chapters 10 through 19.
        if pickerKind == "I" and wstring.find(query, towstring("chapter %d+$")) then
            query = query .. towstring(" ")
        end
        matches = {}
        for _, entry in ipairs(list) do
            if (merchantFilter and merchantMatches(entry, merchantFilter))
                or (not merchantFilter and wstring.find(entry.key, query, 1, true)) then
                matches[#matches+1] = entry
            end
        end
    elseif pickerKind and pickerKind ~= "History" and zone ~= 191 then
        -- Zandri access is conditional. Keep it available for explicit searches.
        matches = {}
        for _,entry in ipairs(list) do
            if entry.id ~= 191 then matches[#matches+1] = entry end
        end
    end
    if pickerKind == "History" then
        ButtonSetDisabledFlag(zones .. "ClearHistory", #list == 0)
    elseif pickerKind and pickerKind ~= "F" then
        local preferred, _, remote, step
        if browsing then
            nearby = false
        else
            nearby, preferred, _, remote, step = actions.NearestOptions(matches, zone)
        end
        ButtonSetDisabledFlag(zones .. "Nearest", not nearby)
        if detailed then
            local help = "Search by name, event or zone."
            if pickerKind == "T" then help = "Search by name, profession or zone."
            elseif pickerKind == "Z" then help = "Search 16, 38 or a price like 8g."
            elseif pickerKind == "I" then help = "Search by name, zone, chapter or camp."
            elseif pickerKind == "M" then help = "Set, slot, ward, weapon or currency"
            elseif pickerKind ~= "Y" and pickerKind ~= "E" then help = "Search by name, location or zone." end
            if browsing then
                help = "Mounts start at rank 16. Search 16 or 38."
            elseif remote then
                help = step and step.instruction or "Fly to " .. tostring(GPS.ZoneName(preferred)) .. "."
            elseif pickerKind == "X" then
                help = nearby and "Nearest finds an entrance in this zone." or "Choose an entrance in another zone."
                if #matches == 0 then help = "Search by tunnel, zone or direction." end
            elseif preferred and preferred ~= zone then
                help = "Fly to " .. tostring(GPS.ZoneName(preferred)) .. " for the nearest trainer."
            elseif not nearby and matches[1] and matches[1].id == 191 then
                help = pickerKind == "M" and "Choose a location in Zandri." or "Choose a destination in the Land of the Dead."
            elseif not nearby and #matches > 0 then
                help = GPS.Connected(zone, matches[1].id) and "Choose a location outside your zone." or "No flight to a matching location."
            end
            if mountRank then help = "Rank " .. mountRank .. " mounts. " .. help end
            LabelSetText(zones .. "MerchantHint", towstring(help))
        end
    end
    showPage(1)
end

local function resetSearch(parent, filter, editing)
    local search = parent .. "Search"
    lastQuery = nil
    TextEditBoxSetText(search, towstring(""))
    filter()
    WindowAssignFocus(search, editing)
end

function Panel.ClearSearch()
    resetSearch(zones, Panel.FilterZones, true)
end

function Panel.PrevPage()
    if matches then showPage(page-1) end
end

function Panel.NextPage()
    if matches then showPage(page+1) end
end

function Panel.ZoneWheel(_, _, delta)
    if delta > 0 then Panel.PrevPage() elseif delta < 0 then Panel.NextPage() end
end

local watchingRanks = false
local function watchRanks(enabled)
    if watchingRanks == enabled then return end
    watchingRanks = enabled
    local listen = enabled and RegisterEventHandler or UnregisterEventHandler
    local events = SystemData.Events
    if events.PLAYER_CAREER_RANK_UPDATED then listen(events.PLAYER_CAREER_RANK_UPDATED, "Waystone.Panel.RefreshRanks") end
    if pickerKind == "M" and events.PLAYER_RENOWN_RANK_UPDATED then
        listen(events.PLAYER_RENOWN_RANK_UPDATED, "Waystone.Panel.RefreshRanks")
    end
end

local function leaveTab()
    if GPS.Travel then actions.HideTravel() end
    watchRanks(false)
    Panel.CancelLocationShare()
    Panel.HideTip()
    actions.StopPickerWait()
    groups, directoryItems, directorySlots, directoryNPCs = nil, nil, nil, nil
    list, matches, lastQuery = nil, nil, nil
    pickerKind, merchantFilter, nearby = nil, nil, nil
end

local function switchTab(key)
    leaveTab()
    WindowSetShowing(zones, false)
    WindowSetShowing(directory, key == "Directory")
    WindowSetShowing(root .. "Travel", key == "Journey")
    WindowSetShowing(root .. "Categories", GPS.Categories ~= nil)
    ButtonSetText(root .. "Categories", towstring(key == "Categories" and "All services" or "Find services"))
    ButtonSetPressedFlag(root .. "Categories", key == "Categories" or key == "Directory")
    WindowSetShowing(root .. "SwitchZone", key == "Destination")
    WindowSetShowing(form, key == "Destination")
    WindowSetShowing(options, key == "Settings")
    WindowSetShowing(confirmations, key == "Confirmations")
    ButtonSetPressedFlag(root .. "Settings", key == "Settings" or key == "Confirmations")
    -- Showing a page can focus its first field. Leave later edits alone.
    releaseFocus()
    for tab in pairs(tabs) do
        WindowSetShowing(root .. tab .. "Line", tab == key)
        ButtonSetPressedFlag(root .. tab, tab == key)
    end
end

local function openPicker(entries, kind)
    list, pickerKind = entries, kind
    detailed = kind == "M" or kind == "Z" or kind == "T" or kind == "E" or kind == "Y"
        or kind == "C" or kind == "R" or kind == "D" or kind == "K" or kind == "X" or kind == "I"
    local history = kind == "History"
    pageSize = history and 5 or detailed and 3 or 7
    WindowSetShowing(zones .. "ClearHistory", history)
    if not history then
        for i = 1, 5 do WindowSetShowing(zones .. "History" .. i, false) end
    end
    WindowSetShowing(zones .. "MyRanks", kind == "M")
    if kind == "M" then
        ButtonSetPressedFlag(zones .. "MyRanksCheck", GPS.settings.myRanks)
        watchRanks(GPS.settings.myRanks)
    elseif kind == "Z" then
        watchRanks(true)
    end
    WindowSetShowing(zones .. "MerchantHint", detailed)
    if detailed then
        WindowSetDimensions(zones .. "MerchantHint", kind == "M" and 282 or 404, 26)
        -- Tunnel directions can use the space normally reserved for gear wards.
        for i = 1, pageSize do
            WindowSetDimensions(zones .. "Merchant" .. i .. "Stock", kind == "X" and 404 or 215, 20)
        end
    else
        for i = 1, 3 do WindowSetShowing(zones .. "Merchant" .. i, false) end
        ButtonSetDisabledFlag(zones .. "Nearest", false)
    end
    if detailed or history then
        for i = 1, 7 do WindowSetShowing(zones .. "Row" .. i, false) end
    end
    WindowSetShowing(form, false)
    WindowSetShowing(zones, true)
    WindowSetShowing(zones .. "Back", kind == nil)
    WindowSetShowing(zones .. "Nearest", kind ~= nil and not history)
    LabelSetText(zones .. "Empty", towstring(history and (#entries == 0 and "No waypoint history yet" or "No matching waypoints")
        or kind == "M" and "No matching merchants"
        or (kind and "No matching locations" or "No matching zones")))
    if not kind then WindowSetShowing(root .. "SwitchZone", false) end
    resetSearch(zones, Panel.FilterZones, false)
end

function Panel.SwitchZone()
    if not zone then return end
    Panel.CancelLocationShare()
    releaseFocus()
    openPicker(GPS.ZoneList(zone))
end

-- Only copy a listing when some of its slots are locked. The full stock
-- stays available for unfiltered searches and shared waypoints.
local function rankedStock(spawns)
    local p, result = GameData.Player, {}
    local cr, rr = p.level, p.Renown and p.Renown.curRank
    if not cr or not rr then return result end
    local slots, fragments = {}, {}
    for _, s in ipairs(spawns) do
        local count, credit = 0, 0
        for _, piece in ipairs(s.ranks) do
            if cr >= piece[2] and rr >= piece[3] then
                count = count+1
                slots[count] = piece[1]
                if s.fragments and string.find(s.fragments, piece[1], 1, true) then
                    credit = credit+1
                    fragments[credit] = piece[1]
                end
            end
        end
        if count == #s.ranks then
            result[#result+1] = s
        elseif count > 0 then
            local partial = {}
            for k,v in pairs(s) do partial[k] = v end
            partial[6] = table.concat(slots, "|", 1, count)
            partial.fragments = credit > 0 and table.concat(fragments, "|", 1, credit) or nil
            if not partial.fragments then partial.ward = nil end
            result[#result+1] = partial
        end
    end
    return result
end

-- Group named spawns by map, current and connected zones first.
local function npcEntries(byZone, kind)
    local entries = {}
    if not byZone then return entries end
    for _, area in ipairs(actions.ZoneList(zone, kind, byZone)) do
        local spawns = byZone[area.id]
        if kind == "M" and GPS.settings.myRanks then spawns = rankedStock(spawns) end
        for _, s in ipairs(spawns) do
            local name = towstring(s[4])
            local stock, ward, slots
            local key = name .. towstring(" ") .. area.name
            if area.id == 191 then key = key .. towstring(" Land of the Dead LotD") end
            if s.mountRank then
                stock = towstring("Rank " .. s.mountRank .. " mounts")
                ward, slots = towstring(s.gold .. " gold"), towstring(s.title)
                key = key .. towstring(" ") .. slots
            elseif s.role then
                stock, ward, slots = towstring(s.role), towstring(""), towstring(s.title)
                key = key .. towstring(" ") .. stock .. towstring(" ") .. slots
            elseif kind == "M" then
                stock = towstring(s[5] .. (s.weapons and " weapons" or ""))
                ward = towstring(s.ward and (s.ward .. " Ward") or (s.scenario and "Scenario" or ""))
                slots = stockText(s[6])
                if s.item then
                    ward = slots
                    slots = towstring(s[5] == s.item and s.currency or s.item)
                    key = key .. towstring(" " .. s.currency)
                end
                key = key .. towstring(" ") .. stock .. towstring(" ") .. ward .. towstring(" ") .. slots
            elseif kind == "C" or kind == "R" then
                stock, ward, slots = towstring(actions.serviceNames[kind]), towstring(""), towstring("")
            end
            if not s.hidden then
                entries[#entries+1] = {id=area.id, spawn=s, name=name, group=area.name, kind=kind,
                    stock=stock, ward=ward, slots=slots, key=wstring.lower(key)}
            end
        end
    end
    return entries
end

local function openNPCs(title, byZone, kind)
    switchTab(kind == "M" and "Merchants" or (kind == "F" and "Flights" or "Categories"))
    LabelSetText(root .. "Zone", towstring(title))
    openPicker(npcEntries(byZone, kind), kind)
end

function Panel.RefreshRanks()
    if pickerKind == "M" then
        list = npcEntries(actions.ServiceLocations("M"), "M")
    elseif pickerKind ~= "Z" then
        return
    end
    lastQuery = nil
    Panel.FilterZones()
end

function Panel.ToggleRanks()
    if pickerKind ~= "M" then return end
    GPS.settings.myRanks = not GPS.settings.myRanks
    ButtonSetPressedFlag(zones .. "MyRanksCheck", GPS.settings.myRanks)
    watchRanks(GPS.settings.myRanks)
    Panel.RefreshRanks()
end

function Panel.Flights()
    if not zone then return end
    openNPCs("Flight masters", actions.ServiceLocations("F"), "F")
end

function Panel.Merchants()
    if not zone then return end
    openNPCs("Gear merchants", actions.ServiceLocations("M"), "M")
end

function Panel.Travel()
    if not zone or not GPS.Travel then return end
    switchTab("Journey")
    LabelSetText(root .. "Zone", towstring("Travel options"))
    actions.ShowTravel()
end

local groupList, serviceList = directory .. "Groups", directory .. "Services"
local allServices = "All services"
local rowHeight, visibleRows = 34, 9
local resultRows = 6
local rowCounts = {}

-- Reuse buttons across groups. Only visible rows count towards the scroll range.
local function showRows(column, entries)
    local isGroup = column == groupList
    local parent = column .. "Rows"
    for i, entry in ipairs(entries) do
        local row = parent .. i
        if not DoesWindowExist(row) then
            CreateWindowFromTemplate(row, isGroup and "WaystoneGroupRow" or "WaystoneServiceRow", parent)
            WindowAddAnchor(row, "topleft", parent, "topleft", isGroup and 9 or 0, (i-1)*rowHeight)
            if isGroup then
                ButtonSetStayDownFlag(row, true)
                WindowSetTintColor(row .. "Selected", 231, 173, 79)
            end
        end
        ButtonSetText(row, isGroup and towstring(entry) or entry.label)
        WindowSetShowing(row, true)
    end
    for i=#entries+1,rowCounts[column] or 0 do WindowSetShowing(parent .. i, false) end
    rowCounts[column] = #entries
    ScrollWindowUpdateScrollRect(column)
    ScrollWindowSetOffset(column, 0)
end

local searchTabs = {
    {kind="F", label=towstring("Flight masters"), group="Flights", key=towstring("flight masters flightmasters flights")},
    {kind="M", label=towstring("Gear merchants"), group="Gear", key=towstring("gear merchants")},
}

-- Search names independently of rank filters. Reuse the eligible spawns
-- until the player clears the search or leaves the directory.
local function directoryNames()
    local byZone, entries = {}, {}
    local function add(kind)
        local title = kind == "M" and "gear merchant" or actions.serviceNames[kind]
        if not title then return end
        local source = towstring((title:gsub("^%l", string.upper)))
        for id, spawns in pairs(actions.ServiceLocations(kind) or {}) do
            local places = byZone[id] or {}
            byZone[id] = places
            for _, s in ipairs(spawns) do
                if not s.hidden then
                    local key = s.id .. ":" .. s[1] .. ":" .. s[2] .. ":" .. s[3]
                    local other = places[key]
                    if not other then
                        local name = towstring(s[4])
                        places[key] = {kind=kind, id=id, spawn=s, name=name, key=wstring.lower(name), source=source}
                    elseif kind == "Z" then
                        other.source = towstring(other.kind == "M" and "Gear & mounts" or "Quartermaster & mounts")
                    end
                end
            end
        end
    end
    for _, tab in ipairs(searchTabs) do add(tab.kind) end
    for _, item in ipairs(directoryItems) do
        local kind = item.kind
        if kind ~= "L" and kind ~= "W" and kind ~= "X" and kind ~= "Z" then add(kind) end
    end
    -- Keep the underlying gear seller or quartermaster preset for shared spawns.
    add("Z")
    for _, area in ipairs(actions.ZoneList(zone, nil, byZone)) do
        for _, entry in pairs(byZone[area.id]) do
            entry.group, entry.rank = area.name, area.rank
            entries[#entries+1] = entry
        end
    end
    table.sort(entries, function(a,b)
        if a.rank ~= b.rank then return a.rank < b.rank end
        if a.key ~= b.key then return a.key < b.key end
        if a.group ~= b.group then return a.group < b.group end
        if a.spawn[1] ~= b.spawn[1] then return a.spawn[1] < b.spawn[1] end
        return a.spawn[2] < b.spawn[2]
    end)
    return entries
end

local function searchDirectory(query)
    matches, pageSize = {}, resultRows
    for _, item in ipairs(directoryItems) do
        if wstring.find(item.key, query, 1, true) then matches[#matches+1] = item end
    end
    for _, tab in ipairs(searchTabs) do
        if wstring.find(tab.key, query, 1, true) and actions.Catalogue(tab.kind) then matches[#matches+1] = tab end
    end
    directoryNPCs = directoryNPCs or directoryNames()
    for _, entry in ipairs(directoryNPCs) do
        if wstring.find(entry.key, query, 1, true) then matches[#matches+1] = entry end
    end
    showPage(1)
end

function Panel.FilterCategories()
    if not directoryItems then return end
    local input = TextEditBoxGetText(directory .. "Search")
    if input == lastQuery then return end
    lastQuery = input
    WindowSetShowing(directory .. "Clear", input ~= towstring(""))
    local query = searchQuery(input)
    if not query or not matches then
        WindowSetShowing(results, query ~= nil)
        WindowSetShowing(groupList, not query)
        WindowSetShowing(serviceList, not query)
        WindowSetShowing(directory .. "GroupTitle", not query)
        WindowSetShowing(directory .. "ServiceTitle", not query)
        WindowSetShowing(directory .. "Rule", not query)
    end
    if query then
        directorySlots = nil
        searchDirectory(query)
        return
    end
    matches, directoryNPCs = nil, nil
    for i, group in ipairs(groups) do
        local row = groupList .. "Rows" .. i
        ButtonSetPressedFlag(row, group == selectedGroup)
        WindowSetShowing(row .. "Selected", group == selectedGroup)
    end
    directorySlots = {}
    for _, item in ipairs(directoryItems) do
        if selectedGroup == allServices or item.group == selectedGroup then
            directorySlots[#directorySlots+1] = item
        end
    end
    showRows(serviceList, directorySlots)
end

function Panel.ClearCategories()
    resetSearch(directory, Panel.FilterCategories, true)
end

function Panel.Categories()
    if not zone or not GPS.Categories then return end
    switchTab("Directory")
    LabelSetText(root .. "Zone", towstring("Service directory"))
    groups, directoryItems = {}, {}
    local index = {}
    for _, category in ipairs(GPS.Categories) do
        local kind, label, group = category[1], towstring(category[2]), category[3]
        if (kind ~= "K" and kind ~= "Y") or actions.ServiceLocations(kind, true) then
            if not index[group] then
                groups[#groups+1] = group
                index[group] = #groups
            end
            local key = wstring.lower(label)
            if kind == "W" then key = key .. towstring(" guildhouse guild house guildhall") end
            if kind == "S" then key = key .. towstring(" surnames last names lastnames") end
            directoryItems[#directoryItems+1] = {kind=kind, label=label, key=key, group=group}
        end
    end
    groups[#groups+1] = allServices
    index[allServices] = #groups
    selectedGroup = index[selectedGroup] and selectedGroup or groups[1]
    showRows(groupList, groups)
    local skip = index[selectedGroup] - visibleRows
    if skip > 0 then ScrollWindowSetOffset(groupList, skip*rowHeight) end
    resetSearch(directory, Panel.FilterCategories, false)
end

local function activeRow()
    return tonumber(SystemData.ActiveWindow.name:match("(%d+)$"))
end

function Panel.ChooseGroup()
    local group = groups and groups[activeRow()]
    if not group then return end
    selectedGroup = group
    resetSearch(directory, Panel.FilterCategories, false)
end

local function chooseCategory(item)
    if not zone or not item then return end
    local locations = actions.ServiceLocations(item.kind)
    if not locations then Panel.Categories(); return end
    openNPCs(item.kind == "E" and "Weekly heralds" or item.label, locations, item.kind)
end

function Panel.ChooseCategory()
    if directorySlots then chooseCategory(directorySlots[activeRow()]) end
end

function Panel.FirstCategory()
    if directoryItems and matches then Panel.ChooseFirst()
    elseif directorySlots then chooseCategory(directorySlots[1]) end
end

function Panel.Back()
    if pickerKind and pickerKind ~= "F" and pickerKind ~= "M" and pickerKind ~= "History" then
        Panel.Categories()
    else
        Panel.Destination()
    end
end

local function tryNearest(x, y)
    if not pickerKind or GameData.Player.zone ~= zone then return end
    local ok, reason
    if pickerKind == "F" then
        ok, reason = actions.SetNearestFlight(x, y, {source="Waystone", close=true})
    elseif nearby then
        ok, reason = actions.SetNearestPreset(matches, x, y, {source="Waystone", close=true})
    else
        return
    end
    if ok or reason then
        actions.StopPickerWait()
        if not ok then TextLogAddEntry("Chat", 0, towstring(reason)) end
    elseif not awaitingPosition then
        awaitingPosition = true
        showWaiting(true)
        RegisterEventHandler(SystemData.Events.PLAYER_POSITION_UPDATED, "Waystone.Panel.OnPosition")
    end
end

function Panel.Nearest()
    if awaitingPosition then actions.StopPickerWait(); return end
    actions.CancelNearest()
    tryNearest()
end

function Panel.OnPosition(x, y)
    if awaitingPosition then tryNearest(x, y) end
end

local function selectRow(index, share)
    if pending or not matches or not index or index < 1 or index > pageSize then return end
    local entry = matches[(page-1)*pageSize + index]
    if not entry then return end
    if entry.label then chooseCategory(entry); return end
    if share and (entry.spawn or entry.saved) then
        Panel.HideTip()
        releaseFocus()
        actions.Links.InsertRow(entry)
        return
    end
    if entry.saved then
        actions.Links.Recall(entry.saved, true)
        return
    elseif entry.spawn then
        local ok, reason = actions.SetPreset(entry.kind, entry.id, entry.spawn, {source="Waystone", close=true})
        if not ok then TextLogAddEntry("Chat", 0, towstring(reason)) end
        return
    end
    if entry.id ~= destinationZone then
        destinationZone = entry.id
        local point = GPS.GetWaypoint()
        fill(point and point.zone == entry.id and point or nil)
    end
    Panel.Destination()
end

local function shiftClick(flags)
    return flags and SystemData.ButtonFlags and flags == SystemData.ButtonFlags.SHIFT
end

function Panel.ChooseZone(flags)
    selectRow(activeRow(), shiftClick(flags))
end

function Panel.ChooseFirst()
    selectRow(1)
end

function Panel.Clear()
    if not zone then return end
    Panel.CancelLocationShare()
    releaseFocus()
    actions.ClearWaypoint()
end

function Panel.Share()
    releaseFocus()
    if GPS.Share() then Panel.Close() end
end

function Panel.ShareOnMove(x, y)
    if not shareZone or not x or not y or (x == 0 and y == 0) then return end
    local id = shareZone
    Panel.CancelLocationShare()
    if not pending and GameData.Player.zone == id then actions.ShareLocation(x, y) end
end

function Panel.ShareLocation()
    if pending then return end
    if shareZone then Panel.CancelLocationShare(); return end
    Panel.HideTip()
    if zone then releaseFocus() end
    if actions.ShareLocation() ~= nil then return end
    shareZone = GameData.Player.zone
    RegisterEventHandler(SystemData.Events.PLAYER_POSITION_UPDATED, "Waystone.Panel.ShareOnMove")
    RegisterEventHandler(SystemData.Events.PLAYER_ZONE_CHANGED, "Waystone.Panel.CancelLocationShare")
    local message = "Take a step to share your location."
    if zone and WindowGetShowing(form) then
        ButtonSetText(form .. "Here", towstring("Cancel"))
        hint(message)
    else
        TextLogAddEntry("Chat", 0, towstring(message))
    end
end

local function number(text, pattern)
    local _, _, value = wstring.find(towstring(text), towstring(pattern))
    return tonumber(value)
end

local function coordinates()
    local first = TextEditBoxGetText(form .. "X")
    local _, _, x, y = wstring.find(first, towstring("^%s*(%d+%.?%d*)%s*,%s*(%d+%.?%d*)%s*$"))
    if not x then
        _, _, x, y = wstring.find(first, towstring("^%s*(%d+%.?%d*)%s+(%d+%.?%d*)%s*$"))
    end
    if x then return tonumber(x), tonumber(y) end
    local pattern = "^%s*(%d+%.?%d*)%s*$"
    return number(first, pattern), number(TextEditBoxGetText(form .. "Y"), pattern)
end

function Panel.Submit()
    if not zone or not WindowGetShowing(form) then return end
    if zone ~= GameData.Player.zone then Panel.Close(); return end
    local x, y = coordinates()
    if not x then hint("Enter an X coordinate, for example 32.5.", "X"); return end
    if not y then hint("Enter a Y coordinate, for example 18.", "Y"); return end
    local label = TextEditBoxGetText(form .. "Name")
    local height
    if npc then
        if not wstring.find(label, towstring("%S")) then hint("Enter the NPC's name.", "Name"); return end
        local input = TextEditBoxGetText(form .. "Height")
        if not wstring.find(input, towstring("^%s*$")) then
            height = number(input, "^%s*(%d+)%s*$")
            if not height or height > 65535 then hint("Enter a height from 0 to 65535.", "Height"); return end
        end
    end
    local current = GPS.GetWaypoint()
    x, y = actions.InputCoordinates(x, y)
    if not x then hint(y, "X"); return end
    if current and current.fromMap and not current.name and current.zone == destinationZone and not npc
        and math.abs(current.x-x) < 0.01 and math.abs(current.y-y) < 0.01 then
        -- A label edit keeps the native pin, even at the edge of a cropped city.
        actions.LabelActive(label)
        Panel.Close()
        return
    end
    if current and current.zone == destinationZone and current.height == height
        and current.x == x and current.y == y and current.name == label then
        -- Reopening a tagged NPC must keep its custom label and one-shot chime.
        Panel.Close()
        return
    end
    local ok, reason = actions.SetWaypoint(destinationZone, x, y, label, height, npc, {source="Waystone", close=true})
    if not ok then hint(reason, "X") end
end

function Panel.Destination()
    switchTab("Destination")
    LabelSetText(root .. "Zone", GPS.ZoneName(destinationZone))
    actions.RefreshActive()
end

function Panel.Settings()
    switchTab("Settings")
    LabelSetText(root .. "Zone", towstring("Settings"))
    refreshSettings()
end

function Panel.Confirmations()
    switchTab("Confirmations")
    LabelSetText(root .. "Zone", towstring("Confirmations"))
    for row in pairs(prompts) do
        ButtonSetPressedFlag(confirmations .. row .. "Check", GPS.settings["confirm" .. row])
    end
end

local function initialize()
    CreateWindow(root, false)
    if not DoesWindowExist(root) then return false end
    LabelSetText(root .. "Heading", towstring("Waystone"))
    for _, mod in ipairs(ModulesGetData and ModulesGetData() or {}) do
        if tostring(mod.name) == "Waystone" and mod.version then
            LabelSetText(root .. "Version", towstring("v" .. tostring(mod.version)))
            break
        end
    end
    ButtonSetText(root .. "SwitchZone", towstring("Zones"))
    ButtonSetText(zones .. "Back", towstring("Back"))
    ButtonSetText(zones .. "ClearHistory", towstring("Clear history"))
    LabelSetText(directory .. "GroupTitle", towstring("GROUPS"))
    LabelSetText(directory .. "ServiceTitle", towstring("SERVICES"))
    LabelSetText(directory .. "Caption", towstring("Search all"))
    LabelSetText(results .. "Empty", towstring("No matching services or NPCs"))
    ButtonSetText(results .. "Prev", towstring("Previous"))
    ButtonSetText(results .. "Next", towstring("Next"))
    -- Search results share the History template but need room for long NPC names.
    for i = 1, resultRows do
        local row = results .. "Row" .. i
        LabelSetFont(row .. "Name", "font_clear_small_bold", 0)
        WindowSetDimensions(row .. "Name", 251, 22)
        WindowSetDimensions(row .. "Group", 145, 22)
    end
    ButtonSetText(directory .. "Clear", towstring("x"))
    LabelSetText(zones .. "Caption", towstring("Search"))
    ButtonSetText(zones .. "Clear", towstring("x"))
    ButtonSetText(zones .. "Prev", towstring("Previous"))
    ButtonSetText(zones .. "Next", towstring("Next"))
    ButtonSetText(zones .. "Nearest", towstring("Nearest"))
    LabelSetText(zones .. "MyRanksText", towstring("My CR/RR"))
    for i = 1, pageSize do ButtonSetStayDownFlag(zones .. "Row" .. i, true) end
    ButtonSetStayDownFlag(root .. "Settings", true)
    for key, label in pairs(tabs) do
        ButtonSetText(root .. key, towstring(label))
        ButtonSetStayDownFlag(root .. key, true)
    end
    LabelSetText(form .. "Coordinates", towstring("LOCATION"))
    LabelSetText(form .. "NpcText", towstring("NPC spawn"))
    for _, key in ipairs({"X", "Y", "Height"}) do
        LabelSetText(form .. key .. "Label", towstring(key))
    end
    ButtonSetText(form .. "Clear", towstring("Clear"))
    ButtonSetText(form .. "History", towstring("History"))
    ButtonSetText(form .. "Share", towstring("Share"))
    ButtonSetText(form .. "Here", hereLabel)
    ButtonSetText(form .. "Go", towstring("Set destination"))
    LabelSetText(options .. "Size", towstring("Arrow size"))
    ButtonSetText(options .. "Smaller", towstring("-"))
    ButtonSetText(options .. "Larger", towstring("+"))
    for key, caption in pairs(choices) do
        LabelSetText(options .. key .. "Text", towstring(caption))
    end
    ButtonSetText(options .. "Defaults", towstring("Defaults"))
    ButtonSetText(options .. "Confirmations", towstring("Confirmations"))
    ButtonSetText(options .. "Done", towstring("Done"))
    LabelSetText(confirmations .. "Heading", towstring("ASK BEFORE"))
    for row, copy in pairs(prompts) do
        LabelSetText(confirmations .. row .. "Text", towstring(copy[1]))
        LabelSetText(confirmations .. row .. "Hint", towstring(copy[2]))
    end
    ButtonSetText(confirmations .. "Back", towstring("Back"))
    ButtonSetText(confirmations .. "Done", towstring("Done"))
    return true
end

local function showPanel(pageHandler)
    if pending then return end
    if not DoesWindowExist(root) and not initialize() then return end
    if not zone then
        zone = GameData.Player.zone
        local point = GPS.GetWaypoint()
        if point and point.waiting then point = nil end
        destinationZone = point and point.zone or zone
        WindowSetDimensions(root, 480, 606)
        fill(point)
        RegisterEventHandler(SystemData.Events.PLAYER_ZONE_CHANGED, "Waystone.Panel.Close")
    end
    WindowSetShowing(root, true)
    -- A freshly created panel can show its popup layer before any dialog exists.
    WindowSetShowing(root .. "Shade", false)
    pageHandler()
end

function Panel.Open(settings)
    showPanel(settings == true and Panel.Settings or Panel.Destination)
end

local function comparisonRow(row, caption, point, x, y)
    LabelSetText(row .. "Caption", towstring(caption))
    LabelSetText(row .. "Name", point.label or point.npcName or point.name or towstring("Map location"))
    LabelSetText(row .. "Zone", GPS.ZoneName(point.zone))
    LabelSetText(row .. "Coords", formatCoordinates(x, y))
end

local dragX, dragY
function Panel.ConfirmMoving(moving)
    local x, y = WindowGetScreenPosition(confirm)
    if moving then
        dragX, dragY = x, y
        return
    end
    if dragX and (math.abs(x-dragX) > 3 or math.abs(y-dragY) > 3) then
        local scale = WindowGetScale("Root")
        GPS.settings.confirmPosition = {x=x/scale, y=y/scale}
    end
    dragX, dragY = nil, nil
end

local function positionConfirm(height)
    WindowSetDimensions(confirm, 480, height)
    WindowClearAnchors(confirm)
    local pos = GPS.settings.confirmPosition
    if type(pos) == "table" and type(pos.x) == "number" and type(pos.y) == "number" then
        local w, h = WindowGetDimensions("Root")
        WindowAddAnchor(confirm, "topleft", "Root", "topleft",
            math.max(0, math.min(pos.x, w-480)), math.max(0, math.min(pos.y, h-height)))
    else
        WindowAddAnchor(confirm, "center", zone and root or "Root", "center", 0, 0)
    end
end

function actions.CanRequest()
    return not pending and not awaitingPosition
end

local function ask(question, action, callback, incoming, current)
    -- Never change the destination behind a button the player is about to press.
    if pending then return false, "Finish the open Waystone prompt first." end
    if not DoesWindowExist(confirm) then CreateWindow(confirm, false) end
    if not DoesWindowExist(confirm) then return false, "Could not open the Waystone prompt." end
    actions.CancelNearest()
    if zone then
        Panel.HideTip()
        releaseFocus()
    end
    local both = current ~= nil and incoming ~= nil
    local height = both and 152 or ((current or incoming) and 76 or 0)
    positionConfirm(188 + height)
    WindowSetShowing(confirm .. "Compare", height > 0)
    WindowSetShowing(confirm .. "Divider", both)
    WindowSetShowing(confirm .. "Current", height > 0)
    WindowSetShowing(confirm .. "Incoming", both)
    if height > 0 then
        WindowSetDimensions(confirm .. "Compare", 480, height)
    end
    if current then comparisonRow(confirm .. "Current", "CURRENT", current, current.x, current.y) end
    if incoming then
        if both then LabelSetTextColor(confirm .. "IncomingCaption", 255, 207, 117) end
        local caption = incoming.source == "Chat" and "SHARED" or (incoming.source == "Addon" and "ADDON" or "DESTINATION")
        comparisonRow(confirm .. (current and "Incoming" or "Current"), caption, incoming, incoming.mapX, incoming.mapY)
    end
    LabelSetText(confirm .. "Heading", towstring("Waystone"))
    LabelSetText(confirm .. "Question", towstring(question))
    ButtonSetText(confirm .. "Cancel", towstring(current and "Keep current" or "Cancel"))
    ButtonSetText(confirm .. "Accept", towstring(action))
    pending, proposal = callback, incoming
    WindowSetShowing(confirm, true)
    if zone then WindowSetShowing(root .. "Shade", WindowGetShowing(confirm) == true) end
    return true
end

function actions.ConfirmWaypoint(point, accept, chatLink)
    if point.automatic and not pending then return accept() end
    local current = GPS.GetWaypoint()
    local key = (chatLink and "confirmChat" or "confirm") .. (current and "Replace" or "Set")
    if not pending and not point.addonId and not GPS.settings[key] then return accept() end
    if current then return ask("Replace your current waypoint?", "Replace", accept, point, current) end
    return ask("Set this waypoint?", "Set waypoint", accept, point)
end

function actions.ConfirmClear(accept, immediate)
    local function clear()
        accept()
        if zone and WindowGetShowing(form) then fill(nil) end
    end
    if immediate and not pending then return clear() end
    return ask("Clear your current waypoint?", "Clear waypoint", clear, nil, GPS.GetWaypoint())
end

function actions.PendingPin()
    if proposal and proposal.pinId then return proposal.pinId, proposal.zone, proposal.mapX, proposal.mapY end
end

function actions.RenamePending(label, pinId, addonId)
    if not addonId or not proposal or proposal.pinId ~= pinId or proposal.addonId ~= addonId then return false end
    proposal.label = label
    local row = GPS.GetWaypoint() and "Incoming" or "Current"
    LabelSetText(confirm .. row .. "Name", label or proposal.npcName or towstring("Map location"))
    return true
end

local function dismiss()
    pending, proposal = nil, nil
    WindowSetShowing(confirm, false)
    if zone then WindowSetShowing(root .. "Shade", false) end
end

function Panel.CancelConfirm()
    if not pending then return end
    dismiss()
    Panel.CancelLocationShare()
end

function Panel.AcceptConfirm()
    if not pending then return end
    local callback = pending
    dismiss()
    local ok, reason = callback()
    if not ok and reason then TextLogAddEntry("Chat", 0, towstring(reason)) end
end

local function historyRows()
    local entries = {}
    for _, p in ipairs(GPS.settings.history) do
        local coords = formatCoordinates(actions.Links.Coordinates(p))
        local area, source = GPS.ZoneName(p.zone), towstring("via " .. p.source)
        local name = p.label or p.name or towstring("Waypoint")
        local key = name .. towstring(" ") .. area .. towstring(" ") .. source .. towstring(" ") .. coords
        if p.name and p.name ~= name then key = key .. towstring(" ") .. p.name end
        entries[#entries+1] = {saved=p, name=name, group=area, source=source, coords=coords, key=wstring.lower(key)}
    end
    return entries
end

local function openHistory()
    switchTab("History")
    LabelSetText(root .. "Zone", towstring("Waypoint history"))
    openPicker(historyRows(), "History")
end

function Panel.History()
    showPanel(openHistory)
end

function actions.HistoryChanged()
    if pickerKind ~= "History" then return end
    list, lastQuery = historyRows(), nil
    LabelSetText(zones .. "Empty", towstring(#list == 0 and "No waypoint history yet" or "No matching waypoints"))
    Panel.FilterZones()
end

function Panel.ClearHistory()
    if pickerKind ~= "History" or #GPS.settings.history == 0 then return end
    ask("Clear this character's history?", "Clear history", function()
        GPS.settings.history = {}
        actions.HistoryChanged()
    end)
end

function Panel.OnHidden()
    if not zone then return end
    Panel.CancelConfirm()
    leaveTab()
    selectedGroup = nil
    zone = nil
    releaseFocus()
    UnregisterEventHandler(SystemData.Events.PLAYER_ZONE_CHANGED, "Waystone.Panel.Close")
end

function Panel.Close()
    if not zone then return end
    Panel.OnHidden()
    WindowSetShowing(root, false)
end

function Panel.Toggle()
    if zone then Panel.Close() else Panel.Open(false) end
end

local icon = "WaystoneLauncher"
local press, tipOwner

local function showTip(name, text)
    if Tooltips and Tooltips.CreateTextOnlyTooltip and Tooltips.AnchorTooltip and Tooltips.ANCHOR_WINDOW_BOTTOM then
        tipOwner = name
        Tooltips.CreateTextOnlyTooltip(name, towstring(text))
        Tooltips.AnchorTooltip(Tooltips.ANCHOR_WINDOW_BOTTOM)
    end
end

function Panel.IconTip()
    showTip(icon, "Click to open Waystone or right-click for shortcuts.")
end

local helpText = {
    Settings="Waystone Settings",
    SwitchZone="Choose the zone for your coordinates.",
    Journey="Compare travel options for the active waypoint.",
    TravelRoute="Estimated from straight-line distances and likely landing points.",
    Categories="Find services, trainers and merchants for your side.",
    Flights="Choose a friendly flight master by name or zone.",
    Merchants="Find a seller by set, ward, slot or weapon type.",
    ZonesMyRanks="Filter by your career rank and renown rank only.",
    FormCoordinates="Enter 37 63 or 37000 63000 for the same spot.",
    FormNpc="Enter the NPC's exact name to mark it on hover.",
    FormHeightLabel="Enter a height to see the jewel and flames before you hover.",
    FormTracking="Your final destination stays here throughout the trip.",
    FormShare="Put a waypoint link in your chat box.",
    FormHere="Put a link to your current location in chat.",
    OptionsSize="Use minus or plus to preview the arrow size.",
    OptionsLauncher="Type /way settings to restore the compass if you hide it.",
    OptionsLocked="Prevent accidental dragging of the arrow.",
    OptionsClickThrough="Let clicks and camera drags pass through the arrow and its nameplate.",
    OptionsEta="Estimate time left from your speed toward the waypoint.",
    OptionsTrail="Show a dotted line to the arrow's target on the zone map and minimap.",
    OptionsGem="Show a jewel above the NPC when you get within 120 feet.",
    OptionsFlames="Mark the NPC's feet with blue flames when its height is known.",
    OptionsChime="Play a sound once when Waystone marks the NPC.",
    OptionsMMNavigator="Accept waypoints from addons that check for MMNavigator.",
    OptionsConfirmations="Choose when Waystone asks before changing your waypoint.",
    OptionsDefaults="Reset this character's settings and turn off MMNavigator compatibility.",
}

local searchHelp = {
    M="Try Havoc shoulders, Officer Ward or Fortress shield.",
    Z="Search by seller or zone, or enter a rank or price to switch mounts.",
    T="Try Talisman Making or Apothecary.",
    E="Search for RvR or Dungeon to find the right rewards.",
    Y="Only active events with known heralds appear here.",
    I="Talk to a Rally Master to set your bind point.",
    X="The zone on the right is where you enter the tunnel.",
    R="Try Fortress to find renown trainers at forts.",
}

function Panel.Help()
    if not Tooltips then return end
    local name = SystemData.ActiveWindow.name
    local key = string.sub(name, #root+1)
    local text = helpText[key]
    if key == "FormHere" and shareZone then
        text = "Stop waiting for your position."
    elseif key == "ZonesCaption" and pickerKind then
        text = "Shift-click a result to put its link in chat."
    elseif key == "FormNameLabel" then
        text = npc and "Enter the name exactly as it appears above the NPC." or "Leave this blank to display the coordinates."
    elseif key == "ZonesMerchantHint" then
        text = searchHelp[pickerKind] or "Keep services appear only at active keeps your side holds."
    elseif key == "ZonesNearest" then
        if awaitingPosition then text = "Stop waiting for your position and return to the search."
        elseif pickerKind == "F" then text = "Track the nearest flight master until the next loading screen."
        elseif pickerKind == "X" then text = "Find the closest matching tunnel entrance in this zone."
        elseif pickerKind == "Z" then text = "Nearest uses your highest mount rank unless you enter a rank or price."
        else text = "Find the closest match, including flights when needed." end
    elseif matches and (key:find("^ZonesMerchant%d") or key:find("^ZonesRow%d")) then
        local entry = matches[(page-1)*pageSize + tonumber(key:match("(%d+)$"))]
        local s = entry and entry.spawn
        if s and s.fragments then
            text = towstring(s.ward .. " Ward credit from ") .. stockText(s.fragments) .. towstring(".")
        elseif entry and entry.rank == 2 then
            text = "You can travel to this zone without a flight."
        end
    end
    if text then showTip(name, text) end
end

function Panel.HideTip()
    if tipOwner and Tooltips and Tooltips.ClearTooltip and Tooltips.curMouseOverWindow == tipOwner then
        Tooltips.ClearTooltip()
    end
    tipOwner = nil
end

function actions.RefreshLauncher()
    if GPS.settings.launcher and not DoesWindowExist(icon) then CreateWindow(icon, false) end
    if not GPS.settings.launcher then
        if press and press.name == icon then press = nil end
        Panel.HideTip()
    end
    if DoesWindowExist(icon) then WindowSetShowing(icon, GPS.settings.launcher) end
end

-- Native movable windows move on clicks too. Restore the anchor unless dragged.
local function beginPress(name, movable)
    local x, y = WindowGetScreenPosition(name)
    local mouse = SystemData.MousePosition or {}
    press = {name=name, movable=movable, x=x, y=y, mx=mouse.x, my=mouse.y}
    if movable and WindowGetAnchorCount(name) == 1 then press.anchor = {WindowGetAnchor(name, 1)} end
end

local function moved(a, b)
    return a and b and math.abs(a-b) > 4
end

local function clicked(name)
    local start = press
    press = nil
    if not start or start.name ~= name then return false end
    if start.movable then WindowSetMoving(name, false) end
    Panel.HideTip()
    local x, y = WindowGetScreenPosition(name)
    local mouse = SystemData.MousePosition or {}
    if moved(start.x, x) or moved(start.y, y) or moved(start.mx, mouse.x) or moved(start.my, mouse.y) then return end
    local a = start.anchor
    if a then
        WindowClearAnchors(name)
        WindowAddAnchor(name, a[1], a[3], a[2], a[4], a[5])
    end
    return true
end

function Panel.IconDown() beginPress(icon, true) end
function Panel.ArrowDown() beginPress("WaystoneWindow", not GPS.settings.locked) end

function Panel.IconUp()
    if clicked(icon) then Panel.Toggle() end
end

function Panel.ArrowUp()
    if clicked("WaystoneWindow") then Panel.Open(false) end
end

local function openWaypoint() Panel.Open(false) end
local function openFlights() showPanel(Panel.Flights) end
local function openMerchants() showPanel(Panel.Merchants) end
local function openTravel() showPanel(Panel.Travel) end
local function openCategories() showPanel(Panel.Categories) end
local function openSettings() Panel.Open(true) end

local function addClear(menu, point)
    menu.AddMenuItem(towstring("Clear waypoint"), actions.MenuClear(), not point, true)
end

local function addShare(menu, point)
    menu.AddMenuItem(towstring("Share waypoint"), GPS.Share,
        not point or not actions.Links or not actions.Links.Ready(), true)
end

function Panel.ArrowMenu()
    if GPS.settings.clickthrough then return end
    local menu = EA_Window_ContextMenu
    if not menu then openWaypoint(); return end
    menu.CreateContextMenu("WaystoneWindow")
    local point = GPS.GetWaypoint()
    addClear(menu, point)
    addShare(menu, point)
    menu.AddMenuItem(towstring("History"), Panel.History, false, true)
    menu.Finalize()
end

function Panel.IconMenu()
    Panel.HideTip()
    local menu = EA_Window_ContextMenu
    if not menu then openSettings(); return end
    menu.CreateContextMenu(icon)
    menu.AddMenuItem(towstring("Waypoint"), openWaypoint, false, true)
    menu.AddMenuItem(towstring("Flights"), openFlights, false, true)
    menu.AddMenuItem(towstring("Gear"), openMerchants, false, true)
    if GPS.Travel then menu.AddMenuItem(towstring("Travel"), openTravel, false, true) end
    if GPS.Categories then menu.AddMenuItem(towstring("Find services"), openCategories, false, true) end
    menu.AddMenuItem(towstring("Settings"), openSettings, false, true)
    menu.AddMenuDivider()
    menu.AddMenuItem(towstring(shareZone and "Cancel location share" or "Share current location"),
        Panel.ShareLocation, not actions.Links or not actions.Links.Ready(), true)
    local point = GPS.GetWaypoint()
    addShare(menu, point)
    addClear(menu, point)
    menu.AddMenuItem(towstring("History"), Panel.History, false, true)
    menu.Finalize()
end
