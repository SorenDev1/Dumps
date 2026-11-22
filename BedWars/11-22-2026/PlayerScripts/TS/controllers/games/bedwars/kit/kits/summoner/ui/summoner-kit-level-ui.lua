-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, ProgressBar = out.ColorUtil, out.DeviceUtil, out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local summoner_getPlayerSpellLevel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-util").summoner_getPlayerSpellLevel
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(_, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), ProgressBar (copy), src (copy), Players (copy), summoner_getPlayerSpellLevel (copy), default (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(1)
    local v6, v7 = useState(2)
    local v8, v9 = useState("0%")
    local v10 = useState(true)
    local v11 = useState(ColorSequence.new(ColorUtil.hexColor(14363435), ColorUtil.hexColor(14573407)))

    DeviceUtil.isMobileControls()
    useEffect(function() -- line: 27
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), Players (copy), summoner_getPlayerSpellLevel (copy), default (copy)
        default.Client:Get("SummonerLevelUpProgressFromServer"):Connect(function(p3) -- line: 28
            -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), Players (copy), summoner_getPlayerSpellLevel (copy)
            local progress = p3.progress

            v3(progress)

            local v12 = summoner_getPlayerSpellLevel(Players.LocalPlayer)

            if v12 == nil then
                return nil
            end

            v5(v12)

            local v13 = if v12 == 4 then nil else v12 + 1

            v7(v13)

            local v16 = tostring((math.floor(progress * 100))) .. "%"

            if v13 ~= nil then
                v9(v16)
            else
                v9("Max Level")
            end
        end)
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.6, 0.04),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t2

    if v10 then
        local t3 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t4 = {
            src.createElement(ProgressBar, {
                AcceptZero = true,
                Size = UDim2.fromScale(1, 1),
                Progress = v2,
                BarGradient = v11,
                BarCornerRadius = UDim.new(0.25, 0),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        }
        local v17 = #t4
        local v18 = v6 ~= nil and src.createElement("TextLabel", {
            TextScaled = true,
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.95, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "Lv. " .. tostring(v4),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })

        if v18 then
            t4[v17 + 1] = v18
        end

        local v19 = #t4
        local v20 = v6 ~= nil and src.createElement("TextLabel", {
            TextScaled = true,
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.95, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "Lv. " .. tostring(v6),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Center
        })

        if v20 then
            t4[v19 + 1] = v20
        end

        t4[#t4 + 1] = src.createElement("TextLabel", {
            TextScaled = true,
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.95, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = v8,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
        v10 = src.createElement(Empty, t3, t4)
    end

    local t5 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {}
    local v21 = #t6

    if v10 then
        t6[v21 + 1] = v10
    end

    t2.SummonerLevelUpBar = src.createElement(Empty, t5, t6)

    return src.createElement(Empty, t1, t2)
end

src2.new(src)(v1)

return {
    SummonerKitLevelUI = src2.new(src)(v1)
}
