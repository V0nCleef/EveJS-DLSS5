# Install DLSS5 + ReShade 0.5.17

**Use these steps if you play through EveJS Launcher. ReShade is already included.**

Use a working EveJS setup on Windows and **EveJS Launcher 1.0.76 or newer**.
This package supports the exact reviewed EVE client builds **3396210** and
**24.02 / 3724492**; unknown build/executable pairs and changed patch targets are
rejected.

Version 0.5.17 fixes returning from Original/ReShade diagnostic controls to DLSS5
without weakening archive checks. It also corrects the localized NR preference
descriptions for 3724492. Native DLSS/FG libraries and the reviewed NR runtime
remain unchanged from 0.5.16.

Validated on EveJS **261130.2**, Windows Native and RTX 5090: normal combined pilot
entry, DX12 rendering, native DLSS controls, FG, NR evaluations and acknowledged
internal OFF/ON re-arm during a quality change. Physical Home/F6 input was not
confirmed by this QA pass. Docker client rendering and Linux/Proton are not
qualified by this result.

On 3724492, entering DLSS does not force NR ON: OFF/unknown stays OFF; a known ON
choice may be restored after acknowledgement. For NR ON at startup, save DLSS
selected, close the client, enable NR for its private profile, then restart it.
Keep original client backups and the install journal; install/disable/removal are
global to the selected physical client.

## 1. Download the mod

Click **[Download EveJS-DLSS5-0.5.17.zip](https://github.com/V0nCleef/EveJS-DLSS5/releases/download/v0.5.17/EveJS-DLSS5-0.5.17.zip)**.

Save it somewhere you can find, such as **Downloads**.

**Leave the ZIP as it is. Do not extract it.** The launcher will unpack it for you. You do not need `Source code` or the `.update.json` file.

## 2. Open the correct launcher

1. Close **all EVE game windows**. Keep the launcher open.
2. Check the version at the bottom-right of the launcher. It must say **1.0.76 or newer**.
3. If it is older, update the launcher first. You can also [download Launcher 1.0.76 here](https://github.com/V0nCleef/evejs-launcher/releases/tag/v1.0.76).

If you already play successfully through this launcher, leave its paths as they are.

If you are setting it up for the first time, open **Settings**:

- **EveJS Root** is your server folder, containing `package.json` and `Play.bat`.
- **EVE Client Path** is the game's `tq` folder, containing `bin64/exefile.exe`.

These are two different folders. Finish setting up EveJS and confirm the game works before adding the mod.

## 3. Already have DLSS5 0.5.7? Remove it first

**Never installed DLSS5 before? Skip to step 4.**

1. In the launcher, click **Mods** on the left.
2. Find the **EveJS DLSS5** row.
3. Click its **UNINSTALL** button.
4. Click **Yes** when the launcher asks whether to uninstall.
5. Wait for the **DLSS5 Uninstalled** message. Close that message.

The launcher keeps the recovery package and backups. Your private profile settings are retained automatically; there is no separate “keep settings” checkbox to find.

**If uninstall reports an error, stop here and ask for help with that exact message. Do not delete or overwrite the old mod folder.**

Updating the launcher alone does **not** update DLSS5 0.5.7. It also does not add an Update button to that old mod.

## 4. Add the new ZIP

1. Open **Mods** in the launcher.
2. Click **Add ZIP**.
3. Find the **EveJS-DLSS5-0.5.13.zip** file you downloaded in step 1.
4. Select it and click **Open**.
5. Wait for **EveJS DLSS5 + ReShade** to appear in the mod list. It starts switched off.

**You do not need to copy files into the mods folder yourself.**

## 5. Turn the mod on

1. On the **EveJS DLSS5 + ReShade** row, click the **small on/off switch at the far right**.
2. Wait for installation to finish. The first installation may take longer because it downloads the files it needs.
3. Check that the row says **CONFIGURED ON**. If it shows an error instead, stop and copy the error message when asking for help.

## 6. Launch EVE

1. Start your server and market as you normally do.
2. Launch your character through the launcher.
3. In EVE, press **Esc** and open the graphics settings.
4. Set **Upscaling** to **DLSS** and apply the change.
5. Close the Esc menu. Press **F6** to toggle Neural Rendering on or off in that game window.

**Neural Rendering is the extra visual effect. It is separate from DLSS upscaling and Frame Generation.** It is not a promise of higher FPS.

**Build 3724492:** selecting DLSS does not automatically turn NR
on. OFF or unknown stays OFF; a known ON choice may be restored after confirmation.
For startup NR ON, save DLSS selected, close the client, enable NR in that private
profile's Configure form, then restart. Starting with another upscaler confirms
NR OFF, and switching to DLSS afterward does not force it on. The reviewed
3396210 routes retain their earlier behavior.

## Optional: choose a saved setting for each profile

1. Close the EVE window for that profile.
2. Open **Mods → Configure** on the DLSS5 row.
3. Choose the profile from the list and click **OK**.
4. Set **Enable Neural Rendering** how you want it, then click **Save**.
5. Close the settings window and launch that profile again.

If no profiles are listed, launch an account through the launcher once, close its EVE window, then try Configure again.

## What happens with later DLSS5 updates?

Version **0.5.8 and later** can show a gold **Update** button on the mod row and a gold count beside **Mods**. Click Update to read its changes and start the update. The window shows download progress and installation stages.

**The move from 0.5.7 to 0.5.8 is the one-time manual upgrade described above.**

## Need the standalone scripts or technical details?

[Standalone installation, recovery, compatibility and licensing](https://github.com/V0nCleef/EveJS-DLSS5/blob/main/docs/TECHNICAL.md).
