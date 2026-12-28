# Waystone

Waystone helps you find NPCs and places in Return of Reckoning. Pick a destination and follow the arrow. If you need to fly, Waystone points you to a nearby flight master on the way.

## Install

Unzip the Waystone folder into `Interface\AddOns`.

## Use

Click the compass or type `/way` to open Waystone. You can enter coordinates, search for an NPC or right-click a spot on the map to set a waypoint. Hover over the map pin to see the waypoint's name or, if it's unnamed, its coordinates.

Right-click the arrow or compass and choose **Share waypoint** or **Clear waypoint**. You can also click **Clear** on the Waypoint tab or type `/way clear`. Closing the panel keeps the waypoint active.

Turn on **Show map trail** in Settings for a dotted line on the zone map and minimap. It points straight to the same target as the arrow, including a flight master on the way.

Turn on **Click through arrow** in Settings if the arrow gets in the way while targeting or moving the camera. This disables clicks and dragging on the arrow and its nameplate.

Use **Gear** to look up who sells the equipment you're after. In **Find services**, browse by group or search across all groups for trainers, bankers, mailboxes and guild halls. Pick a location or use **Nearest** to find the closest match in your region.

In **Gear**, tick **My CR/RR** to show only pieces within your career rank and renown rank. Waystone remembers the setting for each character. Check career and ward restrictions at the merchant.

For career and renown trainers, **Nearest** looks in your zone first. If there's no match, Waystone can guide you to a flight master for the Garden of Qu'aph. Fortress services count toward **Nearest** only while you're in that fortress.

During a city siege, Waystone lists the evacuation camp in Reikwald or The Maw in place of the affected capital. The fortress trainers have their own entries.

Land of the Dead vendors appear while you're in the Necropolis of Zandri. From elsewhere, search **Gear** by item, set or currency, such as Golden Scarab or Golden Cartouche, to pick a vendor there.

To set your bind point, choose **Find services > Rally masters**. Search by NPC, warcamp, chapter or zone, then follow the arrow and talk to the Rally Master.

Under **Find services > Skaven tunnels**, pick a tunnel or warcamp cave, or use **Nearest** to find one in your current zone. Each entry shows where it leads. For one-way trips, only your side's entrance appears. Waystone clears the waypoint when you come out the other side.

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
