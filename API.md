# Waystone API

## Optional dependency

Add this inside `<Dependencies>` in your addon's `.mod` file.

```xml
<Dependency name="Waystone" optional="true" forceEnable="false" />
```

Check for Waystone and the function you need before calling it. Replace `GateGuide` in the examples with your addon's module name.

## Set a destination

Pass the required arguments first, followed by an optional `options` table. Use the same `options.addonId` on each call to [update your addon's waypoint automatically](#update-your-addons-waypoint-automatically). It can be a unique, case-sensitive string or a positive integer.

All five calls return `true` if Waystone accepted the request. The player may still need to confirm it. Rejected requests, including exact duplicates, return `false, reason` and leave the active waypoint unchanged.

### Point or NPC

`Waystone.SetWaypoint(zoneId, x, y, options)`

This button handler points the player to 32.5, 18 in High Pass. Use `SetMapPoint` or `SetSpawn` if you also want a map pin.

```lua
if Waystone and Waystone.SetWaypoint then
    local zoneId, x, y = 102, 32500, 18000
    local options = { addonId = "GateGuide", label = "South gate" }
    return Waystone.SetWaypoint(zoneId, x, y, options)
end
```

- `zoneId` is the numeric zone ID. Use `GameData.Player.zone` for the current zone.
- `x` and `y` are local map coordinates in zone units (0 to 65536, or 0 to 44064 in cities). Pass `32500` for 32.5 on the map.
- `options.label` is a string or wstring. Omit it to display coordinates.
- For an NPC, set `options.label` to its displayed name without the `^` suffix. Pass its elevation in `options.height` (0 to 65535) or set `options.npc = true` if the elevation is unknown.

### Map pins

Both pin calls take full-grid `x` and `y` (0 to 65536), even in cities. Waystone applies the city offset.

`Waystone.SetMapPoint(zoneId, x, y, options)` marks a location. Pass the coordinates from `MapGetCoordinatesForPoint` and set `options.label` to name the pin.

`Waystone.SetSpawn(zoneId, x, y, name, options)` marks an NPC. Pass its displayed `name` without the `^` suffix and `options.height` (0 to 65535) if known. Use `SetLabel` for a different title.

`Waystone.MapCoordinates(zoneId, x, y)` returns local map `x, y` for display in your addon. Keep the original full-grid coordinates for the pin.

### Nearest service or flight master

Both calls use the player's position. If your addon already has the player's world coordinates, pass both `options.worldX` and `options.worldY`. Omit both otherwise.

`Waystone.SetNearestService(service, options)` uses the same routes as **Find services > Nearest**. If a flight is needed, the service stays marked through the loading screen. Replace `"mailbox"` with any name in the table.

```lua
if Waystone and Waystone.SetNearestService then
    return Waystone.SetNearestService("mailbox", { addonId = "GateGuide" })
end
```

| Group | Service names |
|---|---|
| Town services | `personal banker`, `guild vault`, `guild hall`, `guild registrar`, `name registrar`, `mailbox`, `auctioneer`, `barber surgeon` |
| Trainers | `career trainer`, `renown trainer`, `craft trainer` |
| Merchants | `craft supplier`, `mount vendor`, `quartermaster`, `talisman merchant`, `siege weapon merchant`, `upgrade merchant` |
| Travel and events | `rally master`, `skaven tunnel`, `weekly herald`, `seasonal herald` |

`mount vendor` finds a merchant who sells mounts for gold. It selects rank 16 mounts at career ranks 16-37 and rank 38 mounts from career rank 38. Below rank 16 the call returns `false` and a reason.

`Waystone.SetNearestFlight(options)` marks the nearest friendly flight master. If your addon knows where the player needs to fly, pass the numeric destination zone ID in `options.flightZone`. Omit it when the destination is unknown.

```lua
if Waystone and Waystone.SetNearestFlight then
    return Waystone.SetNearestFlight({ addonId = "GateGuide", flightZone = 191 })
end
```

## Read the current waypoint

`Waystone.GetWaypoint()` returns a copy of the final destination or `nil` if there is no active waypoint. Pending requests leave it unchanged.

| Fields | Meaning |
|---|---|
| `zone`, `x`, `y` | Numeric zone ID and local map coordinates. City pins can fall outside the local input range. |
| `label`, `coords` | Optional title and formatted coordinates |
| `name`, `height` | NPC name and optional height |
| `addonId` | ID of the addon that set the waypoint, or `nil` if the player chose it |
| `fromMap` | `true` for a waypoint with a map pin |
| `waiting` | `true` while waiting for a zone or following an intermediate leg |
| `flightMaster` | `nil` or a table with `zone`, `name`, full-grid `x`, `y`, `height` and optional entrance or portal in `via` |
| `flightZone` | Destination ID supplied to `SetNearestFlight`, or `nil`. The waypoint's `zone` still identifies the departure. |

## Update your addon's waypoint automatically

To update a tracked quest without prompting the player, check `Waystone.GetWaypoint()` before sending the new destination.

- If it returns `nil`, your addon can set a waypoint.
- If the returned `addonId` matches your addon's ID or is `"Addon"`, your addon can replace the waypoint silently.
- Skip the update for a player choice (`addonId == nil`) or a different addon's ID. Replacing either requires confirmation.

Callers that omit their ID or pass a blank string, `0` or `"0"` share the ID `"Addon"`. They can update and clear each other's waypoints. Use a unique ID to keep your waypoint separate. An open prompt or a pending Nearest request can still block an update.

## Rename, clear or share a waypoint

To rename or clear a waypoint your addon set, `options.addonId` must match exactly. Sharing needs no ID.

| Call | Behaviour |
|---|---|
| `Waystone.SetLabel(text, options)` | Renames your addon's pending request or active waypoint without changing the NPC name. Pass a string or wstring. Blank text or `nil` clears the title. Returns `true` on success, `false` otherwise. |
| `Waystone.ClearWaypoint(options)` | Silently clears a waypoint with the same addon ID and cancels your pending Nearest request. Returns nothing. |
| `Waystone.Share()` | Inserts a link to the active waypoint in the chat input for the player to send. Returns `true` on success, `false` otherwise. |

### Stop tracking a quest

When the player stops tracking a quest, pass the same ID you used to set its waypoint. Waystone 0.8.3 and later skip the confirmation prompt.

```lua
if Waystone and Waystone.ClearWaypoint then
    Waystone.ClearWaypoint({ addonId = "GateGuide" })
end
```

The current waypoint stays in place if the player chose it, the IDs differ, a confirmation is open or another caller has a pending Nearest request. A shared `"Addon"` waypoint requires the same shared ID to clear it.
