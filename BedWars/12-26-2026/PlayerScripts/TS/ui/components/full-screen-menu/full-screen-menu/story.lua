-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent, "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent, "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets

return function(p1) -- line: 6
    -- upvalues: src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy)
    local t1 = {}
    local t2 = {}

    for v1, v2 in FullScreenMenuBackgroundPresets.BACKGROUND_BLUR_PRESET do
        t2[v1] = v2
    end

    t2.OnClick = function() -- line: 13
        print("backgroundclick")
    end

    t1.Background = t2
    t1.BackButton = {
        OnClick = function() -- OnClick | line: 18
            print("back")
        end
    }
    t1.ExitButton = {
        OnClick = function() -- OnClick | line: 23
            print("exit")
        end
    }

    local v3 = src.mount(src.createElement(FullScreenMenu, t1), p1)

    return function() -- line: 28
        -- upvalues: v3 (copy), src (copy)
        src.unmount(v3)
    end
end
