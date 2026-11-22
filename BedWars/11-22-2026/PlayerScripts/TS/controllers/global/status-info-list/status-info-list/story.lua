-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local StarCollectorDisplay = RuntimeLib.import(script, script.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "star-collector", "ui", "star-collector-display").StarCollectorDisplay
local StatusInfoList = RuntimeLib.import(script, script.Parent, "status-info-list").StatusInfoList

return function(p1) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), signal (copy), StarCollectorDisplay (copy), StatusInfoList (copy)
    local v1
    local v2 = signal.new()
    local v3 = src.mount(src.createElement(StatusInfoList, {
        SetupRef = function(p2) -- SetupRef | line: 12
            -- upvalues: v1 (ref), v2 (copy)
            v1 = p2
            v2:Fire(p2)
        end
    }), p1)
    local t2 = {}
    local connection = v2:Connect(function(p3) -- line: 19
        -- upvalues: t2 (copy), ColorUtil (copy), src (copy), StarCollectorDisplay (copy)
        table.insert(t2, (src.mount(src.createElement(StarCollectorDisplay, {
            greenStars = 0,
            yellowStars = 11
        }), p3)))
        table.insert(t2, (src.mount(src.createElement("TextLabel", {
            Text = "TEST",
            BackgroundColor3 = ColorUtil.BLACK,
            Size = UDim2.fromScale(1, 1),
            TextColor3 = ColorUtil.WHITE
        }), p3)))
    end)

    return function() -- line: 35
        -- upvalues: v3 (copy), t2 (copy), connection (copy), src (copy)
        src.unmount(v3)

        local function v6(p4) -- line: 38
            -- upvalues: src (copy)
            src.unmount(p4)
        end

        for v7, v8 in t2 do
            local _ = v7 - 1

            src.unmount(v8)
        end

        connection:Disconnect()
    end
end
