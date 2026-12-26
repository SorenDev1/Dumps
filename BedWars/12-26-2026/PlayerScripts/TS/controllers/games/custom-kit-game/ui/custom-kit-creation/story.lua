-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CustomKitCreation_MainGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-main-gui").CustomKitCreation_MainGUI

return function(p1) -- line: 5
    -- upvalues: src (copy), CustomKitCreation_MainGUI (copy)
    local v1 = src.mount(src.createElement(CustomKitCreation_MainGUI, {
        CustomKits = {
            {
                name = "My Kit",
                id = "0",
                stats = {},
                abilities = {}
            },
            {
                name = "Your Kit",
                id = "1",
                stats = {},
                abilities = {}
            }
        },
        OnSave = function() -- OnSave | line: 18
            return true
        end
    }), p1)

    return function() -- line: 22
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
