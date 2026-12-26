-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Empty = out.Button, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: Button (copy), Empty (copy), src (copy), Theme (copy)
    local _ = p2.useState

    local function v2() -- line: 11
        -- upvalues: p1 (copy)
        p1.EquipKit()
    end

    return src.createElement(Empty, {
        Size = p1.Size or UDim2.fromScale(1, 1)
    }, {
        src.createElement(Button, {
            Text = "<b>ENTER TRAINING!</b>",
            Selectable = false,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = v2,
            TextLabel = {
                Size = UDim2.fromScale(0, 0.5),
                AutomaticSize = Enum.AutomaticSize.X
            }
        })
    })
end

return {
    TrainingRoomKitSelectionEquipButton = src2.new(src)(v1)
}
