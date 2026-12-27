# Waystone

Waystone helps you find NPCs and places in Return of Reckoning. Pick a destination and follow the arrow. If you need to fly, Waystone points you to a nearby flight master on the way.

## Install

Unzip the Waystone folder into `Interface\AddOns`.

## Use

Click the compass or type `/way` to open Waystone. You can enter coordinates, search for an NPC or right-click a spot on the map to set a waypoint.

**To clear a waypoint**, right-click the arrow or choose **Clear waypoint** from the compass menu. You can also click **Clear** on the Waypoint tab or type `/way clear`. Closing the panel keeps the waypoint active.

Turn on **Click through arrow** in Settings if the arrow gets in the way while targeting or moving the camera. This disables clicks and dragging on the arrow and its nameplate.

Use **Gear** to look up who sells the equipment you're after. **Find services** helps you locate trainers, bankers, mailboxes and more. Pick a location or use **Nearest** to find the closest match in your region.

You can share a waypoint with other players in chat. Anyone can read the location, and players with Waystone can click the link to follow it.

## MMNavigator

MMNavigator is an old navigation addon. Some addons still check for it before they let you follow a map pin or a warband order.

Enable **MMNavigator compatibility** in Settings to let Waystone answer those checks and handle the waypoints they send. It's off by default.

## For addon developers

You can set a waypoint from a button or menu in your addon. This example marks a spot in High Pass using zone coordinates.

```lua
if Waystone and Waystone.SetWaypoint then
    Waystone.SetWaypoint(102, 32500, 18000, "South gate")
end
```

See [API.md](API.md) for NPC markers, coordinates and the other available calls.
