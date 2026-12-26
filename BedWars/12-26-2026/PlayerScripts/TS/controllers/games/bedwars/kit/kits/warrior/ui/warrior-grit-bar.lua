-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local WarriorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "warrior", "warrior-kit-util").WarriorUtil

local function v1(_, p2) -- line: 9
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), WarriorUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), Maid (copy), Players (copy), WarriorUtil (copy)
        local v7 = Maid.new()

        v7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(WarriorUtil.GRIT_ATTRIBUTE):Connect(function() -- line: 17
            -- upvalues: v3 (copy), Players (copy), WarriorUtil (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(WarriorUtil.GRIT_ATTRIBUTE)

            if Attribute == nil then
                Attribute = 0
            end

            v3(Attribute)
        end))

        return function() -- line: 25
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 29
        -- upvalues: v2 (copy), v5 (copy)
        v5(v2 / 100)
    end, { v2 })

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.1),
            Position = UDim2.new(0.5, 0, 0, 0),
            Size = UDim2.new(0, 3, 0.9, 0),
            BackgroundColor3 = Color3.fromRGB(84, 84, 84)
        }),
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            AcceptZero = true,
            Progress = v4,
            BarRef = v6,
            BarColor = Color3.fromRGB(250, 255, 0),
            Size = UDim2.fromScale(1, 1),
            ChangingBarColor = {
                MinBarColor = Color3.fromRGB(250, 255, 0),
                MaxBarColor = Color3.fromRGB(255, 61, 61)
            }
        })
    })
end

return {
    WarriorGritBar = src2.new(src)(v1)
}
