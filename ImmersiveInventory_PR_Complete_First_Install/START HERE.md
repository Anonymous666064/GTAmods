# ImmersiveInventory 0.9.149 with StreetSense 2.7.10 — PR

Use with Policing Redefined and Common Data Framework. Install one edition with GTA V closed.

- Hold Left Alt and aim at a person or vehicle panel. Left-click to lock the menu, then click an action. Backspace exits ThirdEye.
- Controller: tap RB/R1 + D-pad Left to activate ThirdEye, then aim normally. Press A/Cross to lock, D-pad Up/Down to browse, and A/Cross to select. Press B/Circle to exit.
- On parked helicopters, planes, boats and other vehicles, aim at a supported panel or the vehicle body. The available actions depend on the model.
- To change the controller activation buttons, copy Plugins/StreetSense/StreetSense.defaults.ini to StreetSense.ini and edit the copy.
- Check ID shows the NexusMDT card when that overlay is available. The built-in ID card is available as a fallback.
- Escort the person to an unlocked passenger door and select the seating action. Aim at the occupied door to take them out.
- ThirdEye locks nearby unoccupied ambient parked cars. Use Unlock vehicle, open the exact door, then search that compartment. Repeat at each door or the rear bumper.
- Use a carried medkit on injured peds on foot, including those still standing. Use the impound clipboard on the targeted vehicle through Impound vehicle.
- Assess injuries displays the patient's body regions, overall condition, and last recorded hit when available. Treatment shows progress beside the patient. Use Dismiss to release a person after removing any cuffs.
- In the wardrobe, choose Create outfit. Browse slots with Up/Down, cycle pieces with Left/Right, and change textures with Q/E or LB/RB. Select Save new outfit to name it and add it to your locker.
- Callout detection uses LSPDFR callout events for all packs and retries after temporary startup failures.
- Emergency-class, emergency-model and siren-equipped vehicles receive police trunk access automatically. The addon vehicle list is removed.
- While APX settings are open, radio HUD drawing is suspended. It resumes 250 ms after the settings menu closes, preserving manual radio hiding and all skin/size choices.
- Optional patrol_weapons support supplies names and ammunition/carry profiles for 25 firearms/devices after installed weapon validity checks. The original native flashbang is not converted into our scripted flashbang. The optional DLC installer is supplied once in the full bundle. EnablePatrolWeaponProfiles=false disables built-in profiles; explicit addon profiles keep precedence. Models, damage and projectiles remain authored by the supplied pack.
- Inventory MDT supports MdtProvider=Auto/Nexus/pdComp. Auto prefers loaded NexusMDT and falls back to pdComp. On foot it reads pdComp TabletOpenKey/TabletModifierKey; in vehicles it reads OpenKey/ModifierKey. This opens the MDT without redirecting Nexus-only evidence/report bridges. pdComp itself requires PR/CDF or Stop The Ped.
- RadioProvider=Auto selects installed BlueLine Realism, otherwise Nexus. BlueLine uses its PTTKey, hold-to-talk recording limit and menu shortcut. Right-click the radio for Open BlueLine menu when loaded. The original BlueLine installer is supplied once in the full source bundle; configure your own Gemini/Groq keys and supported backup stack.
- PR and STP search drugs keep their identified type and a matching PNG, with labelled evidence-bag icons for additional substances. Unknown substances remain unknown. Saved drug metadata is repaired when inventory loads.
- Collected PR inventory evidence is imported into the supported NexusMDT evidence store without requiring the PR trunk bag. Exact saved suspect name/DOB or vehicle plate is used. Stable IDs prevent reimports across bag transfers/restarts. No uncollected search results are imported, no reports are submitted and physical items are retained. Set EnableNexusInventoryEvidence=false to disable.
- Hospital check-in text and interaction require being on foot within 1.75 metres of a hospital entrance check-in point, replacing the old 18-metre trigger.
- APX power is linked to the inspected Nexus Dispatch radio-power control. Off blocks new Nexus keyboard/controller dispatch transmissions; on re-enables them. Disabling APX integration, APX disappearing or plugin unload restores the prior Nexus power state where still owned. No Nexus INI edits or Harmony hooks are used. Unsupported Nexus builds log a warning and retain the inventory Use power check.
- APX Radio 1.3.4 by OwenAb is included with its audio, skins, configuration and RAGENativeUI 1.9.3.
- Right-click your inventory radio for APX controls, power, channels and zones. Power it on, then Use transmits with your selected provider PTT key.
- Carry the radio in your main inventory for the portable display. Emergency/siren-equipped vehicles can display the mounted unit without a carried portable radio.
- APX uses your configured transmit key. Its default Left Alt transmit indication is removed to avoid ThirdEye conflicts. F8 opens APX settings, F9 opens its cursor, and Minus hides its display.
- Controller support is enabled in APX, with A/Cross selecting and B/Circle closing. Backspace also closes APX controls. Inventory opening, focus loss and death release its cursor.
- APX zones/channels control the APX interface. Voice dispatch uses the selected provider binding; APX zones do not reroute provider channels.
- Disable EnableApxRadioIntegration in the inventory INI to use APX independently. Configure its TransmissionKey in ApxRadio/apxconfig.ini when doing so.
- Dispatch reads the callout description, advisory, response code and street/area directly. Caller and phone have separate rows. Missing caller details and local incident numbers are generated consistently per call. Long descriptions use up to five lines.
- Dispatch uses a white body with dark text and the compact blue header. Its bottom blue bar drains from right to left over DispatchPanelAutoHideSeconds (default 10); the popup closes at zero. The timer bar is drawn directly without rebuilding the panel texture. Zero disables auto-hide. Dispatch keeps no priority badge. The header indicator is hidden for Code 1, yellow for Code 2 and red for Code 3.
- Right-click carried food and choose Eat or Drink while on foot. One serving is removed when the animation completes. Legacy food remains saved between sessions.
- In Adjust sling fit, press Enter or A/Cross to save the fit for that weapon model. Chest and back settings are saved separately and reused when the same model is issued again.

