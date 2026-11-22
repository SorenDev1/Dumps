-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, AudioManager = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local HalloweenAbilityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-util").HalloweenAbilityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HalloweenAbilityCharacterPanel = RuntimeLib.import(script, script.Parent, "halloween-ability-character-panel").HalloweenAbilityCharacterPanel

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), AudioManager (copy), src (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), HalloweenAbilityUtil (copy), default (copy), GameSound (copy), Theme (copy), HalloweenAbilityCharacterPanel (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(BedwarsKit.NONE)
    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9

    v9 = function(p3) -- line: 28
        -- upvalues: v9 (ref), v3 (copy)
        if p3 < 4 then
            task.delay(0.5, function() -- line: 30
                -- upvalues: p3 (copy), v9 (ref), v3 (copy)
                v3(p3 + 1)
                v9(p3 + 1)
            end)
        end
    end

    local function v10(p4) -- line: 36
        -- upvalues: v5 (copy), v6 (copy), v7 (copy), v8 (copy), getBedwarsKitMeta (copy)
        local v11 = v6:getValue()
        local v12 = v7:getValue()
        local v13 = v8:getValue()
        local v14 = getBedwarsKitMeta(p4)

        if v12 then
            v12.Text = v14.name
        end

        if v13 then
            v13.Text = v14.description
        end

        if v11 then
            v11.Visible = true
        end

        v5(p4)
    end

    useEffect(function() -- line: 52
        -- upvalues: v9 (ref)
        v9(0)
    end, {})

    local function v15(p5) -- line: 55
        -- upvalues: Flamework (copy), AudioManager (copy), HalloweenAbilityUtil (copy), default (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)

        local v16 = HalloweenAbilityUtil.halloweenStarterAbilityMap[p5]

        if v16 then
            default.Client:GetNamespace("Halloween2024Remotes"):Get("RequestSkillUpgrade"):SendToServer({
                level = 1,
                halloweenAbilityType = v16
            })
        else
            warn("Starter ability for " .. p5 .. " is undefined.")
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("HalloweenAbilityInitialSelectionApp")
    end

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.9,
            DisableCloseOnClick = true,
            AppId = p1.AppId
        })
    }
    local v17 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Modal = true,
        Size = UDim2.fromScale(1, 0.9),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.04, 0)
        }),
        src.createElement("TextLabel", {
            Text = "Select Your Power",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 0,
            TextScaled = true,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.08),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = Enum.Font.LuckiestGuy,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Color3.fromRGB(255, 200, 0)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromHex("#fb6809"), Color3.fromHex("#fad300"))
            })
        })
    }
    local _ = #t4
    local t5 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.6, 0.65)
    }
    local t6 = {}
    local v18 = #t6
    local v19 = v2 >= 1 and src.createElement(HalloweenAbilityCharacterPanel, {
        bedwarsKit = BedwarsKit.SUMMONER,
        Position = UDim2.fromScale(-0.075, 0.5),
        OnClick = function() -- OnClick | line: 128
            -- upvalues: v10 (copy), BedwarsKit (copy)
            v10(BedwarsKit.SUMMONER)
        end,
        Selected = v4 == BedwarsKit.SUMMONER
    })

    if v19 then
        t6[v18 + 1] = v19
    end

    local v20 = #t6
    local v21 = v2 >= 2 and src.createElement(HalloweenAbilityCharacterPanel, {
        bedwarsKit = BedwarsKit.SORCERER,
        Position = UDim2.fromScale(0.525, 0.5),
        OnClick = function() -- OnClick | line: 140
            -- upvalues: v10 (copy), BedwarsKit (copy)
            v10(BedwarsKit.SORCERER)
        end,
        Selected = v4 == BedwarsKit.SORCERER
    })

    if v21 then
        t6[v20 + 1] = v21
    end

    local v22 = #t6
    local v23 = v2 >= 3 and src.createElement(HalloweenAbilityCharacterPanel, {
        bedwarsKit = BedwarsKit.REBELLION_LEADER,
        Position = UDim2.fromScale(0.825, 0.5),
        OnClick = function() -- OnClick | line: 152
            -- upvalues: v10 (copy), BedwarsKit (copy)
            v10(BedwarsKit.REBELLION_LEADER)
        end,
        Selected = v4 == BedwarsKit.REBELLION_LEADER
    })

    if v23 then
        t6[v22 + 1] = v23
    end

    t4.CharacterArea = src.createElement("Frame", t5, t6)
    t4.BottomContainer = src.createElement("Frame", {
        [src.Ref] = v6,
        Size = UDim2.fromScale(0.7, 0.2),
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.backgroundPrimary,
        BackgroundTransparency = 0,
        LayoutOrder = 2,
        Visible = false
    }, {
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(56, 0, 64)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 0, 64))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.15, 0),
                NumberSequenceKeypoint.new(0.4, 0),
                NumberSequenceKeypoint.new(0.6, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        InfoArea = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.75, 1)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromHex("#fb6809"), Color3.fromHex("#fad300"))
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0)
            }),
            Name = src.createElement("TextLabel", {
                [src.Ref] = v7,
                Text = "Name",
                Size = UDim2.fromScale(0.9, 0.3),
                TextColor3 = Color3.fromRGB(255, 252, 135),
                BackgroundTransparency = 1,
                Font = Enum.Font.LuckiestGuy,
                TextScaled = true,
                LayoutOrder = 0
            }),
            Description = src.createElement("TextLabel", {
                [src.Ref] = v8,
                Text = "Description",
                Size = UDim2.fromScale(0.9, 0.5),
                TextColor3 = Color3.fromRGB(255, 252, 135),
                BackgroundTransparency = 1,
                Font = Enum.Font.Roboto,
                TextScaled = true,
                LayoutOrder = 1
            })
        }),
        ConfirmButton = src.createElement("ImageButton", {
            Size = UDim2.fromScale(0.15, 0.9),
            BackgroundColor3 = ColorUtil.WHITE,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            [src.Event.Activated] = function() -- line: 226
                -- upvalues: v4 (copy), v15 (copy)
                v15(v4)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIGradient", {
                Rotation = 45,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHex("#fb6809")),
                    ColorSequenceKeypoint.new(1, Color3.fromHex("#fad300"))
                })
            }),
            src.createElement("TextLabel", {
                Text = "GO!",
                BackgroundTransparency = 1,
                TextScaled = true,
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.8, 0.8),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.55),
                Font = Enum.Font.LuckiestGuy,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })
    })
    t2[v17 + 1] = src.createElement("ImageButton", t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

local v24 = src2.new(src)(v1)

return {
    HalloweenAbilityInitialSelectionApp = src3.connect(function(_, p7) -- line: 255
        local t15 = {}

        for v25, v26 in p7 do
            t15[v25] = v26
        end

        return t15
    end)(v24)
}
