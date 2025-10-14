Zzz_10xSpawns
-------------

What it does
- Maxes biome zombie spawns to 255 and speeds respawn
- Keeps friendly WildGame at 10x
- Provides a tool to reapply server caps after updates

Server caps (global throttles)
- MaxSpawnedZombies = 2000
- MaxSpawnedAnimals = 1000
- BloodMoonEnemyCount = 64
- PlayerSafeZoneLevel = 0
- PlayerSafeZoneHours = 0

How to apply caps
1) Close the game/server.
2) Run Tools\ApplyServerCaps.bat (as Administrator if needed).
   - Optional: pass a custom serverconfig path
     Example: Tools\ApplyServerCaps.bat -ServerConfigPath "C:\\Program Files (x86)\\Steam\\steamapps\\common\\7 Days To Die\\serverconfig.xml"
3) Start the game/server.

Notes
- The mod name 'Zzz_10xSpawns' ensures it loads after other spawn mods.
- If you install other spawn mods, they may override values. Prefer keeping this one last.
- Extreme caps can impact performance; lower if needed.