---
## 0.9.82 Repeat PR pat-downs

- With AutoOpenSearch enabled, the verified PR build routes each completed pat-down directly to the Person inventory. Repeat searches display the subject's current pocket contents.

## 0.9.81 Remote patrol dashcam

- Shift+H can reopen the dashcam of the last patrol vehicle you drove or linked by opening its view at the front door. The feed stays available while that vehicle exists in GTA.

## 0.9.80 Patrol rack pickup animation

- Stand by the driver's door and take a rifle or shotgun from the rack menu or with its hotkey. The officer opens the door, reaches in, and brings the equipped gun up for a short check before it is ready to use.

## 0.9.79 Vehicle dashcam and generated settings

- Press Shift+H inside a patrol vehicle or beside its front door for the live windshield view. Press it again to exit. The view follows the same cruiser when you step out nearby.
- Updates ship ImmersiveInventory.defaults.ini. The plugin creates ImmersiveInventory.ini on first run and fills missing gameplay settings in existing INIs. Inventory.xml is created on first run and retained on update.

## 0.9.78 Patrol rack hotkeys

- On foot beside a parked police vehicle's front door, use Shift+T for the rifle or Shift+L for the shotgun. Press the same key while holding that gun to return it.
- Set RackRifleWeapon and RackShotgunWeapon in ImmersiveInventory.ini to installed long-gun spawn names. Checked-out guns must be returned before their slot is updated. Replaced guns go to the Recovery locker.

## 0.9.77 Vertical Locks patrol rack

- Dedicated rifle and shotgun mounts show checkout status, rounds and direct Take or Return actions. Drag-and-drop still works.

## 0.9.76 Long-gun slings and patrol vehicle rack

- Right-click a carried long gun and assign it to the chest or back. Assigning it to an occupied position swaps the two guns.
- Use the vehicle storage control beside a parked patrol vehicle's front door, or select Patrol vehicle rack from the inventory actions. Each vehicle model and plate pair has a persistent rifle and shotgun. Return a checked-out weapon by its original inventory item.

## 0.9.75 Swab Analyzer

- The PR drug-swab result uses a handheld oral-fluid analyzer design with a visible cartridge, molded grips, and a recessed LCD.

## 0.9.74 Roadside reader polish

- Cleaned up the drug reader bezel and added a matching compact breathalyzer display with the reported BAC, subject, and test time.

## 0.9.73 Roadside drug screen

- Policing Redefined drug swabs display a compact roadside reader near the bottom of the screen with the reported result, subject name, and test time.

## 0.9.72 Add-on weapon discovery fix

- Loaded add-on weapons still register when GTA Legacy cannot resolve their display labels. The armory falls back to the weapon name, including R870 from the Lewis M870 pack.

## 0.9.71 Ambulance ride after death

- Fatal hospital transfers play the nine-second GTA V ambulance clip with siren audio while the ward loads. The recovery bed scene starts after the ride. Walk-in treatment goes straight to the hospital scene.
- Set `EnableFatalAmbulanceRide = false` in `ImmersiveInventory.ini` to skip the clip.

## 0.9.70 Nexus Dispatch radio animation

