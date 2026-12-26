-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kit-meta")
local getHalloweenKitMeta, HalloweenKitWeapon = v2.getHalloweenKitMeta, v2.HalloweenKitWeapon
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ClassSelectionColors = RuntimeLib.import(script, script.Parent.Parent, "halloween-ability-selection-constants").ClassSelectionColors
local HalloweenClassInfoRow = RuntimeLib.import(script, script.Parent, "halloween-class-info-row").HalloweenClassInfoRow
local HalloweenClassInfoSection = RuntimeLib.import(script, script.Parent, "halloween-class-info-section").HalloweenClassInfoSection

return {
    HalloweenClassInfoPanel = function(p1) -- HalloweenClassInfoPanel | line: 22
        -- upvalues: AutoCanvasScrollingFrame (copy), v1 (copy), src (copy), AbilityMeta (copy), getBedwarsClassMeta (copy), getHalloweenKitMeta (copy), HalloweenKitWeapon (copy), HalloweenUpgradeMeta (copy), getItemMeta (copy), ClassSelectionColors (copy), HalloweenClassInfoRow (copy), HalloweenClassInfoSection (copy)
        local Choice = p1.Choice
        local v3 = getHalloweenKitMeta(Choice.kit)
        local v4 = getBedwarsClassMeta(Choice.role)
        local v5 = getItemMeta(HalloweenKitWeapon[Choice.kit])
        local v6 = v1.values(HalloweenUpgradeMeta)
        local t1 = {}
        local n1 = 0

        for v7, v8 in v6 do
            local _ = v7 - 1

            if (v8.halloweenKit == Choice.kit and not v8.disabled) == true then
                n1 += 1
                t1[n1] = v8
            end
        end

        local function v9(p2, p3) -- line: 41
            return p2.upgradeTier < p3.upgradeTier
        end

        table.sort(t1, v9)

        local t2 = {
            AdditionalSpace = 16,
            ScrollingFrameRef = p1.ScrollingFrameRef,
            ScrollingFrameProps = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 4,
                ScrollBarImageTransparency = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0.03, 0.5),
                Size = UDim2.fromScale(p1.Compact and 0.49 or 0.3, 0.85),
                ScrollingDirection = Enum.ScrollingDirection.Y
            }
        }
        local t4 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            Role = src.createElement("Frame", {
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40)
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 40, 0, 40),
                    Image = v4.imageId
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextSize = 24,
                    Position = UDim2.new(0, 48, 0, 0),
                    Size = UDim2.new(1, -48, 1, 0),
                    Text = string.upper(v4.display),
                    Font = Enum.Font.GothamBlack,
                    TextColor3 = ClassSelectionColors.HIGHLIGHT,
                    TextXAlignment = Enum.TextXAlignment.Left
                })
            }),
            Name = src.createElement("TextLabel", {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.new(1, 0, 0, p1.Compact and 48 or 72),
                Text = string.upper(v3.name),
                Font = Enum.Font.LuckiestGuy,
                TextColor3 = ClassSelectionColors.CARD_NAME,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            Description = src.createElement("TextLabel", {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                TextSize = 20,
                TextWrapped = true,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = Choice.description,
                Font = Enum.Font.Gotham,
                TextColor3 = ClassSelectionColors.TEXT,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }
        local _ = #t4
        local t6 = {
            Title = "WEAPON",
            LayoutOrder = 3,
            Tier = 0
        }
        local t7 = {}
        local _ = #t7
        local t8 = {
            LayoutOrder = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 64),
            BackgroundColor3 = ClassSelectionColors.PANEL
        }
        local t9 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        }
        local v10 = #t9
        local t10 = {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 8),
            Size = UDim2.new(0, 48, 0, 48)
        }
        local image = v5.image

        t10.Image = if image == nil then "" else image
        t9[v10 + 1] = src.createElement("ImageLabel", t10)
        t9[v10 + 2] = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            RichText = true,
            TextSize = 22,
            Position = UDim2.new(0, 66, 0, 0),
            Size = UDim2.new(1, -74, 1, 0),
            Text = "<b>" .. v5.displayName .. "</b>",
            Font = Enum.Font.Gotham,
            TextColor3 = ClassSelectionColors.CARD_NAME,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd
        })
        t7.Weapon = src.createElement("Frame", t8, t9)
        t4.Weapon = src.createElement(HalloweenClassInfoSection, t6, t7)

        local abilities = Choice.abilities

        local function v11(p4, p5) -- line: 155
            -- upvalues: src (copy), AbilityMeta (copy), HalloweenClassInfoRow (copy)
            local t11 = {
                LayoutOrder = 1 + p5
            }
            local triggerConfig = AbilityMeta[p4].triggerConfig

            if triggerConfig ~= nil then
                triggerConfig = triggerConfig.abilityButton

                if triggerConfig ~= nil then
                    triggerConfig = triggerConfig.icon
                end
            end

            t11.Icon = if triggerConfig == nil then "" else triggerConfig

            local actionBarName = AbilityMeta[p4].actionBarName

            t11.Name = if actionBarName == nil then "" else actionBarName
            t11.Description = AbilityMeta[p4].actionBarDescription

            return src.createFragment({
                [p4] = src.createElement(HalloweenClassInfoRow, t11)
            })
        end

        local v13 = table.create(#abilities)

        for v14, v15 in abilities do
            v13[v14] = v11(v15, v14 - 1, abilities)
        end

        local t12 = {
            Title = "ABILITIES",
            LayoutOrder = 4,
            Tier = 1
        }
        local t13 = {}
        local v16 = #t13

        for v17, v18 in v13 do
            t13[v16 + v17] = v18
        end

        t4.Abilities = src.createElement(HalloweenClassInfoSection, t12, t13)

        local function v19(p6, p7) -- line: 198
            -- upvalues: src (copy), HalloweenClassInfoRow (copy)
            return src.createFragment({
                [p6.displayName] = src.createElement(HalloweenClassInfoRow, {
                    DescriptionTransparency = 0.3,
                    LayoutOrder = 1 + p7,
                    Name = p6.displayName,
                    Description = p6.description
                })
            })
        end

        local v21 = table.create(#t1)

        for v22, v23 in t1 do
            v21[v22] = v19(v23, v22 - 1, t1)
        end

        local t14 = {
            Title = "UPGRADES",
            LayoutOrder = 5,
            Tier = 2
        }
        local t15 = {}
        local v24 = #t15

        for v25, v26 in v21 do
            t15[v24 + v25] = v26
        end

        t4.Upgrades = src.createElement(HalloweenClassInfoSection, t14, t15)

        return src.createElement(AutoCanvasScrollingFrame, t2, t4)
    end
}
