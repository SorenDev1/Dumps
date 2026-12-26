-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateMatchHud = RuntimeLib.import(script, script.Parent, "create-match-hud").CreateMatchHud
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 6
    -- upvalues: src (copy), CreateMatchHud (copy), images (copy)
    local v1 = src.mount(src.createElement(CreateMatchHud, {
        mapName = "Hide N Seek Yacht",
        mapImage = images.ui.custom_match.custom_match_story_map_thumbnail
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