- On foot, press your Nexus Dispatch push-to-talk key while carrying the Motorola APX 7000 to play the existing radio animation. With hold-to-talk enabled, releasing the key lowers the radio gesture.
- The binding is read from Nexus Dispatch when the plugin starts. Using the radio from inventory still works.

## 0.9.69 traffic wand vehicle stop

Both editions support the same on-foot wand signal. Equip Traffic Wand from Police Armory Gear, face a nearby civilian road vehicle and press left mouse or R2/RT. One driver brakes and holds for up to 25 seconds so you can approach. The wand signals one vehicle at a time. The stop occurs along the driver's current path. Full traffic-stop interactions are handled separately by your policing mod.

## 0.9.68 officer cuff animation

Using Handcuffs turns your officer toward the target and plays GTA's officer cuffing gesture. PR applies the cuffs during the gesture, and the suspect takes the front or rear MDX pose based on your position. The cuff key still uses PR's own release animation.

## 0.9.67 position-based MDX cuff poses

Stand in front of the person and use Handcuffs for front cuffs, or stand behind them for rear cuffs. If you are directly to the side, step around them first. These custom poses apply to people cuffed through the inventory. PR handles arrests, seating and uncuffing. If the MDX clips are already installed they can still play. Otherwise the suspect uses PR's standard pose.

## 0.9.65 PR handcuffs and key

Stand within three metres of a person on foot. Use Handcuffs from Officer inventory or a quick slot. Policing Redefined creates its stop as part of arresting the selected person. A prior conversation is optional. Use the Handcuff Key near a PR-handcuffed person to release the cuffs. The key uses the supported PR 1.0.0.5 uncuff routine.

## 0.9.64 controller reload

Controller reload now defaults to Circle on PS5 (B on Xbox). Keyboard reload stays on R. If keeping an existing ImmersiveInventory.ini, set ReloadPad = Circle in ControllerControls and restart GTA. The button still closes menus and puts away handheld equipment.

## 0.9.63 shoulder swap

Aim a firearm on foot in third person and click R3 to switch shoulders. Release aim to return to the gameplay camera. The selected shoulder is remembered while on duty. ShoulderSwapPad defaults to R3 and ShoulderSwapKey defaults to None in ImmersiveInventory.ini. The feature uses a scripted view over the alternate shoulder while leaving weapon input with GTA.

## 0.9.62 standing vest hold

Reinstall **Installers/Vest Hold Animation.oiv** from this ZIP into the mods folder. It now includes both supplied clips. When Body Armor is equipped and your hands are empty, the officer switches between the walking clip and a separate standing pose. Running, drawing a weapon, and using equipment interrupt both poses.

## 0.9.61 vest hold while walking

Install **Installers/Vest Hold Animation.oiv** in OpenIV and choose **Install to mods folder**. Restart GTA, then use Body Armor in your Officer inventory. The supplied holding_vest_2 animation plays while walking with empty hands and stops when you stop walking, run, draw a weapon, or use other equipment. Set EnableVestWalkAnimation to false in ImmersiveInventory.ini and restart to turn the feature off.

## 0.9.60 traffic wand

Take the Traffic Wand from the Police Armory Gear tab. Select Use on foot to hold up the glowing wand and play GTA's parking-attendant animation. Press its assigned quick slot again or press your Cancel Equipment binding to put it away. The wand is a visual signal. Use your policing mod's traffic controls to stop vehicles.

## 0.9.59 magazine and cuffing update

Standard, extended and drum magazines identified from GTA V Legacy data or readable addon metadata move from Parts to Mags when the mod can match them to a compatible detachable-magazine weapon and caliber. Armory issue stock starts full. Drag matching loose ammunition onto a magazine in Officer inventory to refill it. Magazines already saved as attachments gain their capacity and caliber while keeping their saved round count. Special-ammo components stay in Parts.

On the Policing Redefined edition, inventory handcuffs use PR's direct arrest API on the selected nearby person. This uses PR's suspect cuff pose instead of the previous paired arrest animation.

## 0.9.58 police integrations

Install one edition. Use PR with Policing Redefined, STP_UB with Stop The Ped and Ultimate Backup, or Standalone for built-in interactions with LSPDFR. All three editions share the same save and asset folder.

With GTA closed, extract this ZIP and merge its Plugins folder into the GTA V Legacy folder containing GTA5.exe. Keep a backup of your existing ImmersiveInventory.ini and save if updating. Start RAGE Plugin Hook and go on duty to load the inventory.

