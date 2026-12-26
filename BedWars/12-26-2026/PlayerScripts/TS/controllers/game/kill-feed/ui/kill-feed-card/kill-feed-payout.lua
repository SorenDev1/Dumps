-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v2(p1, p2) -- line: 10
    -- upvalues: DeviceUtil (copy), Empty (copy), v1 (copy), src (copy), getItemMeta (copy)
    local _ = p2.useState
    local v3 = src.createRef()
    local v4 = v1.entries(p1.killPayout)

    local function v5(p3, _) -- line: 14
        -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), getItemMeta (copy)
        local v6 = p3[1]
        local v7 = p3[2]
        local v8 = getItemMeta(v6)

        return src.createElement(Empty, {
            AutomaticSize = "X",
            Size = UDim2.fromScale(0, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 3)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1.6),
                Image = v8.image,
                ScaleType = Enum.ScaleType.Crop
            }),
            src.createElement("TextLabel", {
                Font = "GothamBold",
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                TextScaled = true,
                AutomaticSize = "X",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0, 0.95),
                Text = "+" .. tostring(v7.amount),
                TextColor3 = v8.displayNameColor or Color3.fromRGB(255, 255, 255),
                TextYAlignment = DeviceUtil.isSmallScreen() and "Bottom" or "Center"
            })
        })
    end

    local v12 = table.create(#v4)

    for v13, v14 in v4 do
        v12[v13] = v5(v14, v13 - 1, v4)
    end

    local t3 = {
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        Size = p1.Size,
        LayoutOrder = 1,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.3,
        [src.Ref] = v3,
        AutomaticSize = "X"
    }
    local t4 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, -3)
        })
    }
    local v15 = #t4

    for v16, v17 in v12 do
        t4[v15 + v16] = v17
    end

    return src.createFragment({
        KillFeedPayoutContainer = src.createElement("Frame", t3, t4)
    })
end

return {
    KillFeedPayout = src2.new(src)(v2)
}
