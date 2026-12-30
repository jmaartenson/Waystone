-- Each crossing has a usable entrance and a separate landing in full-grid units.
local GPS = Waystone
local routes = GPS.PlayerActions.Routes
local origins = routes.origins
local garden = 413
local landings = {
    [7] = {[98845]={1,38519,36534}, [99667]={1,27026,40362}, [100132]={1,16114,41241}},
    [1] = {[98845]={7,45367,36211}, [99667]={7,32166,42350}, [100132]={7,24255,32545}},
    [8] = {[98845]={2,37294,53000}, [99667]={2,24088,60935}, [100132]={2,27203,46852}},
    [2] = {[98845]={8,27055,26137}, [99667]={8,20835,23728}, [100132]={8,18541,14976}},
    [3] = {[71000]={3,41876,36176}, [71001]={3,5993,24202}},
    [9] = {[98845]={9,18723,53940}, [99667]={9,51311,9463}},
    [201] = {{207,45960,11794}, {207,24047,17980}},
}

-- Only the portal itself joins two separate scenes. A room and its deck
-- share a map, so restrict indoor entrances to the correct side of the door.
local guilds = {
    [1]={city=162, room=62, bounds={30600,34100,33340,36100},
        portals={
            {45771,22082,8684,"Altdorf Portal",dest=162,landing={27409,30953}},
            {45848,22381,8679,"Karaz-a-Karak Portal",dest=62,landing={11719,22090}},
        },
        street={33293,34927,10953,"Exit to Military District",objectName="War Room Exit",rise=120},
        outside={33479,34914}, inside={33206,34938},
        outbound={16615,49518,28012,"Everpeak Aqshy Conduit"},
        inbound={31668,35331,10990,"Altdorf Aqshy Conduit"},
        roomLanding={31667,35254}, hallLanding={16681,49516}},
    [2]={city=161, room=61, bounds={27200,23000,30300,26095},
        portals={
            {40826,22086,8684,"Inevitable City Portal",dest=161,landing={27305,30446}},
            {40763,21776,8679,"Karak Eight Peaks Portal",dest=61,landing={27867,36733}},
        },
        street={28798,26065,10288,"Exit to Big Bosses Hall",objectName="WAAAGH! Room",rise=120},
        outside={28806,26258}, inside={28794,25880},
        outbound={30193,25151,20386,"Eight Peaks Chaos Rift"},
        inbound={27887,25025,nil,"Viper Pit Chaos Rift"},
        roomLanding={27979,24976}, hallLanding={30107,25149}, fromDeck={28667,23855}},
}

local verbs = {gate="Enter the guild hall", exit="Leave the guild hall", street="Use the door",
    portal="Use the portal", tunnel="Use the tunnel"}
local function add(list, zone, entry, dest, landing, kind, requires, arrives)
    local a,b = origins[zone],origins[dest]
    local instruction = "Use the "..entry[4]
    if kind=="gate" then instruction="Enter "..entry[4]
    elseif kind=="street" then instruction=entry[4]
    elseif kind=="exit" then instruction=verbs.exit
    elseif kind=="tunnel" and entry[4]=="Cave" then instruction="Use the cave" end
    list[#list+1] = {zone=zone, entry=entry, dest=dest, kind=kind, requires=requires, arrives=arrives,
        instruction=instruction, action=verbs[kind], x=a[1]+entry[1], y=a[2]+entry[2], tx=b[1]+landing[1], ty=b[2]+landing[2]}
end

local function guildRoutes(side,g)
    local city,room = g.city,g.room
    local primary,secondary = routes.halls[city],routes.halls[room]
    local hall = primary.inside
    local doors = GPS.Services.W[side]
    local gate = doors[room][1]
    local list = {guild=g}
    add(list,room,secondary.toRoom,room,g.fromDeck or secondary.portal,"portal","deck","room")
    add(list,room,secondary.portal,room,secondary.arrival,"portal","room","deck")
    add(list,room,gate,room,g.inside,"gate","outside","room")
    add(list,room,g.street,room,g.outside,"street","room","outside")
    add(list,city,doors[city][1],hall,primary.arrival,"gate")
    add(list,hall,primary.exit,city,doors[city][1],"exit")
    add(list,hall,g.outbound,room,g.roomLanding,"portal",nil,"room")
    add(list,room,g.inbound,hall,g.hallLanding,"portal","room")
    for _,portal in ipairs(g.portals) do
        portal.rise = 120
        add(list,garden,portal,portal.dest,portal.landing,"portal",nil,"outside")
    end
    g.zones = {[city]=true,[room]=true,[hall]=true}
    g.area,g.links = gate.enterArea,list
