-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TipsUi = RuntimeLib.import(script, script.Parent, "tips-ui").TipsUi

return function(p1) -- line: 5
    -- upvalues: src (copy), TipsUi (copy)
    local v1 = src.mount(src.createElement(TipsUi, {
        Text = "Kits are important! Try equipping a kit from the “Kits” menu."
    }), p1)

    return function() -- line: 9
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
