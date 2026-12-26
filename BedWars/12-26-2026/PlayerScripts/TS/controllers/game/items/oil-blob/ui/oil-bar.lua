-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local JackBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "jack", "jack-util").JackBalance

local function v1(_, p2) -- line: 10
    -- upvalues: ProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), JackBalance (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local OilAmount = Players.LocalPlayer:GetAttribute("OilAmount")

    if OilAmount == nil then
        OilAmount = 0
    end

    local v2, v3 = useState(OilAmount)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 20
        -- upvalues: v3 (copy), KnitClient (copy), Maid (copy)
        local v7 = Maid.new()

        v7:GiveTask(task.spawn(function() -- line: 22
            -- upvalues: v3 (copy), KnitClient (copy)
            while true do
                local v8 = task.wait(0.5)

                if v8 ~= 0 and v8 == v8 and v8 then
                    v3((KnitClient.Controllers.OilSpitterController:getDisplayOilAmount()))
                    continue
                end

                break
            end
        end))

        return function() -- line: 57
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 61
        -- upvalues: v2 (copy), v5 (copy), JackBalance (copy)
        v5(v2 / JackBalance.MAX_OIL)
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
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            AcceptZero = true,
            Progress = v4,
            BarRef = v6,
            BarColor = Color3.fromRGB(0, 0, 0),
            Title = {
                text = "Oil",
                color = Color3.fromRGB(255, 255, 255)
            },
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    OilBar = src2.new(src)(v1)
}
