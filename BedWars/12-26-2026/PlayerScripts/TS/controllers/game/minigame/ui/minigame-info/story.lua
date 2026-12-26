-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta")
local getMinigameMeta, MinigameType = v1.getMinigameMeta, v1.MinigameType
local MinigameInfo = RuntimeLib.import(script, script.Parent, "minigame-info").MinigameInfo

return function(p1) -- line: 8
    -- upvalues: src (copy), getMinigameMeta (copy), MinigameType (copy), MinigameInfo (copy)
    local v2 = src.mount(src.createElement(MinigameInfo, {
        minigame = getMinigameMeta(MinigameType.SNOWBALL_DODGEBALL),
        startTime = os.time() + 10
    }), p1)

    return function() -- line: 13
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
