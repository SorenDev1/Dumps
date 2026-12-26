-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, ProgressBar = out.ColorUtil, out.DeviceUtil, out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(_, p2) -- line: 13
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), ProgressBar (copy), src (copy), Players (copy), default (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)
    local v6, v7 = useState("0%")
    local v8, v9 = useState(true)
    local v10, v11 = useState("")
    local v12, v13 = useState(ColorSequence.new(ColorUtil.hexColor(14363435), ColorUtil.hexColor(14573407)))

    DeviceUtil.isMobileControls()
    useEffect(function() -- line: 23
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), Players (copy), default (copy)
        default.Client:OnEvent("AngelProgress", function(p3) -- line: 30
            -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy)
            v5(p3.level)

            if p3.level >= 4 then
                v3(1)
                v7("")
                v9(false)
            else
                local newProgress = p3.newProgress

                v3(newProgress)
                v7(tostring((math.floor(newProgress * 100))) .. "%")
            end
        end)

        local function v17() -- line: 40
            -- upvalues: v11 (copy), v13 (copy), Players (copy)
            local AngelType = Players.LocalPlayer:GetAttribute("AngelType")

            v11(AngelType)

            if AngelType == "Light" then
                v13(ColorSequence.new(Color3.fromRGB(255, 217, 196), Color3.fromRGB(255, 184, 74)))
            elseif AngelType == "Void" then
                v13(ColorSequence.new(Color3.fromRGB(173, 133, 207), Color3.fromRGB(51, 8, 87)))
            end
        end

        local function v18() -- line: 49
            -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), Players (copy)
            local AngelTier = Players.LocalPlayer:GetAttribute("AngelTier")

            if AngelTier == nil then
                AngelTier = 0
            end

            v5(AngelTier)

            if not (AngelTier >= 4) then
                return
            end

            v3(1)
            v7("")
            v9(false)
        end

        local function v19() -- line: 62
            -- upvalues: v3 (copy), v7 (copy), Players (copy)
            local AngelTier = Players.LocalPlayer:GetAttribute("AngelTier")

            if AngelTier == nil then
                AngelTier = 0
            end

            if AngelTier >= 4 then
                return nil
            end

            local AngelProgress = Players.LocalPlayer:GetAttribute("AngelProgress")

            if AngelProgress == nil then
                AngelProgress = 0
            end

            v3(AngelProgress)
            v7(tostring((math.floor(AngelProgress * 100))) .. "%")
        end

        Players.LocalPlayer:GetAttributeChangedSignal("AngelType"):Connect(v17)
        Players.LocalPlayer:GetAttributeChangedSignal("AngelTier"):Connect(v18)
        Players.LocalPlayer:GetAttributeChangedSignal("AngelProgress"):Connect(v19)

        if Players.LocalPlayer:GetAttribute("AngelType") ~= nil then
            v17()
        end

        local AngelTier = Players.LocalPlayer:GetAttribute("AngelTier")

        if AngelTier == nil then
            AngelTier = 0
        end

        v5(AngelTier)

        if AngelTier >= 4 then
            v3(1)
            v7("")
            v9(false)
        end

        local AngelTier2 = Players.LocalPlayer:GetAttribute("AngelTier")

        if AngelTier2 == nil then
            AngelTier2 = 0
        end

        if AngelTier2 >= 4 then
            return
        end

        local AngelProgress = Players.LocalPlayer:GetAttribute("AngelProgress")

        if AngelProgress == nil then
            AngelProgress = 0
        end

        v3(AngelProgress)
        v7(tostring((math.floor(AngelProgress * 100))) .. "%")
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.7, 0.08),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.8)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        AngelLevelUI = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("TextLabel", {
                TextScaled = true,
                TextStrokeTransparency = 1,
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(1, 1),
                Text = if v4 >= 4 then "Angelic Tier MAX" else "Angelic Tier " .. tostring(v4),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                TextStrokeTransparency = 1,
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(1, 1),
                Text = v10,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Right
            })
        })
    }
    local _ = #t2
    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.5)
    }
    local t6 = {}
    local v26 = #t6
    local v27 = v8 and src.createElement(ProgressBar, {
        AcceptZero = true,
        Title = {
            text = v6
        },
        Size = UDim2.fromScale(1, 1),
        Progress = v2,
        BarGradient = v12
    })

    if v27 then
        t6[v26 + 1] = v27
    end

    t2.AngelProgressBar = src.createElement(Empty, t5, t6)

    return src.createElement(Empty, t1, t2)
end

local v28 = src2.new(src)(v1)

return {
    AngelKitApp = src3.connect(function(_, p5) -- line: 156
        local t7 = {}

        for v29, v30 in p5 do
            t7[v29] = v30
        end

        return t7
    end)(v28)
}
