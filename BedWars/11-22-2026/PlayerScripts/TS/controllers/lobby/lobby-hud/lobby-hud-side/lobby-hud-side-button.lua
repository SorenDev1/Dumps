-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, AudioManager, TooltipContainer, UILayers = out.Padding, out.AudioManager, out.TooltipContainer, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FULL = "full"
t1.full = "FULL"
self.SHORT = "short"
t1.short = "SHORT"
self.ICON = "icon"
t1.icon = "ICON"

local function v2(p1, p2) -- line: 33
    -- upvalues: Flamework (copy), AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TooltipContainer (copy), UILayers (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), self (copy)
    local _ = p2.useState
    local PlayerLevel = p1.PlayerLevel

    if PlayerLevel == nil then
        local v3

        if DeviceUtil.isHoarceKat() then
            v3 = 0
        else
            v3 = KnitClient.Controllers.PlayerLevelController:getPlayerLevel()

            if v3 == nil then
                v3 = 0
            end
        end

        PlayerLevel = v3
    end

    local v4 = p1.LevelLocked ~= nil and PlayerLevel < p1.LevelLocked
    local FrameProps = p1.FrameProps

    if FrameProps ~= nil then
        FrameProps = FrameProps.BackgroundColor3
    end

    if FrameProps == nil then
        FrameProps = Theme.backgroundPrimary
    end

    local v5 = if DeviceUtil.isSmallScreen() then UDim2.fromOffset(70, 70) else UDim2.fromOffset(80, 80)
    local _ = Enum.FillDirection.Vertical

    UDim.new(0.1, 0)

    local _ = Enum.HorizontalAlignment.Center
    local v6 = UDim2.fromScale(0.9, 0.9)
    local v7 = UDim2.fromScale(1, 0.4)
    local v8, v10, v11
    local v9 = v7

    if p1.Variant == self.ICON then
        v10 = if DeviceUtil.isSmallScreen() then UDim2.new(1, 0, 0, 30) else UDim2.new(1, 0, 0, 40)
        v11 = 3
        v8 = UDim2.fromScale(0.95, 0.95)
    else
        if p1.Variant == self.SHORT then
            v10 = if DeviceUtil.isSmallScreen() then UDim2.new(1, 0, 0, 30) else UDim2.new(1, 0, 0, 40)

            local _ = Enum.FillDirection.Horizontal
            local _ = Enum.HorizontalAlignment.Center

            UDim.new(0.075, 0)
            v8 = UDim2.fromScale(0.95, 0.75)
            v9 = UDim2.fromScale(0.9, 0.6)

            local TextLabelProps = p1.TextLabelProps

            if TextLabelProps ~= nil then
                TextLabelProps = TextLabelProps.TextXAlignment
            end

            if not TextLabelProps then
                local t4 = {}
                local TextLabelProps = p1.TextLabelProps

                if type(TextLabelProps) == "table" then
                    for v12, v13 in TextLabelProps do
                        t4[v12] = v13
                    end
                end

                t4.TextXAlignment = Enum.TextXAlignment.Center
                p1.TextLabelProps = t4
            end
        else
            v10 = v5
            v8 = v6
        end

        v11 = 4
    end

    local t5 = {
        BorderSizePixel = 0,
        Size = v10,
        BackgroundColor3 = ColorUtil.WHITE,
        Image = p1.BackgroundImage,
        ScaleType = Enum.ScaleType.Crop,
        BackgroundTransparency = p1.RemoveBackgroundColoring and 1 or 0
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v14, v15 in FrameProps2 do
            t5[v14] = v15
        end
    end

    local Activated = src.Event.Activated
    local v16 = v4

    t5[Activated] = function() -- line: 109
        -- upvalues: p1 (copy), v16 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), BedwarsAppIds (copy), GameSound (copy)
        if v16 then
            AudioManager:playAudio(GameSound.UI_ERROR)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                HideSecondaryBtn = true,
                Title = p1.Text .. " Unavailable",
                Body = "\nMust be Level <b>" .. tostring(p1.LevelLocked) .. "</b> to access <b>" .. p1.Text .. "</b>.\n\nPlay a game to level up!",
                OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 115
                    -- upvalues: Flamework (copy), UILayers (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                end,
                PrimaryBtnProps = {
                    Text = "OK"
                }
            })

            return nil
        end

        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.OnClick()
    end

    local v18

    if v4 then
        local t7 = {
            BorderSizePixel = 0,
            ZIndex = 10,
            BackgroundTransparency = 0.3,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local FrameProps = p1.FrameProps

        if FrameProps then
            for v19, v20 in FrameProps do
                t7[v19] = v20
            end
        end

        v18 = src.createFragment({
            LockedOverlay = src.createElement("ImageLabel", t7, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 11,
                    Size = UDim2.fromScale(0.7, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = BedwarsImageId.LOCK_ART
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        })
    else
        v18 = v4
    end

    local t8 = {}
    local v21 = #t8

    if v18 then
        t8[v21 + 1] = v18
    end

    local v22 = #t8
    local t9 = {
        src.createElement(AutoSizedText, {
            RichText = true,
            TextSize = 16,
            Text = p1.Text,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v23 = #t9

    v4 = v4 and src.createElement(AutoSizedText, {
        RichText = true,
        TextSize = 14,
        Text = "Requires Level <b>" .. tostring(p1.LevelLocked) .. "</b>",
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 64, 64),
        Limits = Vector2.new(300, 60)
    })

    if v4 then
        t9[v23 + 1] = v4
    end

    t8[v22 + 1] = src.createElement(TooltipContainer, {}, t9)
    t8[v22 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })

    local v24 = not p1.RemoveBackgroundColoring

    v24 = v24 and src.createElement("UIGradient", {
        Rotation = 90,
        Color = p1.BackgroundGradient or ColorSequence.new(FrameProps, Color3.fromRGB(76, 78, 132))
    })

    if v24 then
        t8[v22 + 3] = v24
    end

    local v25 = #t8
    local v26 = p1.Variant == self.SHORT

    if v26 then
        local t12 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1)
        }
        local t13 = {}
        local v27 = #t13
        local t14 = {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            ImageTransparency = 0.75,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = p1.Icon,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1.5, 1.5)
        }
        local IconProps = p1.IconProps

        if IconProps then
            for v28, v29 in IconProps do
                t14[v28] = v29
            end
        end

        t13[v27 + 1] = src.createElement("ImageLabel", t14)
        v26 = src.createFragment({
            BackgroundImage = src.createElement(Empty, t12, t13)
        })
    end

    if v26 then
        t8[v25 + 1] = v26
    end

    local v30 = #t8
    local t15 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t16 = {}
    local v31 = #t16
    local ButtonPadding = p1.ButtonPadding

    if ButtonPadding ~= nil then
        v11 = ButtonPadding
    end

    local t17 = {
        Padding = UDim.new(0, v11)
    }

    t16[v31 + 1] = src.createElement(Padding, t17)

    local v32 = p1.Variant ~= self.SHORT

    if v32 then
        local t18 = {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            Image = p1.Icon,
            Size = v8,
            Position = UDim2.fromScale(0.5, 0.475),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(120, 123, 188)
        }
        local IconBackgroundTransparency = p1.IconBackgroundTransparency

        t18.BackgroundTransparency = if IconBackgroundTransparency == nil then 1 else IconBackgroundTransparency
        t18.BorderSizePixel = 0

        local IconProps = p1.IconProps

        if IconProps then
            for v33, v34 in IconProps do
                t18[v33] = v34
            end
        end

        v32 = src.createElement("ImageLabel", t18, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    end

    if v32 then
        t16[v31 + 2] = v32
    end

    local v35 = #t16
    local v36 = p1.Variant ~= self.ICON

    if v36 then
        local t19 = {
            TextScaled = true,
            BackgroundTransparency = 1,
            Text = string.upper(p1.Text),
            Size = v9,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 12 or 14
        }
        local TextLabelProps = p1.TextLabelProps

        if TextLabelProps then
            for v37, v38 in TextLabelProps do
                t19[v37] = v38
            end
        end

        v36 = src.createElement("TextLabel", t19, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 15
            }),
            src.createElement("UIStroke", {
                Transparency = 0.3,
                Color = Color3.fromRGB(28, 28, 28)
            })
        })
    end

    if v36 then
        t16[v35 + 1] = v36
    end

    t8.Container = src.createElement(Empty, t15, t16)

    local v39 = p1[src.Children]

    if v39 then
        for v40, v41 in v39 do
            if type(v40) == "number" then
                t8[v30 + v40] = v41
            else
                t8[v40] = v41
            end
        end
    end

    return src.createFragment({
        ["LobbyHudSideButton_" .. p1.Text] = src.createElement("ImageButton", t5, t8)
    })
end

return {
    LobbyHudSideButtonVariant = self,
    LobbyHudSideButton = src2.new(src)(v2)
}
