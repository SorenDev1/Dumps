-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local UIUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local UnmountDodoApp = src.Component:extend("UnmountDodoApp")

function UnmountDodoApp.init(p1) -- line: 11
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
end

function UnmountDodoApp.render(p2) -- line: 14
    -- upvalues: UIUtil (copy), src (copy), Theme (copy)
    return src.createElement("ImageButton", {
        Size = Theme.actionBarButtonSize,
        Position = UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 22
            -- upvalues: p2 (copy)
            p2.props.unmountCallback()
        end
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4.675675675675675
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Font = "Roboto",
            RichText = true,
            TextScaled = true,
            Size = UDim2.fromScale(0.8, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "<b>Dismount (" .. p2.props.interactionKey.Name .. ")</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

function UnmountDodoApp.didMount(p3) -- line: 43
    -- upvalues: UserInputService (copy)
    p3.maid:GiveTask(UserInputService.InputEnded:Connect(function(p4, p5) -- line: 44
        -- upvalues: p3 (copy)
        if p4.KeyCode == p3.props.interactionKey and not p5 then
            p3.props.unmountCallback()
        end
    end))
end

function UnmountDodoApp.willUnmount(p6) -- line: 50
    p6.maid:DoCleaning()
end

return {
    UnmountDodoApp = UnmountDodoApp
}