In the STP/UB edition, ask a person for their ID or driver license through Stop The Ped. Immersive Inventory saves a copy using the LSPDFR persona. Use the card in inventory to view it, with the original ped's portrait when available. Stop The Ped does not expose addresses or license expiration through those events. With `AutoOpenSearch` enabled, a nearby STP pat-down opens Person using the items in STP's `searchPed` metadata. Drag those items into your inventory to collect them. ThirdEye includes standalone person and vehicle searches and restraints. Stop The Ped menus remain available when installed. Evidence is retained unless a confirmed booking was already saved by the PR edition.

Open inventory and right-click an empty area (controller X on an empty slot) to see Ultimate Backup actions when its API is loaded. Requests are passed to Ultimate Backup, which controls availability and handles dispatch. Use its own menu for additional services.
## 0.9.57 update

Merge the ZIP's Plugins folder into GTA with the game closed. ImmersiveInventory.dll goes directly in Plugins/LSPDFR, and the INI, assets and save live in Plugins/LSPDFR/ImmersiveInventory. Leave the old Plugins/ImmersiveInventory folder in place for the first launch. The mod copies its existing save, settings, photos and missing files to the new location and leaves the old folder as a backup. New packaged assets take priority over files with the same name.

## 0.9.55 update

The civilian ID uses the supplied California roleplay template with saved details and portrait in the top-right HUD. The armory stocks full magazines and matching ammo for the detachable-magazine weapons it carries, including the DD rifle family. Drag matching ammo onto a magazine to fill it before checkout. Returned magazines are topped up at checkout when matching issue ammo is stocked. Use a loaded magazine for a normal refill. With only loose ammo, a detachable-magazine weapon accepts one round per reload. Weapons without detachable magazines can reload directly from matching ammo boxes.

## 0.9.54 update

The Vintage Pistol slot uses the cleaned transparent ProLaser 4 picture and display name in the inventory and armory. Existing Vintage Pistol labels migrate when the catalog refreshes. Custom names are preserved. Install by merging Plugins with GTA closed and keeping your current INI and save.

## 0.9.53 update

Using handcuffs, a breathalyzer or a drug swab now selects the nearest eligible person on foot within 3 metres and creates their PR stop automatically. Existing stopped or arrested people can also be selected. Active resistance prevents the interaction. Testing uses PR's existing sampling tasks and results. Handcuffs use PR's officer-and-person arrest animation with rear cuffs. The handcuff key continues to release cuffs.

Merge the Plugins folder into GTA while the game is closed. Keep your existing combined INI and inventory save. This update needs no INI edits.

## 0.9.52 update

Civilian IDs use a flat, high-contrast card in the top-right corner with larger text, a square portrait and transparent corners.

## 0.9.50 update

- Civilian IDs use your California card design with the actual saved PR/CDF name, birth date, sex and address. The first use requests a real GTA ped headshot (brief centered portrait while it captures), then saves it under `Plugins/LSPDFR/ImmersiveInventory/identification/portraits`. Reopening the same identity reuses that portrait after the ped disappears or GTA restarts. Unknown details are not invented. If the original ped is gone before its first portrait, the card shows Photo unavailable. Screen readback requires GTA focused and borderless/windowed, as with evidence photographs. Native headshot handles are released on close, timeout and unload.
- Optional LidarGun 1.1.0.1 integration captures its actual speed reading and exact target via its own target callback. Install LidarGun separately and keep `EnableBlip=True` in **LidarGun.ini** (its default). Use LidarGun's own NumPad7 binding, or the key you configured there. Our integration does not replace its controls, weapon model or dependencies. No LiDAR installation is required to use the rest of Immersive Inventory.
- Measurements retain speed in mph/km/h, range, vehicle plate/model and UTC capture time in `Plugins/LSPDFR/ImmersiveInventory/evidence/lidar-readings.json`. Up to one measurement per vehicle every three seconds prevents held-trigger spam. Actual identified drivers are linked through NexusMDT's identity key. Readings without an identified driver remain in the local file. Supported NexusMDT builds import them into the driver's evidence list for reports/court selection; the officer still chooses the citation and posted limit. There is **no automatic ticket issuance or numeric ticket-field autofill**. The active dispatch call is context only, never automatically edited or assigned as the traffic case. Unknown LidarGun/Nexus builds are skipped safely, and local readings are kept. Set `EnableLidarEvidenceIntegration=False` to disable our bridge.
- EUP 9.11.1 compatibility: no clothing generator, clothing locker, new DLC or changed pack order. Your handgun pair 250/251 and taser pair 375/376 can share component 7; only the matching worn accessory changes. These are separate drawable pairs, so GTA cannot display both as two different accessories in the same component simultaneously. Texture 0 is used as supplied. Invalid variations are skipped. Vest cleanup preserves subsequent external EUP outfit changes. Existing staff component/texture settings validate against the loaded ped, including installed EUP items.
- Healthy officer sprint endurance defaults to 50 seconds. Standing restores 20 stamina/second; walking restores 12/second. Standing recovers sprint readiness after four seconds; walking takes about seven seconds. Running pauses recovery while exhausted. Injuries still shorten endurance. Suspect settings remain separate. Edit `SprintSeconds`, `StaminaStandingRecoveryPerSecond` and `StaminaWalkingRecoveryPerSecond` in the combined INI.