end

local tunnels = {}
for side,g in ipairs(guilds) do
    guildRoutes(side,g)
    local byZone = {}
    tunnels[side] = byZone
    for zone,spawns in pairs(GPS.Services.X[side]) do
        local list = {}
        byZone[zone] = list
        for _,entry in ipairs(spawns) do
            local exits = landings[zone]
            local dest = exits and exits[zone == 201 and side or entry.id]
            if dest then add(list,zone,entry,dest[1],{dest[2],dest[3]},"tunnel") end
        end
    end
end

local function distance(x,y,tx,ty)
    return math.sqrt((x-tx)^2+(y-ty)^2)/12
end

-- Check access once per search, never once per merchant.
function routes.GuildZones(zone,blocked)
    local g = guilds[tonumber(GameData.Player.realm)]
    if g and g.zones[zone] and routes.guildAccess() and (blocked or routes.inactiveSite())~=g.city then
        return g.zones
    end
end

-- Relax each reachable entrance once, in cost order. The first step is all
-- the arrow needs. Reuse the same costs across a whole list of destinations.
local function solve(list,zone,x,y,stage,closed)
    if list.zone==zone and list.x==x and list.y==y and list.stage==stage and list.closed==closed then return list end
    list.zone,list.x,list.y,list.stage,list.closed = zone,x,y,stage,closed
    for _,edge in ipairs(list) do
        edge.cost,edge.first,edge.done = math.huge,nil,false
    end
    local publicOnly = stage=="public"
    local cost,first = 0,nil
    while true do
        local nextEdge
        for _,edge in ipairs(list) do
            if not edge.done then
                if edge.zone==zone and (not edge.requires or edge.requires==stage)
                    and (not publicOnly or edge.zone==garden)
                    and (not closed or edge.dest==list.guild.room) then
                    local total = cost + distance(x,y,edge.x,edge.y) + 80
                    if total < edge.cost then edge.cost,edge.first = total,first or edge end
                end
                if edge.first and (not nextEdge or edge.cost<nextEdge.cost) then nextEdge=edge end
            end
        end
        if not nextEdge then break end
        nextEdge.done=true
        zone,x,y,stage=nextEdge.dest,nextEdge.tx,nextEdge.ty,nextEdge.arrives
        cost,first=nextEdge.cost,nextEdge.first
    end
    return list
end

function routes.From(zone,x,y,halls)
    local side=tonumber(GameData.Player.realm)
    local list=tunnels[side] and tunnels[side][zone]
    if list then return solve(list,zone,x,y) end
    local g=guilds[side]
    if not g or (zone~=garden and not g.zones[zone]) then return end
    local stage
    if not routes.guildAccess() then
        if zone~=garden then return end
        stage="public"
    elseif zone==g.room then
        stage=routes.onDeck(zone,x,y) and "deck" or routes.inArea(zone,g.area) and "room" or "outside"
    end
    local closed
    if halls then closed=not halls[g.city] and g.city
    else closed=routes.inactiveSite()==g.city and g.city end
    if not closed or zone==g.room or zone==garden then return solve(g.links,zone,x,y,stage,closed) end
end

function routes.Best(paths,zone,x,y,best)
    local step
    -- Room and street share a scene. Only a walk that finishes on the
    -- destination's side of the door can reach it without another crossing.
    local g=paths.guild
    local checkRoom=g and zone==g.room
    local inside
    if checkRoom then
        local b,o=g.bounds,origins[zone]
        local gx,gy=x-o[1],y-o[2]
        inside=gx>=b[1] and gy>=b[2] and gx<=b[3] and gy<=b[4]
        if paths.zone==zone and (paths.stage=="room")~=inside then best=math.huge end
    end
    for _,edge in ipairs(paths) do
        if edge.cost < best and GPS.Connected(edge.dest,zone)
            and (not checkRoom or (edge.arrives=="room")==inside) then
            local cost=edge.cost + distance(edge.tx,edge.ty,x,y)
            if cost < best then best,step=cost,edge.first end
        end
    end
    return best,step
end
