# Waystone API for addon developers

Call `Waystone.SetWaypoint` once from your button or menu handler. The player confirms each request, including the first waypoint. The current destination stays active until the player accepts the new one. Accepted addon requests appear in the character's History as **via Addon**.

## Quick start

Add this line inside the `<Dependencies>` block of your `.mod` if Waystone support is optional.

```xml
<Dependency name="Waystone" optional="true" forceEnable="false" />
```

Check the global and each function when you call it. Use a dot for all Waystone calls. This button handler points to a spot in High Pass.

```lua
local ws = Waystone
if type(ws) ~= "table" or type(ws.SetWaypoint) ~= "function" then
    return false, "Waystone is unavailable."
end
return ws.SetWaypoint(102, 32500, 18000, "South gate")
```

**Lua takes zone units**, even for small numbers. Convert world coordinates to the destination map's local coordinates first. In the panel and `/way`, Waystone reads a pair in thousands if both numbers are at most 65.536. Otherwise, both must be whole numbers.

| High Pass example | X | Y | Height |
|---|---:|---:|---:|
| Panel or `/way` | 32.5 | 18 | Omit |
| Panel or `/way` | 32500 | 18000 | Omit |
| Lua | 32500 | 18000 | `nil` |
| `/way npc` | 9.852 | 59.088 | 15874 |
| Lua for that NPC | 9852 | 59088 | 15874 |

## Set a destination

`local ok, reason = Waystone.SetWaypoint(zone, x, y, label, height, npc)`

- `zone` is the numeric destination zone ID. For the player's current map, use `GameData.Player.zone`.
- `x` and `y` each range from 0 to 65536 inclusive, or 0 to 44064 on the four city maps.
- `label` accepts a string or wstring. Omit it to show the coordinates of an ordinary point.
- For an ordinary point, omit `height` and `npc`. Any height from 0 to 65535, including zero, selects NPC mode. Pass the NPC's exact name as `label`. If you don't know the height, pass `nil, true` for the last two arguments.

A return value of `true` means Waystone opened a confirmation. The player can still cancel. Until confirmation, `GetWaypoint()` returns the previous destination or `nil`. Invalid input, a duplicate of the active waypoint or an open prompt return `false` and a reason string. A different label allows a new request.

### NPCs and flight masters

For raw spawn coordinates, call `Waystone.SetSpawn(zone, x, y, name, height)`. It accepts the full zone grid from 0 to 65536, applies city map offsets and places a private map pin. Height is optional. For example, `Waystone.SetSpawn(162, 32437, 49170, "Garn Wirrim", 13741)` selects the Havoc vendor in Altdorf. On the city map, that spot is `29.884, 47.210`.

To give a proposed NPC waypoint a custom title while keeping the name for matching, call `SetLabel` immediately after a successful request.

```lua
local ws = Waystone
if type(ws) ~= "table" or type(ws.SetWaypoint) ~= "function" then
    return false, "Waystone is unavailable."
end
local ok, reason = ws.SetWaypoint(102, 9852, 59088, "Siegfred Kalb", 15874)
if ok and type(ws.SetLabel) == "function" then
    ws.SetLabel("Flight master")
end
return ok, reason
```

Once the player is in the NPC's zone and within 120 feet of the spawn, hovering over or selecting a matching NPC can attach the jewel. Matching ignores case and the client's name suffix. If several NPCs share a name, the first match can be the wrong one. With a known height and `WorldToScreen`, Waystone can show the jewel and flames before a match.

`Waystone.SetNearestFlight()` proposes the closest friendly flight master in the current region. It returns `true` when the prompt opens or `false` with a reason if there's no friendly departure. If the player's position is unknown, it returns `false` without a reason. You can then pass the world coordinates from `PLAYER_POSITION_UPDATED` to `Waystone.SetNearestFlight(worldX, worldY)`.

This shortcut clears after the flight. Entering a guild hall or using its flight portal preserves the selected flight master. Automatic flight guidance keeps the final destination. From a fortress, both use an active friendly evacuation camp first, then the adjoining Tier 4 zone. A manually selected fortress waypoint still uses the connected map grid.

## Read, rename or clear

`Waystone.GetWaypoint()` returns a fresh table for the active or waiting destination. If there's no destination, the result is `nil`. Editing the table has no effect on navigation.

```lua
local ws = Waystone
if type(ws) ~= "table" or type(ws.GetWaypoint) ~= "function" then return end
local point = ws.GetWaypoint()
if not point then return end
return point.label or point.coords, point.waiting
```

