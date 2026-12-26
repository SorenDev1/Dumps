-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local SorcererKit = RuntimeLib.import(script, script.Parent, "spell-tracker").SorcererKit

return function(p1) -- line: 5
    -- upvalues: src (copy), SorcererKit (copy)
    local v1 = src.mount(src.createElement(SorcererKit, {
        progress = 0.5,
        spellCharges = 1
    }), p1)

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
