-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local AchievementNotification = RuntimeLib.import(script, script.Parent, "achievement-notification").AchievementNotification

return function(p1) -- line: 6
    -- upvalues: src (copy), AchievementId (copy), AchievementNotification (copy)
    local v1 = src.mount(src.createElement(AchievementNotification, {
        Id = AchievementId.DAMAGE_LEGEND_1
    }), p1)

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