### Installing this update

Close GTA and merge the package's Plugins folder into the GTA folder. Back up your existing combined INI. For existing installs, preserve custom bindings/outfits and copy the updated Stamina and SidearmHolsters values plus LidarEvidence section into that INI. New installations can use the included INI as-is. Keep your existing inventory save. No new OpenIV package is needed for these changes. Install the optional third-party LidarGun and EUP packages separately using their own instructions; this ZIP does not redistribute them or replace their libraries.

Validation: production build and offline regression checks, including synthetic ID portrait readback and LiDAR persistence. Live GTA headshot rendering, LidarGun targeting and Nexus court use still need an in-game check; offline tests do not prove live-game behavior.

# Immersive Inventory 0.9.36

Complete installation for GTA V Legacy, RAGE Plugin Hook and LSPDFR. Choose the edition that matches your policing setup above.

## Give items and return civilian ID

Drag an item from Officer inventory onto GIVE, below DROP TO EQUIP. Stand on foot within three metres of the recipient. Items taken from a ped prefer their original owner; case-linked items must match that person. ID cards require an exact holder name and date of birth, so another nearby pedestrian cannot receive the wrong ID. For other items, use the Person you are currently searching, or a single unambiguous nearby person.

The handover writes the item back into PR pockets and removes your copy only after saving succeeds. PR refusal or a failed save rolls back both sides. Returning an ID does not require a pat-down, and its details/icon are retained if searched and taken again during the session. Bags with contents and worn armor cannot be handed over this way. The recipient must be alive and on foot. The ID icon now depicts civilian identification; actual person details come from PR/Nexus records, not the example artwork.

## One configuration file

All active mod configuration is in Plugins/LSPDFR/ImmersiveInventory/ImmersiveInventory.ini. Existing gameplay, keyboard and controller sections remain. Stock and weapon registration sections are prefixed Catalog., item names ItemNames., addon attachment definitions AddonAttachments., and icon overrides AttachmentIcons. There are no separate active InventoryConfig.ini, InventoryNames.ini, AddonAttachments.ini or AttachmentIcons.ini files in this runtime package.

On startup, any four legacy files still in the mod folder are merged into the combined file, with a copy of every original under ConfigBackups before the old active files are removed. Unrelated INIs are not touched. Inventory.xml, EvidencePhotos and saved belongings are not configuration files and are kept. Restart after changing stock, registration or mapping sections; existing live bindings, bag fitting and outfit refreshes remain.

The source package retains split fixture files for regression tests; they are excluded from the installed runtime. No external PR, Nexus or GTA settings are merged.

## Duffel hand-carry removed

Removed Carry duffel / put away, Shift+Use hand carry, automatic carrying after armory collection, and the standalone hand-carry/trunk-handoff controller. Use opens bag contents. Bag storage, saved contents, worn appearance and Adjust bag fit remain. Bags use the normal saved transfer path for trunks. The unrelated full-stack drop/vehicle-key modifier is now labelled ItemActionModifierKey.

## Multiple armory locations

Place armory here now adds a saved location instead of moving the existing armory. Up to 64 custom locations are supported, each with the officer-facing direction captured at placement. Your previous custom armory is preserved, and Mission Row remains available. Existing keyboard/controller locker bindings work at every location.

Stand within three metres of a custom location and choose Remove nearby armory to remove only that placement. Saved inventory, returned equipment and the other armories are retained. All locations use the same armory stock and return pool. The armory staff officer streams at the nearest custom armory; no extra always-running NPCs are created at distant locations. Existing NPCAI voice interaction continues with the nearby staff member.

Placement and removal roll back if saving fails. Existing saves load without resetting or replacing Inventory.xml. Offline tests cover multiple locations/headings after reload, independent access, overlapping placement rejection and failed-save rollback. Live NPC placement and interaction still need an in-game check.

## Duffel fitting menu and cleaned configuration

