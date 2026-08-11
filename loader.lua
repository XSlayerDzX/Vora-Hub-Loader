--!nocheck

local routes = {
    [7633926880] = {
        name = "BloxStrike",
        url = "https://api.jnkie.com/api/v1/luascripts/public/ec45b461cd21901996061190902179fb402fd6ad59f402731914fb6750f20d7a/download",
    },
    [66654135] = {
        name = "Murder Mystery 2",
        url = "https://api.jnkie.com/api/v1/luascripts/public/f6eea79053ee78022ecf46dfd6c738b3e077a91cac7c096e119dee5cca774187/download",
    },
    [2862098693] = {
        name = "Project Delta",
        url = "https://api.jnkie.com/api/v1/luascripts/public/e52d608b4c4c308fc44b4988fc39e827c4dd0d2197cdc3027dd5c3b1e2403a38/download",
    },
}

local route = routes[game.GameId]
if not route then
    return warn(("[Vora Hub] Game %d is not supported yet."):format(game.GameId))
end

local response = request({
    Url = route.url,
    Method = "GET",
})

if not response.Success then
    error(("[Vora Hub] Could not download %s (HTTP %d: %s)"):format(
        route.name,
        response.StatusCode,
        response.StatusMessage
    ))
end

local module, compileError = loadstring(response.Body, "@VoraHub/" .. route.name)
if not module then
    error("[Vora Hub] " .. tostring(compileError))
end

return module()
