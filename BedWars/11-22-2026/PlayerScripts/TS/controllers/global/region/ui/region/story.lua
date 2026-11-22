-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local QueueRegionButton = RuntimeLib.import(script, script.Parent, "region-button").QueueRegionButton

return function(p1) -- line: 5
    -- upvalues: src (copy), QueueRegionButton (copy)
    local v1 = src.mount(src.createElement(QueueRegionButton, {
        Region = "NA"
    }), p1)

    return function() -- line: 9
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
