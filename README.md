# Waystone

Waystone helps you find NPCs and places in Return of Reckoning. Pick a destination and follow the arrow. If you need to fly or an available flight saves a long ride, Waystone guides you to a nearby flight master and continues to your destination after landing.

## Install

Unzip the Waystone folder into `Interface\AddOns`.

## Use

Click the compass or type `/way` to open Waystone. You can enter coordinates, search for an NPC or right-click a spot on the map to set a waypoint. Hover over the map pin to see the waypoint's name or, if it's unnamed, its coordinates.

In **Settings > Confirmations**, choose whether Waystone asks before you set, replace or clear a waypoint. Chat links have separate settings for new waypoints and replacements. By default, only replacements need confirmation. Each character remembers these choices and where you drag the confirmation window.

An addon tracking a quest can update its waypoint as you change zones and clear it when you stop tracking the quest. Waystone asks before an addon replaces a destination you chose. Addons cannot clear your own waypoints.

Open **History** on the Waypoint tab, right-click the arrow or compass, or type `/way history`. Each character keeps the last 50 destinations you chose. Search by name, zone, coordinates or source. **Clear history** always asks first and leaves the active waypoint in place.

Right-click the arrow or compass and choose **Clear waypoint** to stop tracking immediately. The **Clear** button on the Waypoint tab and `/way clear` follow your confirmation setting. Closing the panel keeps the waypoint active.

The cog beside the close button opens **Settings**. Turn on **Show map trail** for a dotted line on the zone map and minimap. It points straight to the same target as the arrow. You can browse the next zone map to see where the trail continues.

From a fortress, **Flights > Nearest** points to a friendly flight master in the adjoining Tier 4 zone. If your side has an active evacuation camp in the fortress, the camp takes priority.

Waystone can guide you through your guild hall, between your realm's capitals and through Skaven tunnels. The arrow and trail lead you to each entrance and pick up the route on the other side. The map pin and any link you share still point to your destination.

When the arrow points to a flight master, look below it for **Fly to** and the name of the landing zone. A plain **Flights > Nearest** search leaves the destination up to you.

**Travel** compares the trip to your waypoint with available flights, your Book of Binding, guild hall scrolls and War Report destinations. It shows cooldowns, scroll counts and the nearest friendly flight master. If a ready shortcut looks faster, a hint appears under the arrow. You choose whether to use it.

The suggestion is an estimate. Terrain, loading times and exact landing spots can change which route is quickest. **Refresh** checks your options again. The War Report row shows a matching zone or a zone count. Click **War Report** for the full list.

Turn on **Click through arrow** in Settings if the arrow gets in the way while targeting or moving the camera. This disables clicks and dragging on the arrow and its nameplate.

In **Find services**, browse by group or type part of a service or NPC name in **Search all**. This includes gear merchants and flight masters. Click a service to browse its locations or an NPC to mark them directly.

Use **Gear** to look up who sells the equipment you're after. In a service or gear list, pick a location or use **Nearest**. If there's no nearby match, Waystone compares the walk from each flight's landing point. Follow the arrow to the flight master, then to the NPC after landing.

For a regular quartermaster, open **Find services > Merchants > Quartermasters**. Use **Gear** to find a seller for a particular set or weapon.

**Mount vendors** lists merchants and quartermasters who sell rank 16 or 38 mounts for gold. **Nearest** uses the highest mount rank you can ride. Search for a rank or price, such as `16` or `8g`, to choose a different one.

In the Garden of Qu'aph, **Nearest** looks for a local match first. Otherwise, Waystone compares the walk after each flight with the free portals to your two capitals. Follow the arrow to the flight master or portal, then on to your destination.

In **Gear**, tick **My CR/RR** to show only pieces within your career rank and renown rank. Waystone remembers the setting for each character. Check career and ward restrictions at the merchant.

For career and renown trainers, **Nearest** looks in your zone first. If there's no match, Waystone can guide you to a flight master for the Garden of Qu'aph. Fortress services count toward **Nearest** only while you're in that fortress.

During a city siege, Waystone lists the evacuation camp in Reikwald or The Maw in place of the affected capital. The fortress trainers have their own entries.

Land of the Dead vendors appear while you're in the Necropolis of Zandri. From elsewhere, search **Gear** by item, set or currency, such as Golden Scarab or Golden Cartouche, to pick a vendor there.

To set your bind point, choose **Find services > Rally masters**. Search by NPC, warcamp, chapter or zone, then follow the arrow and talk to the Rally Master.

Under **Find services > Skaven tunnels**, pick a tunnel or warcamp cave, or use **Nearest** to find one in your current zone. Each entry shows where it leads. For one-way trips, only your side's entrance appears. When you select the tunnel itself, Waystone clears the waypoint after you use it.

Right-click the arrow or compass and choose **Share waypoint** to link your current destination in chat. **Shift-click** a destination in Flights, Gear, Find services or History to share it without changing your waypoint. Anyone can read the location, and players with Waystone can click the link to follow it.

Click **Share location** on the Waypoint tab or right-click the compass and choose **Share current location**. This puts a link to your position in the chat box. Once you send it, you can follow the link yourself.

## MMNavigator

MMNavigator is an old navigation addon. Some addons still check for it before they let you follow a map pin or a warband order.

Enable **MMNavigator compatibility** in Settings to let Waystone answer those checks and handle the waypoints they send. It's off by default.

## For addon developers

Put this in a button handler to mark 32.5, 18 in High Pass. Replace `GateGuide` with your addon's module name.

```lua
if Waystone and Waystone.SetWaypoint then
    local zoneId, x, y = 102, 32500, 18000
    local options = { addonId = "GateGuide", label = "South gate" }
    return Waystone.SetWaypoint(zoneId, x, y, options)
end
```

Reuse the same `addonId` to update or [clear your addon's waypoint](API.md#stop-tracking-a-quest) without prompting. [API.md](API.md) shows how to mark NPCs, find the [nearest service or flight master](API.md#nearest-service-or-flight-master) and [check for a player's waypoint](API.md#update-your-addons-waypoint-automatically) before a background update.
