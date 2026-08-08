# Vora Hub Loader

Small public bootstrap for Vora Hub. It checks `game.GameId` and downloads only the protected module for the current game.

```lua
getgenv().SCRIPT_KEY = "YOUR_KEY"
loadstring(game:HttpGet("https://raw.githubusercontent.com/XSlayerDzX/Vora-Hub-Loader/main/loader.lua"))()
```

The bootstrap contains routing only. Game source remains protected by Jnkie and is not bundled into this repository.
