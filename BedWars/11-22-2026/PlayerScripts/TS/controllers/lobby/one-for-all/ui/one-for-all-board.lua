-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, Empty = out.ColorUtil, out.Countdown, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Countdown (copy), Empty (copy), src (copy), getBedwarsKitMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        StudsOffsetWorldSpace = Vector3.new(0, -6, -4.5),
        ResetOnSpawn = false,
        MaxDistance = 200,
        Adornee = p1.Adornee,
        Size = UDim2.fromScale(6, 3)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BorderSizePixel = 1,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(26, 26, 31)
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromRGB(6, 6, 6)
        })
    }
    local v2 = #t4
    local v3 = p1.BedwarsKit ~= nil and src.createFragment({
        ActiveKitContainer = src.createElement("Frame", {
            LayoutOrder = 1,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.fromScale(1, 0.5),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 208, 88)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 219, 126))
                })
            }),
            KitImage = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(-0.15, 0.4),
                Size = UDim2.fromScale(3, 3),
                ScaleType = Enum.ScaleType.Fit,
                Image = getBedwarsKitMeta(p1.BedwarsKit).renderImage
            }),
            KitName = src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Right",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(0.925, 0.5),
                Size = UDim2.fromScale(0.85, 0.8),
                Text = getBedwarsKitMeta(p1.BedwarsKit).name,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }, {
                src.createElement("UIStroke", {
                    Transparency = 0.3,
                    Thickness = 2,
                    Color = ColorUtil.BLACK
                })
            })
        })
    })

    if v3 then
        t4[v2 + 1] = v3
    end

    local v4 = #t4
    local v5 = p1.EndTime ~= 0 and src.createFragment({
        CountdownContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(0.75, 0.45),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.1, 0),
                PaddingBottom = UDim.new(0.1, 0),
                PaddingLeft = UDim.new(0.075, 0),
                PaddingRight = UDim.new(0.075, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Right",
                SortOrder = "LayoutOrder"
            }),
            HelperLabel = src.createElement("TextLabel", {
                Text = "NEXT KIT IN",
                TextScaled = true,
                TextXAlignment = "Right",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.4),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 208, 88)
            }),
            src.createElement(Countdown, {
                EndTime = p1.EndTime,
                TextLabel = {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.6),
                    TextXAlignment = Enum.TextXAlignment.Right
                },
                CountdownConfig = {
                    seconds = true,
                    minutes = true,
                    hours = true
                }
            }, {
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Color = Color3.fromRGB(6, 6, 6)
                })
            })
        })
    })

    if v5 then
        t4[v4 + 1] = v5
    end

    t2.Container = src.createElement("Frame", t3, t4)

    return src.createFragment({
        OneForAllBoard = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    OneForAllBoard = src2.new(src)(v1)
}
