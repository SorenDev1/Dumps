-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local GlitchedMatchAnnouncement = RuntimeLib.import(script, script.Parent, "glitched-match-announcement").GlitchedMatchAnnouncement

return function(p1) -- line: 5
    -- upvalues: src (copy), GlitchedMatchAnnouncement (copy)
    local v1 = src.mount(src.createElement(GlitchedMatchAnnouncement, {
        tonedDownEffects = true
    }), p1)

    return function() -- line: 9
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
