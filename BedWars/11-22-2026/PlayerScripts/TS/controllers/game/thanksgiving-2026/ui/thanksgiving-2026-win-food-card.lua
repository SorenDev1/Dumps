-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local v1 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHex("4E5082")),
    ColorSequenceKeypoint.new(1, Color3.fromHex("2E2F4E"))
})
local v2 = Font.fromName("Roboto", Enum.FontWeight.Bold)

local function v3(p1, p2) -- line: 28
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), TweenService (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), v1 (copy), v2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4 = DeviceUtil.isHoarceKat()
    local v5, v6 = useState(if v4 then 3 else KnitClient.Controllers.Thanksgiving2026WinFoodController:getWinFood())
    local v7 = src.createRef()

    useEffect(function() -- line: 36
        -- upvalues: v4 (copy), v6 (copy), KnitClient (copy)
        if v4 then
            return nil
        end

        local connection = KnitClient.Controllers.Thanksgiving2026WinFoodController.winFoodChanged:Connect(function(p3) -- line: 40
            -- upvalues: v6 (copy)
            return v6(p3)
        end)

        return function() -- line: 43
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 48
        -- upvalues: v5 (copy), v7 (copy), TweenService (copy)
        local v8 = v7:getValue()

        if not v8 or v5 <= 0 then
            return nil
        end

        TweenService:Create(v8, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
    end, { v5 })

    local v9 = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY]
    local v10 = v5 > 0

    return src.createFragment({
        Thanksgiving2026WinFoodCard = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v10 and 98 or 0),
            LayoutOrder = p1.LayoutOrder,
            Visible = v10
        }, {
            Card = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.fromOffset(0, 64),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIScale", {
                    Scale = 0,
                    [src.Ref] = v7
                }),
                src.createElement("UICorner"),
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = v1
                }),
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 18)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                }),
                Icon = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(48, 48),
                    Image = v9.icon,
                    ScaleType = Enum.ScaleType.Fit
                }),
                Amount = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextSize = 36,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(0, 48),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Text = "+" .. tostring(v5),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = v2,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    })
end

return {
    Thanksgiving2026WinFoodCard = src2.new(src)(v3)
}
