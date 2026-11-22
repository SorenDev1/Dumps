-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local VersusHud = RuntimeLib.import(script, script.Parent, "versus-hud").VersusHud

return function(p1) -- line: 8
    -- upvalues: OfflinePlayerUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy), VersusHud (copy)
    local t1 = {
        Name = "AsenDevIsSuperCool",
        offlinePlayer = OfflinePlayerUtil.Dummy.Asen,
        teamColor = Theme.mcAqua,
        stat = {
            value = 3,
            icon = BedwarsImageId.WINSTREAK
        }
    }
    local t2 = {
        Name = "Sprux",
        offlinePlayer = OfflinePlayerUtil.Dummy.oiogy,
        teamColor = Theme.mcGreen,
        stat = {
            value = 5,
            icon = BedwarsImageId.WINSTREAK
        }
    }
    local v1 = src.mount(src.createElement(VersusHud, {
        TeamA = t1,
        TeamB = t2
    }), p1)

    return function() -- line: 31
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
