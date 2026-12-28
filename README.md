# Waystone

Waystone helps you find NPCs and places in Return of Reckoning. Pick a destination and follow the arrow. If you need to fly or an available flight saves a long ride, Waystone guides you to a nearby flight master and continues to your destination after landing.

## Install

Unzip the Waystone folder into `Interface\AddOns`.

## Use

Click the compass or type `/way` to open Waystone. You can enter coordinates, search for an NPC or right-click a spot on the map to set a waypoint. Hover over the map pin to see the waypoint's name or, if it's unnamed, its coordinates.

Waystone asks before setting, replacing or clearing a waypoint. If you're already following the same destination, Waystone tells you. A different label still gives you the choice to replace it. Drag the confirmation window to move it. Each character remembers its position.

Open **History** on the Waypoint tab, right-click the arrow or compass, or type `/way history`. Each character keeps the last 50 destinations you confirmed. Search by name, zone, coordinates or source. **Clear history** leaves the active waypoint in place.

Right-click the arrow or compass and choose **Share waypoint** or **Clear waypoint**. You can also click **Clear** on the Waypoint tab or type `/way clear`. Closing the panel keeps the waypoint active.

The cog beside the close button opens **Settings**. Turn on **Show map trail** for a dotted line on the zone map and minimap. It points straight to the same target as the arrow. You can browse the next zone map to see where the trail continues.

From a fortress, **Flights > Nearest** points to a friendly flight master in the adjoining Tier 4 zone. If your side has an active evacuation camp in the fortress, the camp takes priority.

In a capital, Waystone also checks flight masters you can reach through your guild hall. If that route is shorter, follow the arrow through the entrance and, in Karaz-a-Karak or Karak Eight Peaks, the flight portal inside.

**Travel** compares the trip to your waypoint with available flights, your Book of Binding, guild hall scrolls and War Report destinations. It shows cooldowns, scroll counts and the nearest friendly flight master. If a ready shortcut looks faster, a hint appears under the arrow. You choose whether to use it.

The suggestion is an estimate. Terrain, loading times and exact landing spots can change which route is quickest. **Refresh** checks your options again. The War Report row shows a matching zone or a zone count. Click **War Report** for the full list.

Turn on **Click through arrow** in Settings if the arrow gets in the way while targeting or moving the camera. This disables clicks and dragging on the arrow and its nameplate.

Use **Gear** to look up who sells the equipment you're after. In **Find services**, browse by group or search across all groups for trainers, bankers, mailboxes and guild halls. Pick a location or use **Nearest** to find the closest match in your region.

In **Gear**, tick **My CR/RR** to show only pieces within your career rank and renown rank. Waystone remembers the setting for each character. Check career and ward restrictions at the merchant.

For career and renown trainers, **Nearest** looks in your zone first. If there's no match, Waystone can guide you to a flight master for the Garden of Qu'aph. Fortress services count toward **Nearest** only while you're in that fortress.

During a city siege, Waystone lists the evacuation camp in Reikwald or The Maw in place of the affected capital. The fortress trainers have their own entries.

Land of the Dead vendors appear while you're in the Necropolis of Zandri. From elsewhere, search **Gear** by item, set or currency, such as Golden Scarab or Golden Cartouche, to pick a vendor there.

To set your bind point, choose **Find services > Rally masters**. Search by NPC, warcamp, chapter or zone, then follow the arrow and talk to the Rally Master.

Under **Find services > Skaven tunnels**, pick a tunnel or warcamp cave, or use **Nearest** to find one in your current zone. Each entry shows where it leads. For one-way trips, only your side's entrance appears. Waystone clears the waypoint when you come out the other side.

**Shift-click** a destination in Flights, Gear, Find services or History to put a link in your chat box without changing your waypoint. Anyone can read the location, and players with Waystone can click the link to follow it.

Click **Share location** on the Waypoint tab or right-click the compass and choose **Share current location**. This puts a link to your position in the chat box. Once you send it, you can follow the link yourself.

## MMNavigator

MMNavigator is an old navigation addon. Some addons still check for it before they let you follow a map pin or a warband order.

Enable **MMNavigator compatibility** in Settings to let Waystone answer those checks and handle the waypoints they send. It's off by default.

## For addon developers

Your addon can offer a waypoint from a button or menu. This example asks the player to confirm a spot in High Pass using zone coordinates.

```lua
if Waystone and Waystone.SetWaypoint then
    Waystone.SetWaypoint(102, 32500, 18000, "South gate")
end
```

See [API.md](API.md) for NPC markers, coordinates and the other available calls.
