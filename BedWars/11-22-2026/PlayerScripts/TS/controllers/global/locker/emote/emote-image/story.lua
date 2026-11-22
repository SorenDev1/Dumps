-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteImage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-image").EmoteImage

return function(p1) -- line: 6
    -- upvalues: src (copy), EmoteType (copy), EmoteImage (copy)
    local v1 = src.mount(src.createElement(EmoteImage, {
        Emote = EmoteType.ANGRY_BUILDER
    }), p1)

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
