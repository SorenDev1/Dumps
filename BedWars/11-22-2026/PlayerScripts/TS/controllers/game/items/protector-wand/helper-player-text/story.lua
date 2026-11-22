-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local HelperPlayerText = RuntimeLib.import(script, script.Parent, "helper-player-text").HelperPlayerText

return function(p1) -- line: 5
    -- upvalues: src (copy), HelperPlayerText (copy)
    local v1 = src.mount(src.createElement(HelperPlayerText, {
        HelperText = "No Teammate Nearby!"
    }), p1)

    return function() -- line: 9
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
