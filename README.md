# lavaskin's Dalamud Plugins

A single custom [Dalamud](https://github.com/goatcorp/Dalamud) plugin repository containing all of my FINAL FANTASY XIV plugins.

## Installing

1. Open `/xlsettings` in-game and go to the **Experimental** tab.
2. Under **Custom Plugin Repositories**, add:
   ```
   https://raw.githubusercontent.com/lavaskin/dalamud-plugins/main/repo.json
   ```
3. Click **+** and **Save and Close**.
4. Open `/xlplugins` and install any plugin from the list below.

## Included plugins

- **[Mentor Roulette Tracker](https://github.com/lavaskin/mentor-roulette-plugin):** records Mentor Roulette runs (duty, job, clear/abandon, wipes, party deaths, and time) and logs them to [mentorroulette.com](https://mentorroulette.com).
- **[Collection Sync](https://github.com/lavaskin/collection-sync):** keeps Penumbra variant collections in sync live with customizable option remapping, and auto-switches collections by Glamourer design or race.

## Adding a plugin

Add the plugin's `owner/repo` to [plugins.json](plugins.json) and push to `main`. The [Update repo.json](.github/workflows/update.yml) workflow fetches each repo's `main/repo.json` and merges them into [repo.json](repo.json) automatically (on changes to `plugins.json`, on `repository_dispatch` `plugin-released`, on manual dispatch, and every 6 hours).