| Field | Meaning |
|---|---|
| `zone`, `x`, `y` | Numeric destination zone ID and local map coordinates in zone units, including any city map offset. |
| `fromMap` | `true` for a point with a private pin, including a point from the map menu or `SetSpawn`. On cropped city maps, a pin can fall outside the manual entry limits. |
| `coords` | Display text such as `9.852, 59.088`. |
| `label` | Display title or `nil` when showing coordinates. |
| `name`, `height` | Original NPC name and optional numeric height. Both are `nil` for an ordinary point. |
| `waiting` | `true` while waiting for a zone or following an intermediate leg, including a flight within a connected region. |
| `flightMaster` | A fresh table with the departure's `zone`, `name`, `x`, `y` and `height`, or `nil` when none is selected. The coordinates describe the NPC on the full zone grid. The optional `via` field names the guild entrance or portal the arrow currently points to. |

The waypoint's coordinates, label and NPC details always describe the final destination. Keep text fields wide on WAR.exe. WAR-64 uses UTF-8 strings.

`Waystone.SetLabel(text)` changes the pending API request's title if there is one. Otherwise it renames the active or waiting destination. It keeps the pin and NPC name. Pass `nil` or blank text to remove a custom title. It returns `false` if there is no point to rename.

`Waystone.ClearWaypoint()` asks the player to clear the current destination and returns no values. Call it only from a player action. Automatic arrival and loading cleanup need no confirmation.

Ordinary points clear shortly after the player gets within five feet. If the player accepts a shared location while already standing there, the pin stays until they leave that radius and return. NPC destinations stay until cleared or replaced, except for `SetNearestFlight()`. Reloading the UI or logging out clears either kind.

## Sharing

Call `Waystone.Share()` from a player action to insert a link to the final waypoint in the chat input. It returns `true` on insertion and `false` if there's no waypoint, the chat UI is unavailable or the link is too long. The player chooses when to send it.

Chat shows `36k, 42k` when both coordinates are exact multiples of 1,000. Otherwise both values keep three decimal places, as in `36.000, 42.125`. The link data and `GetWaypoint().coords` keep their original precision.

For a location from a built-in list, the recipient's Waystone looks up the same ID and spawn coordinates for their side. It also checks event status and keep ownership where applicable. If the location is unavailable, the link opens an ordinary pin at the shared coordinates.

## Zone helpers

Check each helper before calling it. Build the zone list once when your menu opens.

- `Waystone.ZoneList(GameData.Player.zone)` returns a sorted array of supported maps. Each entry has `id`, `name`, a lowercase search `key` and `rank` (1 current, 2 connected, 3 other).
- `Waystone.ZoneName(id)` returns the client's display name with the grammar suffix removed.
- `Waystone.Connected(a, b)` reports whether the IDs are identical or in the same connected group. Use `ZoneList` to check support, since equal IDs always compare as connected.

## Dependencies

Waystone requires the game's default window skin and the slash command library listed in `Waystone.mod`. Your addon only needs to supply the destination. Waystone can use a cached player position from the current zone. Without one, the player may see **Move to locate** until the game sends `PLAYER_POSITION_UPDATED`.

## MMNavigator compatibility

Some addons still check for the original MMNavigator addon before offering waypoint actions. When the player enables compatibility, Waystone provides the `MMNavigator` table if the name is free. Check it at call time.

Compatibility is off by default for each character. Turning it off removes Waystone's table and stops tracking linked pins. You can call `Waystone.SetWaypoint` regardless of this setting.

| Member | Behaviour |
|---|---|
| `isWPEnabled` | Boolean flag for waypoint support. |
| `AddAsWaypoint(pin)` | Proposes a saved pin. The link becomes active when the player confirms. |
| `isWaypoint(id)` | Returns `true` for the active or waiting pin's numeric ID. |
| `OnWaypointPinEdit(pin)` | Updates the linked pin's label or coordinates. |
| `RemoveAsWaypoint(pin)`, `OnWaypointPinDelete(pin)` | Withdraw a pending request for the pin or ask the player to clear it if active. |
| `DoClickMap(...)` | Returns `false` so the caller can handle the click. |

Pass the original pin table with a positive integer `id`, `zoneId`, `zoneX`, `zoneY` and an optional `label`. Keep `pinType` and `subType` intact. For recognised position reports and sightings, or pins with both zone coordinates missing, Waystone converts `worldX` and `worldY` to local map coordinates. Accepting another waypoint breaks the link even when the coordinates match.
