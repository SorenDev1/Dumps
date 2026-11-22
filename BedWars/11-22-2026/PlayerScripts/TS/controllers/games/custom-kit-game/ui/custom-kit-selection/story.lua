-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CustomKitGame_KitSelectionGUI = RuntimeLib.import(script, script.Parent, "custom-kit-game-kit-selection-gui").CustomKitGame_KitSelectionGUI

return function(p1) -- line: 5
    -- upvalues: src (copy), CustomKitGame_KitSelectionGUI (copy)
    local v1 = src.mount(src.createElement(CustomKitGame_KitSelectionGUI, {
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
        OnKitClicked = function() -- OnKitClicked | line: 18
            return true
        end
    }), p1)

    return function() -- line: 22
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
