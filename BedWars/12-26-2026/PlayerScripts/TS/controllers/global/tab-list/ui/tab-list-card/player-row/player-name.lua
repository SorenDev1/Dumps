-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local TooltipContainer = out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WINTER_CROWN_THEME_COLOR = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WINTER_CROWN_THEME_COLOR
local WinterCrownPlayerAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WinterCrownPlayerAttribute
local WinterCrownUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-util").WinterCrownUtil
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local n1 = 0

local function v1(p1, p2) -- line: 25
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), TooltipContainer (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), getQueueMeta (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), WINTER_CROWN_THEME_COLOR (copy), WinterCrownPlayerAttribute (copy), WinterCrownUtil (copy), PlayerLevelUtil (copy), GamePlayerUtil (copy), tabListLayout (copy), Theme (copy), n1 (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(nil)
    local PlayerByUserId = Players:GetPlayerByUserId(p1.Player.userId)
    local v3, v4 = useState(PlayerByUserId ~= nil and WinterCrownUtil.isKing(PlayerByUserId))

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), Players (copy), WinterCrownPlayerAttribute (copy), WinterCrownUtil (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p1.Player.userId)

        if PlayerByUserId then
            local v5 = WinterCrownUtil.isKing(PlayerByUserId)

            if v5 ~= v3 then
                v4(v5)
            end

            local connection = PlayerByUserId:GetAttributeChangedSignal(WinterCrownPlayerAttribute.WINTER_CROWN_KING):Connect(function() -- line: 43
                -- upvalues: PlayerByUserId (copy), v4 (copy), WinterCrownUtil (copy)
                return v4(WinterCrownUtil.isKing(PlayerByUserId))
            end)

            return function() -- line: 46
                -- upvalues: connection (copy)
                return connection:Disconnect()
            end
        end

        if v3 then
            v4(false)
        end

        return nil
    end, { p1.Player.userId })

    local v9 = (function() -- line: 51
        -- upvalues: PlayerByUserId (copy), DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() or not PlayerByUserId then
            return nil
        end

        local v7 = KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin", "artist" })
        local v8 = KnitClient.Controllers.MatchController:getPlayerParty(PlayerByUserId)

        return if v7 and v8 and not (#v8.members <= 1) then v8.displayId else nil
    end)()
    local v10 = if DeviceUtil.isHoarceKat() then "CLAN" else ""
    local levelCutoff, v11

    if DeviceUtil.isHoarceKat() then
        local PlayerLevelRank = PlayerLevelUtil.PlayerLevelRank
        local v12 = n1

        levelCutoff = PlayerLevelRank[v12 % #PlayerLevelUtil.PlayerLevelRank + 1].levelCutoff
        v11 = levelCutoff
    else
        v11 = 0
        levelCutoff = 0
    end

    if DeviceUtil.isHoarceKat() then
        n1 += 1
    end

    if PlayerByUserId then
        levelCutoff = GamePlayerUtil.getGamePlayer(PlayerByUserId):getLevel()
        v11 = levelCutoff

        local v14 = GamePlayerUtil.getGamePlayer(PlayerByUserId):getClanTag()

        if v14 == nil then
            v14 = ""
        end

        v10 = v14
    end

    local v15 = if levelCutoff < 0 then "[?]" else "[" .. tostring(levelCutoff) .. "]"
    local queueType = ClientStore:getState().Game.queueType
    local v16 = not not (queueType and getQueueMeta(queueType).noKits == true)
    local WHITE = ColorUtil.WHITE

    useEffect(function() -- line: 90
        -- upvalues: p1 (copy), v2 (copy)
        local ContentTransparency = p1.ContentTransparency

        if ContentTransparency ~= 0 and ContentTransparency == ContentTransparency and ContentTransparency then
            v2(p1.ContentTransparency)
        end
    end, { p1.ContentTransparency })

    local width = tabListLayout.columns.left.avatar.width
    local Kits = p1.Kits

    if Kits ~= nil then
        Kits = #Kits
    end

    if Kits == nil then
        Kits = 1
    end

    local v17 = width * Kits

    local function v18() -- line: 106
        -- upvalues: p1 (copy), v17 (copy), AutoSizedText (copy), Empty (copy), TooltipContainer (copy), src (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), tabListLayout (copy), Theme (copy)
        local v19

        if p1.Kits then
            local Kits = p1.Kits

            local function v20(p3, p4) -- line: 110
                -- upvalues: p1 (copy), AutoSizedText (copy), Empty (copy), TooltipContainer (copy), src (copy), BedwarsKitMeta (copy), Theme (copy)
                local v21 = BedwarsKitMeta[p3]

                return src.createElement(Empty, {
                    ClipsDescendants = true,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    PlayerKitImage = src.createElement("ImageLabel", {
                        BorderSizePixel = 0,
                        ScaleType = "Crop",
                        BackgroundTransparency = 1,
                        Image = v21.renderImage,
                        Size = UDim2.fromScale(1.25, 1.25),
                        Position = UDim2.fromScale(0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0),
                        ImageTransparency = p1.ContentTransparency,
                        LayoutOrder = p4
                    }),
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            TextSize = 22,
                            Text = v21.name,
                            Font = Enum.Font.SourceSansBold,
                            TextColor3 = Theme.mcAqua,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Limits = Vector2.new(300, 60)
                        }),
                        src.createElement(AutoSizedText, {
                            Text = "Kit",
                            TextSize = 18,
                            Font = Enum.Font.SourceSans,
                            TextColor3 = Theme.mcAqua,
                            Limits = Vector2.new(300, 60)
                        }),
                        src.createElement(AutoSizedText, {
                            TextSize = 18,
                            RichText = true,
                            Text = v21.description,
                            Font = Enum.Font.SourceSans,
                            TextColor3 = Color3.fromRGB(191, 191, 191),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Limits = Vector2.new(300, 500)
                        })
                    })
                })
            end

            local v24 = table.create(#Kits)

            for v25, v26 in Kits do
                v24[v25] = v20(v26, v25 - 1, Kits)
            end

            local t5 = {}
            local v27 = #t5

            for v28, v29 in v24 do
                t5[v27 + v28] = v29
            end

            v19 = src.createFragment(t5)
        else
            local t6 = {
                Image = BedwarsImageId.X
            }
            local ContentTransparency = p1.ContentTransparency

            t6.ImageTransparency = if ContentTransparency == nil then 0.3 else ContentTransparency
            t6.BorderSizePixel = 0
            t6.ScaleType = "Crop"
            t6.BackgroundTransparency = 1
            t6.Size = UDim2.fromScale(0.8, 0.8)
            t6.AnchorPoint = Vector2.new(0.5, 0.5)
            t6.Position = UDim2.fromScale(0.5, 0.5)
            v19 = src.createFragment({
                NoKitImage = src.createElement("ImageLabel", t6, {
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            Text = "No Kit Equipped",
                            TextSize = 22,
                            Font = Enum.Font.SourceSansBold,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Limits = Vector2.new(300, 60)
                        }),
                        src.createElement(AutoSizedText, {
                            Text = "Kit",
                            TextSize = 18,
                            Font = Enum.Font.SourceSans,
                            TextColor3 = Color3.fromRGB(191, 191, 191),
                            Limits = Vector2.new(300, 60)
                        })
                    })
                })
            })
        end

        local t7 = {
            BorderSizePixel = 0,
            ClipsDescendants = true,
            LayoutOrder = 1,
            Size = UDim2.new(0, v17, 1, 0),
            BackgroundTransparency = tabListLayout.bgTransparency.playerRow,
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }

        t8[#t8 + 1] = v19

        return src.createFragment({
            PlayerKitFrame = src.createElement("Frame", t7, t8)
        })
    end

    local function v30() -- line: 229
        -- upvalues: p1 (copy), PlayerByUserId (copy), v3 (copy), v9 (copy), v10 (ref), v11 (ref), WHITE (copy), v17 (copy), v15 (copy), ColorUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy), WINTER_CROWN_THEME_COLOR (copy), PlayerLevelUtil (copy), GamePlayerUtil (copy), tabListLayout (copy), Theme (copy)
        local t9 = {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(1, -v17, 1, 0),
            BackgroundTransparency = tabListLayout.bgTransparency.playerRow,
            BackgroundColor3 = Theme.backgroundSecondary
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0)
            }),
            src.createElement(Empty, {
                Size = UDim2.new(tabListLayout.columns.left.players.leftPadding, 0, 1, 0)
            })
        }
        local v31 = #t10
        local t11 = {
            Size = UDim2.new(tabListLayout.columns.left.totalWidth, 0, 1, 0)
        }
        local t12 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8)
            })
        }
        local v32 = #t12
        local t13 = {
            Size = UDim2.new(1, 0, 1, 0)
        }
        local t14 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            })
        }
        local v33 = #t14
        local v34 = v9 ~= nil and src.createFragment({
            PartyIdContainer = src.createElement("Frame", {
                Size = UDim2.new(0.06, 0, 0.9, 0),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                PartyId = src.createElement("TextLabel", {
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 0.8),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Text = v9,
                    TextColor3 = ColorUtil.BLACK,
                    Font = Enum.Font.GothamBold
                })
            })
        })

        if v34 then
            t14[v33 + 1] = v34
        end

        local v35 = #t14
        local v36 = PlayerLevelUtil.getLevelMeta(v11)

        if v36 ~= nil then
            v36 = v36.gradient
        end

        local v37 = v36 and src.createElement("UIGradient", {
            Color = PlayerLevelUtil.getLevelMeta(v11).gradient
        })
        local t18 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoLocalize = false,
            RichText = true,
            TextScaled = true,
            AutomaticSize = "X",
            Font = "ArialBold",
            LayoutOrder = 2,
            Size = UDim2.new(0, 0, 0.8, 0),
            TextTransparency = p1.ContentTransparency,
            Text = "<font color=\"" .. ColorUtil.richTextColor(PlayerLevelUtil.getLevelColor(v11)) .. "\">" .. v15 .. "</font>",
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextColor3 = WHITE
        }
        local t19 = {}
        local v38 = #t19

        if v37 then
            t19[v38 + 1] = v37
        end

        t19[#t19 + 1] = src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
        t14.PlayerLevel = src.createElement("TextLabel", t18, t19)

        local t20 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 0.8, 0),
            TextTransparency = p1.ContentTransparency
        }
        local ContentTransparency, v39

        if v10 == "" then
            v39 = true
        elseif v10 then
            ContentTransparency = p1.ContentTransparency

            if ContentTransparency == nil then
                ContentTransparency = 0.3
            end

            v39 = false
        else
            v39 = true
        end

        t20.Text = (if v39 then "" else "<font transparency=\"" .. tostring(ContentTransparency) .. "\" color=\"#ffffff\">[" .. v10 .. "]</font>") .. " " .. (if PlayerByUserId then GamePlayerUtil.getGamePlayer(PlayerByUserId):getDisplayName() else p1.Player.displayName)
        t20.AutoLocalize = false
        t20.TextXAlignment = Enum.TextXAlignment.Left
        t20.TextYAlignment = Enum.TextYAlignment.Center
        t20.TextTruncate = Enum.TextTruncate.AtEnd
        t20.RichText = true
        t20.TextScaled = true
        t20.AutomaticSize = "X"
        t20.Font = "ArialBold"
        t20.TextColor3 = WHITE
        t20.LayoutOrder = 2
        t14.PlayerName = src.createElement("TextLabel", t20, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })

        local v40 = p1.IsEarlyLeave and src.createFragment({
            EarlyLeaveIcon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BorderSizePixel = 0,
                ImageTransparency = 0.2,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Image = BedwarsImageId.DOOR_OPEN_SOLID_ICON,
                Size = UDim2.fromOffset(16, 16),
                ImageColor3 = Color3.fromRGB(255, 59, 59)
            })
        })

        if v40 then
            t14[v35 + 1] = v40
        end

        local v41 = #t14
        local v42 = PlayerByUserId ~= nil and v3 and src.createFragment({
            WinterKingIcon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Image = BedwarsImageId.CROWN_SOLID,
                Size = UDim2.fromOffset(16, 16),
                ImageTransparency = p1.ContentTransparency,
                ImageColor3 = WINTER_CROWN_THEME_COLOR
            })
        })

        if v42 then
            t14[v41 + 1] = v42
        end

        t12[v32 + 1] = src.createElement(Empty, t13, t14)
        t10[v31 + 1] = src.createElement(Empty, t11, t12)

        return src.createFragment({
            PlayerNameContainer = src.createElement("Frame", t9, t10)
        })
    end

    local t21 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(tabListLayout.columns.left.totalWidth, 0, 1, 0)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v43 = #t22
    local v44 = not v16 and src.createElement(v18)

    if v44 then
        t22[v43 + 1] = v44
    end

    t22[#t22 + 1] = src.createElement(v30)

    return src.createElement("Frame", t21, t22)
end

return {
    PlayerName = src2.new(src)(v1)
}
