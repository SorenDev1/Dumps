-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, Empty, ImageId = out.ButtonComponent, out.ColorUtil, out.Empty, out.ImageId
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil

local function v1(_, p2) -- line: 15
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), Empty (copy), ImageId (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), Gamepass (copy), Theme (copy), MarketplaceUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 19
        -- upvalues: v3 (copy), Gamepass (copy), MarketplaceUtil (copy)
        MarketplaceUtil.getGamePassProductInfoAsync(Gamepass.CLAN_CREATE_PASS):andThen(function(p3) -- line: 21
            -- upvalues: v3 (copy)
            if (if p3 == nil then p3 else p3.PriceInRobux) == nil then
                return nil
            end

            v3(if p3 == nil then p3 else p3.PriceInRobux)
        end):catch(function() -- line: 35
        end)
    end, {})

    local function v5() -- line: 37
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.ClanController:promptClanPassPurchase()
    end

    return src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.9)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 20)
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.3),
            Image = BedwarsImageId.CLAN
        }),
        src.createElement(Empty, {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "<b>CLAN PASS</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                BackgroundTransparency = 1,
                TextXAlignment = "Center",
                Size = UDim2.fromScale(1, 0),
                TextColor3 = Theme.textPrimary
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24
                })
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "Purchase the Clan Pass to create a clan",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextTransparency = 0.4,
                BackgroundTransparency = 1,
                TextXAlignment = "Center",
                Size = UDim2.fromScale(1, 0),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 20
                })
            })
        }),
        src.createElement(ButtonComponent, {
            Selectable = false,
            Size = UDim2.new(0.8, 0, 0, 50),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = v5
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0, 10)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Image = ImageId.ROBUX,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.65, 0.55),
                AnchorPoint = Vector2.new(1, 0.5)
            }),
            src.createElement("TextLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                Text = "<b>" .. tostring(v2) .. "</b>",
                Size = UDim2.fromScale(1, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })
end

return {
    ClanCreatePurchase = src2.new(src)(v1)
}