Right-click the Duffel bag in your Officer inventory (controller X) and choose Adjust bag fit while on foot. The on-screen menu previews height, left/right position, distance from your back and three rotation axes. Up/Down or Tab selects a row; Left/Right adjusts; Shift uses larger steps. Enter saves, Esc cancels and R resets the six adjustments. Controller: D-pad Up/Down or Y selects, D-pad Left/Right adjusts, RB uses larger steps, A saves, B cancels and X resets. All shortcuts use editable BagFit keys in the main INI.

Save writes an atomic INI backup. Cancel restores the exact prior fitting values, including after a reset. The bag is temporarily shown during fitting even if its normal visual is disabled. Damage, death, vehicle entry, focus loss or model changes cancel fitting.

Configuration was tidied using your installed settings and is now consolidated into one active INI. Your existing bindings, weapon/attachment registrations, outfits, glove settings, bodycam agency and bag offsets are preserved. Six new menu bindings were added. The retired-feature settings were already absent; dynamically constructed settings such as officer clothing and draw animations are still active and were retained.

## Weapon picture matching correction

Numeric weapon hashes now resolve existing named weapon PNGs and previously generated images. Discovery updates generic hash-only entries when a later named registration is available, instead of skipping their display name and image. Existing saved numeric weapons receive matching names and icons without changing their IDs, serials, ammo or attachments.

Discovery does not create photographs. If an add-on has no supplied or generated picture, open the inventory's general actions menu and select Generate weapon / attachment icons while on foot somewhere safe. Keep GTA focused in borderless-windowed mode until the capture session finishes. Originals already present are kept; unsupported standalone models are reported instead of being given an invented picture. Read IconGenerationReport.txt for skipped or failed captures.

## Startup, optical HUD and ID records

Weapon discovery now processes roughly four milliseconds of work between cooperative frame waits, rather than waiting one full frame after every individual checkpoint. All existing discovery sources and validity checks remain. The log records scan duration and frame-wait count. A read-only offline scan of the installed metadata found the same 57 records with 41 budgeted waits instead of 1,458 per-entry waits; actual in-game startup timing still needs confirmation.

The camera no longer shows mouse-wheel or D-pad instructions. Binoculars show no text and turn the officer's heading with the viewing direction. Zoom controls remain available.

Use a collected PR ID to open an on-screen identification record. The optional public NexusMDT API supplies wanted, parole, probation, citation, arrest and flag information for an exact name and DOB match. The live PR holder is used when available, otherwise a unique recent Nexus contact is matched. Unknown, ambiguous or mismatched records fall back to the saved ID information. This is our read-only record panel; it does not navigate Nexus's own tablet page. Esc or the equipment cancel binding closes it; it also closes automatically after 30 seconds.

## Evidence camera and binocular view

Evidence camera: hold aim (right mouse / LT) to enter the forensic viewfinder; attack (left mouse / RT) takes a photo. Mouse wheel or D-pad Up/Down adjusts zoom. X / controller B stows equipment. Binoculars enter their optical view when used and share those look/zoom/cancel controls. Mouse/right stick controls the viewing direction.

The evidence camera now hides the character persistently while viewing, stops the paparazzi hand pose, and forces the underlying gameplay camera out of first person. Closing or cancelling restores the original visibility and gameplay view mode. Binoculars also hide the player and held prop persistently during optical viewing, force the underlying gameplay camera out of first person, and restore the original visibility and view mode on exit. The binocular lens view has no green focus box or text. Both views block movement and weapon actions, and use a stable eye-height camera independent of head animation. Exiting destroys only the owned viewing camera and blends out the equipment animation. The optical HUD replaces our normal overlays during viewing. Capture omits the optical HUD. The focus reticle and battery symbol are interface indicators, not a physical autofocus or battery simulation.

Each picture creates a separate Evidence photo item in a free Officer inventory slot. Select it to view the image in a compact panel. Right-click and choose Remove photo after attaching the independent NexusMDT copy using the report Photos picker. New captures store their image in InventoryData and their case reference, time, and location with the inventory item. Previously saved EvidencePhotos albums stay on disk. Use borderless windowed GTA for screen capture.

## Compact dispatch redesign

The approved panel uses a dark header, blue 911 badge, light body and inset caller card. Code 2 calls use yellow; Code 3 and emergencies use red. Caller name, phone and caller type come from dispatch; missing fields show Not provided. Callout-pack labels are hidden and long fields fit inside the panel.

F10 hides or restores the panel. The ten-second auto-hide and panel scale remain configurable. Accepting and responding to calls are unchanged. Compiled and checked with automated offline tests and rendered previews; live GTA gameplay still needs verification.

## Reload correction and basic starting kit

