-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ButtonComponent, ColorUtil, DeviceUtil = out.AudioCategory, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty, AudioManager = out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AchievementIcon = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "achievements", "ui", "achievement-icon").AchievementIcon
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "title", "ui", "lobby-title").LobbyTitle
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local LockerUtil = RuntimeLib.import(script, script.Parent.Parent, "locker-util").LockerUtil
local LockerPreviewButtons = RuntimeLib.import(script, script.Parent.Parent, "preview", "locker-preview-buttons").LockerPreviewButtons

local function v1(p1, p2) -- line: 24
    -- upvalues: AudioCategory (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), AchievementIcon (copy), EmoteShowcase (copy), LobbyTitle (copy), getConsumableMeta (copy), BedwarsImageId (copy), BadgeType (copy), LockerPreviewUtil (copy), LockerTab (copy), GameSound (copy), LockerUtil (copy), LockerPreviewButtons (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = p1.Tab == LockerTab.CONSUMABLES
    local v3

    if v2 then
        local Element = p1.Element

        if Element ~= nil then
            Element = Element.itemEnum
        end

        v3 = getConsumableMeta(Element)

        if v3 ~= nil then
            v3 = v3.displayInLocker

            if v3 ~= nil then
                v3 = v3.usable
            end
        end
    else
        v3 = v2
    end

    local v4 = LockerUtil.isPreviewTab(p1.Tab)
    local v5 = LockerPreviewUtil.canPreviewLockerElement(p1.Element, p1.Tab)
    local v6 = LockerPreviewUtil.canReplay(LockerPreviewUtil.lockerElementToPreviewItem(p1.Element, p1.Tab) or {})
    local v7 = if DeviceUtil.isHoarceKat() then true else v5

    local function v8() -- line: 50
        -- upvalues: p1 (copy), v5 (copy), ColorUtil (copy), Empty (copy), src (copy), AchievementIcon (copy), EmoteShowcase (copy), LobbyTitle (copy), BedwarsImageId (copy), BadgeType (copy), LockerTab (copy)
        local Element = p1.Element

        if Element ~= nil then
            Element = Element.none
        end

        local v9 = Element and src.createElement("ImageLabel", {
            ImageTransparency = 0.6,
            BackgroundTransparency = 1,
            Image = BedwarsImageId.CANCEL,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Visible = not v5
        })
        local t1 = {
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.new(0.9, 0, 0.49, 0),
            BackgroundColor3 = ColorUtil.BLACK,
            BackgroundTransparency = v5 and 1 or 0.5
        }
        local t3 = {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 300)
            }),
            src.createElement("UIStroke", {
                Transparency = 0.8,
                Color = Color3.fromRGB(255, 255, 255),
                Thickness = v5 and 0 or 1
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        }
        local v11 = #t3

        if v9 then
            t3[v11 + 1] = v9
        end

        local v12 = #t3
        local v13

        if p1.Tab == LockerTab.TITLES then
            local t4 = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0.9, 0, 0.5, 0)
            }
            local t5 = {}
            local v14 = #t5
            local Element = p1.Element

            if Element ~= nil then
                Element = Element.itemEnum
            end

            local t6 = {
                TitleType = Element
            }

            t5[v14 + 1] = src.createElement(LobbyTitle, t6)
            t5[v14 + 2] = src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
                PaddingRight = UDim.new(0, 6),
                PaddingLeft = UDim.new(0, 6)
            })
            v13 = src.createElement(Empty, t4, t5)
        else
            local v15 = p1.Tab == LockerTab.KILL_EFFECTS

            if v15 then
                local Element = p1.Element

                if Element ~= nil then
                    Element = Element.imageId
                end

                v15 = Element
            end

            local t7, Element, v16

            if v15 == "" then
                v16 = true
            elseif v15 then
                t7 = {}
                Element = p1.Element

                if Element ~= nil then
                    Element = Element.imageId
                end

                v16 = false
            else
                v16 = true
            end

            if v16 then
                if p1.Tab == LockerTab.EMOTES then
                    local Element = p1.Element

                    if Element ~= nil then
                        Element = Element.itemEnum
                    end

                    local t8 = {
                        Emote = Element
                    }

                    v13 = src.createElement(EmoteShowcase, t8)
                elseif p1.Tab == LockerTab.BADGES then
                    local t9 = {
                        FrameProps = {
                            Size = UDim2.fromScale(0.95, 0.95),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5)
                        }
                    }
                    local Element = p1.Element

                    if Element ~= nil then
                        Element = Element.itemEnum
                    end

                    local Element2

                    if Element ~= BadgeType.NONE then
                        Element2 = p1.Element

                        if Element2 ~= nil then
                            Element2 = Element2.itemEnum
                        end
                    end

                    t9.Id = Element2
                    t9.Darkened = false
                    t9.Simple = true
                    v13 = src.createElement(AchievementIcon, t9)
                else
                    local Element = p1.Element

                    if Element ~= nil then
                        Element = Element.imageId
                    end

                    local t10 = {
                        Image = Element,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(0.75, 0.75),
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        Visible = not v5
                    }

                    v13 = src.createElement("ImageLabel", t10)
                end
            else
                t7.Image = Element
                t7.AnchorPoint = Vector2.new(0.5, 0.5)
                t7.Position = UDim2.fromScale(0.5, 0.5)
                t7.Size = UDim2.fromScale(0.75, 0.75)
                t7.ScaleType = "Fit"
                t7.BackgroundTransparency = 1
                t7.Visible = not v5
                v13 = src.createElement("ImageLabel", t7)
            end
        end

        t3[v12 + 1] = v13

        return src.createElement("Frame", t1, t3)
    end

    local t11 = {
        BorderSizePixel = 0,
        Size = p1.Size,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = (v5 or v4) and 1 or 0,
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.LayoutOrder
    }
    local t12 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0)
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.BLACK),
                ColorSequenceKeypoint.new(1, ColorUtil.BLACK)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(1, 0.5)
            })
        })
    }
    local v17 = #t12
    local t13 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement(v8)
    }
    local _ = #t14
    local t15 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.49, -50)
    }
    local t17 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 12 or 6)
        })
    }
    local v19 = #t17
    local t18 = {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0)
    }
    local Element = p1.Element

    if Element ~= nil then
        Element = Element.name
    end

    if Element == nil then
        Element = "Select an item"
    end

    t18.Text = "<b>" .. Element .. "</b>"
    t18.TextColor3 = ColorUtil.WHITE
    t18.RichText = true
    t18.Font = Enum.Font.Roboto
    t18.TextScaled = true
    t18.LayoutOrder = 2
    t18.Visible = not v5
    t17.Title = src.createElement("TextLabel", t18, {
        src.createElement("UITextSizeConstraint", {
            MinTextSize = 18,
            MaxTextSize = DeviceUtil.isSmallScreen() and 18 or 22
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Color3.fromRGB(0, 0, 0)
        })
    })

    local Element2 = p1.Element

    if Element2 ~= nil then
        Element2 = Element2.description
    end

    local v20 = Element2 ~= nil

    v20 = v20 and src.createElement("TextLabel", {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        RichText = true,
        TextScaled = true,
        TextYAlignment = "Top",
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 0),
        Text = p1.Element.description,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    }, {
        src.createElement("UITextSizeConstraint", {
            MinTextSize = 12,
            MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 16
        })
    })

    if v20 then
        t17[v19 + 1] = v20
    end

    t14.InfoContainer = src.createElement(Empty, t15, t17)
    t12[v17 + 1] = src.createElement(Empty, t13, t14)

    if v3 then
        local t22 = {
            Size = UDim2.new(0.75, 0, 0, 40),
            Position = UDim2.new(0.5, 0, 1, -10),
            AnchorPoint = Vector2.new(0.5, 1)
        }
        local Element = p1.Element

        if Element ~= nil then
            Element = Element.itemEnum
        end

        local v21 = getConsumableMeta(Element)

        if v21 ~= nil then
            v21 = v21.displayInLocker

            if v21 ~= nil then
                v21 = v21.useButtonText

                if v21 ~= nil then
                    v21 = string.upper(v21)
                end
            end
        end

        if v21 == nil then
            v21 = "ACTIVATE"
        end

        t22.Text = "<b>" .. v21 .. "</b>"
        t22.TextSize = 16

        t22.OnClick = function() -- line: 348
            -- upvalues: p1 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), getConsumableMeta (copy), GameSound (copy)
            local Element = p1.Element

            if Element ~= nil then
                Element = Element.consumableId
            end

            if Element == nil or DeviceUtil.isHoarceKat() then
                return nil
            end

            local consumableId, itemEnum = p1.Element.consumableId, p1.Element.itemEnum
            local displayInLocker = getConsumableMeta(itemEnum).displayInLocker

            if displayInLocker ~= nil then
                displayInLocker = displayInLocker.merge
            end

            if displayInLocker then
                local v22 = KnitClient.Controllers.ConsumableController:getConsumablesOfTypeFromInv(itemEnum)[1]

                if v22 then
                    consumableId = v22[2].id
                end
            end

            if KnitClient.Controllers.ConsumableController:useConsumableFromLocker(consumableId) then
                local Element2 = p1.Element

                if Element2 ~= nil then
                    Element2 = Element2.itemEnum
                end

                local v23 = getConsumableMeta(Element2)

                if v23 ~= nil then
                    v23 = v23.displayInLocker

                    if v23 ~= nil then
                        v23 = v23.disableOpenSound
                    end
                end

                if not v23 then
                    AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND, {
                        category = AudioCategory.COSMETICS
                    })
                end

                p1.RebuildElements()
            end
        end

        t22.LayoutOrder = 4
        v3 = src.createElement(ButtonComponent, t22)
    end

    if v3 then
        t12[v17 + 2] = v3
    end

    local v24 = #t12
    local v25 = v7 and src.createElement(LockerPreviewButtons, {
        CanReplay = v6,
        Tab = p1.Tab,
        Element = p1.Element
    })

    if v25 then
        t12[v24 + 1] = v25
    end

    return src.createFragment({
        LockerShowcase = src.createElement("Frame", t11, t12)
    })
end

return {
    LockerShowcase = src2.new(src)(v1)
}
