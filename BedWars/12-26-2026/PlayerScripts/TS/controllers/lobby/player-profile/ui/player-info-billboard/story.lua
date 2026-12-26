-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local PlayerInfoBillboard = RuntimeLib.import(script, script.Parent, "player-info-billboard").PlayerInfoBillboard

return function(p1) -- line: 5
    -- upvalues: src (copy), PlayerInfoBillboard (copy)
    local v1 = src.mount(src.createElement(PlayerInfoBillboard, {
        UserId = 4555591649,
        ScreenPosition = Vector3.new(50, 50, 0),
        HelperText = "Double Click"
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