Reload now checks the actual rounds in the magazine instead of comparing capacity to total GTA ammo. You can top up after one or several shots. Native reserve ammo is used first; matching inventory ammo supplies only the remaining deficit. Full magazines and active reload animations do not consume more ammo. Weapon and magazine rounds are preserved if saving fails.

Fresh officers start with a loaded Pistol Mk II, charged taser, flashlight, one body armor, one full spare 9mm magazine, 60 loose 9mm rounds and four taser cartridges. Existing saves receive missing basic kit once without deleting belongings or duplicating existing weapons. The starter-kit marker prevents repeated grants on every restart. A full inventory defers issuance until there is room. ImmersiveInventory.ini / Catalog.StartingInventory controls this preset. Existing quick-slot assignments are kept.

The original save is backed up as Inventory.xml.before-starter-kit.bak before this one-time kit update. Keep your Inventory.xml when installing.

## Previous equipment removal

Removed the custom ballistic shield, saliva drug-test kit and breathalyzer items, their runtime code and PR testing prop hooks. They no longer appear in our armory or loadout. PR's own testing menu is not modified by this plugin.

The worn duffel uses GTA's p_ld_heist_bag_s. Hand-carry and the special bag trunk handoff were removed; ordinary inventory/trunk transfers remain. The bag item, saved contents and storage behavior are preserved. Old ii_duffel_bag INI selections map to the stock worn bag automatically. The evidence camera continues using GTA's stock camera.

The updated Police Equipment Props OIV 1.5 contains ONLY the retained OFFICIAL vest plate. Installing it replaces our old equipment DLC, removing the old custom shield, testers and duffel resources. The separate flashbang DLC remains unchanged.

Old saves are backed up as Inventory.xml.before-equipment-removal.bak before retired gear is removed. Unlinked retired equipment and its quick-slot bindings are cleared. Case-linked items remain as nonfunctional evidence records. Other weapons, medical items, bag contents and evidence are preserved. Do not delete or reset Inventory.xml.

## Install / update

1. Close GTA V.
2. Copy the included Plugins folder into your GTA V folder, merging and replacing the supplied files. Main game path: G:/steam/steamapps/common/Grand Theft Auto V.
3. Keep Plugins/LSPDFR/ImmersiveInventory/Inventory.xml and InventoryData. Keep EvidencePhotos if you have photos from older versions. The package does not include a replacement save.
4. In OpenIV Package Installer, open Installers/INSTALL Police Equipment Props.oiv and select the MODS folder. This step is required to remove the retired models from your existing equipment DLC. Do not remove the whole DLC: the armor plate still uses it. If the installer fails, follow Installers/Manual Police Equipment Props/READ ME - Manual install.txt.
5. Fresh installs: install Installers/INSTALL Flashbang Add-on Prop.oiv and Bodycam Animation.oiv into the MODS folder if those assets are not already installed.
6. Restart GTA and go on LSPDFR duty. The DLL belongs in Plugins/LSPDFR/ImmersiveInventory.dll. Do not use standalone LoadPlugin to load it in an isolated domain.

## Settings and controls

Edit Plugins/LSPDFR/ImmersiveInventory/ImmersiveInventory.ini. KeyboardControls and ControllerControls contain editable shortcuts; CONTROLLER CONTROLS.txt lists names and aliases. None disables a binding. Restart GTA after editing, except the existing live inventory toggle and device shortcuts. Aim/fire/movement remain GTA actions.

Officer inventory has 36 usable cells by default; old 30-slot saves expand without moving items. Weight and weapon limits still apply. Inventory reloads use carried matching ammunition. Holding aim is retained through empty/reload transitions, with release and equipment/menu cleanup.

The smaller dispatch panel has no corrupted symbol after 911 CALL. F10 hides/shows the current call; auto-hide defaults to 10 seconds. Configure DispatchToggleKey/Pad, DispatchPanelScale and DispatchPanelAutoHideSeconds. Set auto-hide seconds to 0 to keep it visible. Hiding it does not close or reject calls.

Phone, MDT, radio, cuffs and recorder target shortcuts are in their named INI sections. BodycamUseKey = None preserves bodycam effects. Automatic bodycam shooting/ELS triggers, medical/hospital recovery, personal care, evidence handling, locker staff, attachments, ground pickup and controller support are retained.

Other INIs: InventoryConfig.ini defines addon weapons, ammunition and stock; InventoryNames.ini contains display names; AddonAttachments.ini defines addon parts; AttachmentIcons.ini supplies image overrides. Locker NPC clothing remains labelled in the main INI.

