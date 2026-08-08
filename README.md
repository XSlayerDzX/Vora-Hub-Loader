# Vora Hub Loader

Small public bootstrap for Vora Hub. It checks `game.GameId` and downloads only the protected module for the current game.

```lua
getgenv().SCRIPT_KEY = "YOUR_KEY"
loadstring(game:HttpGet("https://vora-hub-loader.abdoabdelmalek4.workers.dev/loader.lua"))()
```

The bootstrap contains routing only. Game source remains protected by Jnkie and is not bundled into this repository.
