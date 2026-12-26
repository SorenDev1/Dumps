-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, Empty, StringUtil = out.ButtonComponent, out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), KitViewport (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v2 = BedwarsKitMeta[p1.Kit]

    local function v3() -- line: 17
        -- upvalues: p1 (copy), ButtonComponent (copy), ColorUtil (copy), StringUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy)
        if p1.Locked then
            return src.createFragment({
                ShopLockedOverlay = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.4,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 0.7),
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.fromScale(0.5, 1),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0.15, 0),
                        PaddingBottom = UDim.new(0.15, 0),
                        PaddingLeft = UDim.new(0.05, 0),
                        PaddingRight = UDim.new(0.05, 0)
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Center",
                        Padding = UDim.new(0.1, 0)
                    }),
                    src.createElement("ImageLabel", {
                        SizeConstraint = "RelativeYY",
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 0.3),
                        Image = BedwarsImageId.LOCK_SOLID
                    }),
                    src.createElement("TextLabel", {
                        TextScaled = true,
                        RichText = true,
                        Font = "Roboto",
                        TextXAlignment = "Center",
                        TextYAlignment = "Center",
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 0.6),
                        Text = "<b>Unlocked when <font color=\"" .. ColorUtil.richTextColor(Theme.mcYellow) .. "\">(Kit Shop Lv." .. tostring(p1.Index - 1) .. ")</font> reached</b>",
                        TextColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 14
                        })
                    })
                })
            })
        end

        if p1.Purchased then
            return src.createElement(ButtonComponent, {
                Text = "Purchased",
                Disabled = true,
                Position = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0.5, 1),
                Size = UDim2.fromScale(0.9, 0.4),
                BackgroundColor3 = Theme.backgroundPrimary,
                OnClick = function() -- OnClick | line: 95
                end
            })
        end

        return src.createElement(ButtonComponent, {
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            Size = UDim2.fromScale(0.9, 0.4),
            BackgroundColor3 = if p1.CantBuy then Theme.backgroundError else Theme.backgroundSuccess,
            Text = StringUtil.formatNumberWithCommas(p1.Price) .. " Coins",
            OnClick = function() -- OnClick | line: 78
                -- upvalues: p1 (copy)
                if p1.CantBuy or p1.Disabled then
                    return nil
                end

                p1.OnPurchase(p1.Kit)
            end,
            Disabled = p1.Disabled,
            Loading = p1.Loading
        })
    end

    return src.createFragment({
        ClanKitCard = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.3, 1),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.05, 0),
                PaddingLeft = UDim.new(0.1, 0),
                PaddingRight = UDim.new(0.1, 0)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement(KitViewport, {
                Size = UDim2.fromScale(1, 0.6),
                Kit = p1.Kit
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.3)
            }, {
                src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    SizeConstraint = "RelativeXX",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = "<b>" .. v2.name .. "</b>",
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                }),
                v3()
            })
        })
    })
end

return {
    ClanProfileKitShopCard = src2.new(src)(v1)
}