Build and offline regression checks do not replace live testing of animations, native aiming and optional plugin integrations. No installed game files were modified while building this package.





Radio rollback (0.9.40): restored 0.9.36 NexusDispatch Hold/Pulse shortcut handling and standard radio gesture. Removed the handheld prop, custom radio animation requirement, IK, animation suppression, and temporary weapon switching. No radio OIV installation is required. Existing installed custom radio YCD is unused.

Dispatch panel 0.9.41: caller panel backgrounds and text are cached together in one texture, rebuilt only for changed call content, scale or resolution. Direct incident priority and description fields are read alongside caller data. Missing identities remain Not provided; none are invented. In-game verification remains required.

Person searches 0.9.42: completed PR pat-downs expose an ID card using the actual CDF person identity alongside PR-reported search items. The card can be taken, used, and returned through Person/Give. Reopening cannot regenerate the seized card during that encounter. No undocumented hidden inventory is invented.

Immersive Spike: install Installers/Install Immersive Spike.oiv in the OpenIV mods folder and restart GTA V Legacy. Issue the reusable kit from the armory, stand in a clear spot facing along the lane, and use the item to place a strip about two metres ahead, perpendicular to the direction you face. Use the kit within three metres of a deployed strip to retrieve it. Up to two strips can be deployed. Vehicles with burstable tires can puncture the wheels that cross the strip. The OpenIV removal package removes the Riven models. No PR spike-strip API is used.

Armory proximity 0.9.44: armory access requires standing within 2.5 metres beside/in front of the actual MP staff ped (maximum vertical separation 1.5 metres). Behind-staff access is blocked. All opening, withdrawal and return paths use this check, and the armory closes as soon as the officer leaves range. Default station access no longer uses a 30-metre radius; the default station now streams a staff ped too. If LockerOfficersEnabled is false, the saved locker-position fallback uses 2.5 metres.

PR testing kits 0.9.45: armory now issues reusable Breathalyzer and Drug swab kit items. Use within 3 metres of a non-resisting PR-stopped/arrested person, both on foot. PR's existing sampling method creates and removes its device prop and animations. Results display actual PR BAC/drug values after sampling; no invented identities, randomized results or automatic MDT filing. Internal integration is restricted to the inspected PR DLL build. Does not add a DLC or alter EUP. Live sampling, terrain and animation testing still required. New kit icons generated with built-in imagegen as isolated transparent police test devices.

The new PR breathalyzer uses item:prbreathalyzer, keeping it separate from the retired custom-prop breathalyzer item that save cleanup removes.

Inventory opening 0.9.46: keyboard and controller inventory toggles work only on foot. Inputs are still sampled in vehicles so holding the key while exiting does not open the menu unexpectedly. Entering a vehicle closes an open inventory. The shared inventory-opening method also rejects vehicle use.

Hotbar vehicle correction 0.9.47: keyboard quick slots 1-5 (including remapped bindings) now match controller quick slots: use only on foot. Keyboard edges are still consumed inside vehicles, preventing an in-car press from queuing equipment for exit. Existing inventory-opening vehicle restriction remains.

Vehicle controls clarification 0.9.48: inventory toggle and viewing are available inside vehicles again, for keyboard/controller. Only quick-slot hotkeys (keyboard 1-5 and controller quick-slot combinations) remain blocked in vehicles. Entering a vehicle no longer closes ordinary Officer inventory; armory proximity restrictions still apply. This supersedes the 0.9.46 inventory-opening restriction.

Performance 0.9.49: reduces redundant keyboard polling, caches bodycam text separately from its animated recording dot, reuses slot-normalization sets, skips inactive optics string work and ordinary-name regex processing, and avoids duplicate normal-frame text metadata. Working gameplay features and hotbar-only vehicle restrictions are preserved. See PERFORMANCE NOTES.txt and VALIDATION.json; live GTA FPS has not been measured.


## Food and drinks

StreetSense opens the food counter inside ImmersiveInventory. Click a product to buy it, then choose Use on the food or drink while safely on foot. The counter stocks all nine photo-icon items, and vending machines stock products by machine type. ImmersiveInventory supports purchases and consumption on its own. A separately installed ImmersiveVehicle companion can still handle watch hunger and thirst when running.

## NexusCommand radio

When the NexusCommand agency radio is active, ImmersiveInventory can use its push-to-talk state to play the selected Motorola radio animation. Carry the radio in inventory, then use your normal dispatch controls. It also works with the seated handset pose in patrol vehicles. Install NexusCommand separately. ImmersiveInventory can still use the existing NexusDispatch key binding when the agency radio signal is unavailable.
