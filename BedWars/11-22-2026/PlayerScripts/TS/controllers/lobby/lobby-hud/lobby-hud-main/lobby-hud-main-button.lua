-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, Padding = out.ColorUtil, out.DeviceUtil, out.Empty, out.Padding
local AudioManager = out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local UnlocksConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "unlocks", "unlocks-config").UnlocksConfig

local function v1(p1, p2) -- line: 20
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), UnlocksConfig (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = p1.Text == "Kits"
    local v4

    if v3 then
        local v5 = not not (DeviceUtil.isHoarceKat() or Players.LocalPlayer:GetAttribute("ShowKitHelper") == true)

        v4 = v5 and (p1.store.Bedwars.kit == BedwarsKit.NONE or p1.store.Bedwars.kit == nil)
        v3 = UnlocksConfig.isFreeKitsEventActive() and not v4
    else
        v4 = v3
    end

    useEffect(function() -- line: 27
        -- upvalues: v2 (copy), Maid (copy), TweenService (copy)
        local v6 = Maid.new()
        local v7 = v2:getValue()

        if v7 then
            local v8 = TweenService:Create(v7, TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true, 1), {
                Position = UDim2.new(0.5, 0, 0.7, -4)
            })

            v8:Play()
            v6:GiveTask(v8)
        end

        return function() -- line: 37
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v9, v10 in FrameProps do
            t1[v9] = v10
        end
    end

    t1[src.Event.Activated] = function() -- line: 52
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.OnClick()
    end

    local t2 = {}
    local v11 = #t2
    local v12 = v4 and src.createFragment({
        NewPlayerHint = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, -0.2),
            AnchorPoint = Vector2.new(0.5, 1)
        }, {
            HelperText = src.createElement("TextLabel", {
                Text = "Equip a kit!",
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                Position = UDim2.fromScale(0, -0.2),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1
                })
            }),
            DownArrowImage = src.createElement("ImageLabel", {
                Position = UDim2.fromScale(0.5, 0.7),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = "RelativeYY",
                Image = BedwarsImageId.ARROW_DOWN_1,
                BackgroundTransparency = 1,
                [src.Ref] = v2,
                LayoutOrder = 2
            })
        })
    })

    if v12 then
        t2[v11 + 1] = v12
    end

    local v13 = #t2

    t2[v13 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    v3 = v3 and src.createElement("TextLabel", {
        Text = "🔥 ALL KITS FREE!",
        TextScaled = true,
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 1),
        Position = UDim2.fromScale(0.5, -0.9),
        AnchorPoint = Vector2.new(0.5, 0),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextSize = DeviceUtil.isSmallScreen() and 12 or 14
    }, {
        src.createElement("UIStroke", {
            Transparency = 0.3,
            Color = Color3.fromRGB(0, 0, 0)
        })
    })

    if v3 then
        t2[v13 + 2] = v3
    end

    local v14 = #t2
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 3)
        }),
        src.createElement(Padding, {
            Padding = {
                Vertical = 6,
                Horizontal = 4
            }
        })
    }
    local v15 = #t5
    local v16 = p1.Icon ~= nil and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Image = p1.Icon,
        Size = UDim2.fromScale(1, 0.8)
    })

    if v16 then
        t5[v15 + 1] = v16
    end

    t5[#t5 + 1] = src.createElement("TextLabel", {
        TextScaled = true,
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Text = string.upper(p1.Text),
        Size = UDim2.fromScale(0.7, 1),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextSize = DeviceUtil.isSmallScreen() and 12 or 14
    })
    t2.Content = src.createElement(Empty, t4, t5)

    local v18 = p1[src.Children]

    if v18 then
        for v19, v20 in v18 do
            if type(v19) == "number" then
                t2[v14 + v19] = v20
            else
                t2[v19] = v20
            end
        end
    end

    return src.createElement("ImageButton", t1, t2)
end

return {
    LobbyHudMainButton = src2.new(src)(v1)
}
