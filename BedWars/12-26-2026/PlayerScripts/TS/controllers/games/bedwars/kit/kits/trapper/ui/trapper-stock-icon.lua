-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, StringUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.StringUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local TrapperTrapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants").TrapperTrapMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = Vector2.new(52, 66)
local v2 = Vector2.new(119, 104)

return {
    TrapperStockIcon = function(p1) -- TrapperStockIcon | line: 18
        -- upvalues: AutoSizedText (copy), ColorUtil (copy), StringUtil (copy), TooltipContainer (copy), src (copy), images (copy), TrapperTrapMeta (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), v1 (copy), v2 (copy)
        local v3 = TrapperTrapMeta[p1.TrapType]
        local v4 = getItemMeta(p1.TrapType)
        local v5 = if p1.TrapType == ItemType.SNAP_TRAP then Color3.fromRGB(213, 219, 225) else v3.color
        local v6 = if p1.Selected then Color3.fromRGB(43, 49, 58) else Color3.fromRGB(28, 32, 39)
        local v7 = if p1.PlacementLimitDisabled then 40 else 38
        local v8 = if p1.Selected or p1.StockCount > 0 then 0 else 0.4
        local maxPlaced = v3.maxPlaced
        local v9 = 300 / maxPlaced
        local X = v2.X
        local v10 = UDim2.fromScale(X / 500, v2.Y / 500)
        local v11 = (250 - X / 2) / 500
        local t1 = {}

        if not p1.PlacementLimitDisabled then
            local n1 = 0
            local v12 = false

            while true do
                if v12 then
                    n1 += 1
                else
                    v12 = true
                end

                if not (n1 < maxPlaced) then
                    break
                end

                local v13 = 120 + v9 / 2 + n1 * v9
                local v14 = math.rad(v13)

                table.insert(t1, (src.createFragment({
                    ["Segment" .. tostring(n1)] = src.createElement("ImageLabel", {
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        ZIndex = 1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5 + math.cos(v14) * v11, 0.5 + math.sin(v14) * v11),
                        Size = v10,
                        Rotation = v13,
                        Image = images.ui.common.radial_slices.radial_slice_trapper_stock_10_image,
                        ImageColor3 = if n1 < p1.PlacedCount then v5 else Color3.fromRGB(74, 83, 96)
                    })
                })))
            end
        end

        local t4 = {
            Size = UDim2.fromOffset(v1.X, v1.Y),
            LayoutOrder = p1.LayoutOrder,
            Image = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            [src.Event.Activated] = function(_, p3) -- line: 70
                -- upvalues: p1 (copy)
                return p1.OnSelect(p1.TrapType, p3)
            end
        }
        local t5 = {
            RingBackdrop = src.createElement("Frame", {
                BackgroundTransparency = 0.12,
                BorderSizePixel = 0,
                ZIndex = 0,
                Position = UDim2.fromOffset(0, -2),
                Size = UDim2.fromOffset(52, 52),
                BackgroundColor3 = Color3.fromRGB(18, 23, 29)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement("UIStroke", {
                    Color = if p1.Selected then ColorUtil.WHITE else Color3.fromRGB(133, 148, 163),
                    Thickness = p1.Selected and 2 or 1,
                    Transparency = p1.Selected and 0 or 0.55
                })
            }),
            SelectionMarker = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, -12),
                Size = UDim2.fromOffset(10, 6),
                Image = BedwarsImageId.CARET_DOWN,
                ImageColor3 = ColorUtil.WHITE,
                Visible = p1.Selected
            })
        }
        local v18 = #t5
        local t8 = {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(2, 0),
            Size = UDim2.fromOffset(48, 48)
        }
        local t9 = {}
        local v19 = #t9

        for v20, v21 in t1 do
            t9[v19 + v20] = v21
        end

        t5.PlacedRing = src.createElement("Frame", t8, t9)
        t5.Disc = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            Position = UDim2.fromOffset(26 - v7 / 2, 24 - v7 / 2),
            Size = UDim2.fromOffset(v7, v7),
            BackgroundColor3 = v6
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            Icon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, p1.PlacementLimitDisabled and -5 or 0),
                Size = UDim2.fromOffset(28, 28),
                Image = v3.image,
                ImageTransparency = v8
            })
        })

        local PlacementLimitDisabled = p1.PlacementLimitDisabled

        PlacementLimitDisabled = PlacementLimitDisabled and src.createFragment({
            PlacedUnlimited = src.createElement("TextLabel", {
                Font = "Roboto",
                TextScaled = true,
                BackgroundTransparency = 1,
                ZIndex = 4,
                Position = UDim2.fromOffset(6, 33),
                Size = UDim2.fromOffset(40, 12),
                Text = tostring(p1.PlacedCount) .. "/∞",
                TextColor3 = Color3.fromRGB(213, 219, 225)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 12
                })
            })
        })

        if PlacementLimitDisabled then
            t5[v18 + 1] = PlacementLimitDisabled
        end

        local v22 = #t5

        t5.StockBadge = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 46),
            Size = UDim2.fromOffset(44, 18),
            BackgroundColor3 = if p1.Selected then v5 else v6
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = if p1.Selected then v5 else Color3.fromRGB(74, 83, 96),
                Transparency = p1.Selected and 0 or 0.5
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                ZIndex = 3,
                Position = UDim2.fromOffset(3, 0),
                Size = UDim2.new(1, -6, 1, 0),
                Text = StringUtil.formatNumberShorthand(p1.StockCount),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = if p1.Selected then Color3.fromRGB(18, 23, 29) else ColorUtil.WHITE,
                TextTransparency = v8
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            })
        })

        local t18 = {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                LayoutOrder = 1,
                Text = v4.displayName,
                Font = Enum.Font.Roboto,
                TextColor3 = v5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(260, 30)
            })
        }
        local v25 = #t18
        local v26 = v4.description ~= nil and src.createElement(AutoSizedText, {
            TextSize = 14,
            TextWrapped = true,
            LayoutOrder = 2,
            Text = v4.description,
            Font = Enum.Font.Roboto,
            TextColor3 = Color3.fromRGB(213, 219, 225),
            TextXAlignment = Enum.TextXAlignment.Left,
            Limits = Vector2.new(260, 160)
        })

        if v26 then
            t18[v25 + 1] = v26
        end

        local v27 = #t18

        t18[v27 + 1] = src.createElement(AutoSizedText, {
            TextSize = 14,
            LayoutOrder = 3,
            Text = tostring(p1.StockCount) .. " available · " .. tostring(p1.PlacedCount) .. "/" .. tostring(if p1.PlacementLimitDisabled then "∞" else v3.maxPlaced) .. " placed",
            Font = Enum.Font.Roboto,
            TextXAlignment = Enum.TextXAlignment.Left,
            Limits = Vector2.new(260, 40)
        })
        t18[v27 + 2] = src.createElement(AutoSizedText, {
            TextSize = 14,
            LayoutOrder = 4,
            Text = p1.Selected and "Selected for throwing" or "Click to select",
            Font = Enum.Font.Roboto,
            TextColor3 = Color3.fromRGB(164, 174, 186),
            TextXAlignment = Enum.TextXAlignment.Left,
            Limits = Vector2.new(260, 30)
        })
        t5[v22 + 1] = src.createElement(TooltipContainer, {}, t18)

        return src.createElement("ImageButton", t4, t5)
    end,
    TRAPPER_STOCK_ICON_SIZE = v1
}
