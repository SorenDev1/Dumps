-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ActionButton, UIUtil = out.ActionButton, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: ActionButton (copy), UIUtil (copy), src (copy), default (copy), Theme (copy)
    local _ = p2.useState

    return src.createFragment({
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            AnchorPoint = Vector2.new(0.5, 1),
            LayoutOrder = Theme.abilityActionBarPriority,
            Position = UIUtil:getActionBarPosition(),
            Text = tostring(p1.amount),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            Size = Theme.actionBarButtonSize
        }),
        src.createElement(ActionButton, {
            actionName = "release-item",
            text = "Release Item",
            priority = 50,
            onActivated = function() -- onActivated | line: 26
                -- upvalues: p1 (copy), default (copy)
                default.Client:Get("DropDroneItem"):SendToServer({
                    position = p1.drone:GetPrimaryPartCFrame().Position,
                    direction = p1.drone:GetPrimaryPartCFrame().LookVector
                })
            end,
            interactionKey = Enum.KeyCode.X
        })
    })
end

return {
    DroneItemUi = src2.new(src)(v1)
}
