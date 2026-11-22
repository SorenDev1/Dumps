-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BillboardUI = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "billboard", "ui", "billboard-ui").BillboardUI

return function(p1) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy), BillboardUI (copy)
    local v1 = src.mount(src.createElement("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(250, 50),
        BackgroundColor3 = ColorUtil.hexColor(32633329)
    }, {
        src.createElement(BillboardUI, {
            ItemPadding = UDim.new(0, 5),
            Texts = {
                {
                    Text = "Bedwars (Squads)",
                    TextColor = ColorUtil.hexColor(16382311),
                    LabelSize = UDim2.fromScale(1, 0.6)
                },
                {
                    Text = "Teams of 4",
                    TextColor = ColorUtil.hexColor(10088686),
                    LabelSize = UDim2.fromScale(0.5, 0.35)
                }
            }
        })
    }), p1)

    return function() -- line: 27
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
