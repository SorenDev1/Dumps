-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {
    time = {
        color = Theme.mcRed,
        icon = BedwarsImageId.HUD_TIMER_ICON,
        textColor = ColorUtil.WHITE
    },
    bids = {
        color = Theme.mcYellow,
        textColor = ColorUtil.BLACK
    },
    outbid = {
        color = Theme.mcRed,
        textColor = ColorUtil.WHITE
    },
    bidding = {
        color = ColorUtil.darken(Theme.mcGreen, 0.8),
        textColor = ColorUtil.WHITE
    }
}

local function v1(p1) -- line: 27
    -- upvalues: src (copy), t1 (copy)
    local t2 = {
        BorderSizePixel = 0,
        BackgroundColor3 = t1[p1.Type].color,
        AutomaticSize = Enum.AutomaticSize.XY,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 1),
            PaddingBottom = UDim.new(0, 1),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4)
        })
    }
    local v2 = #t3
    local v3 = t1[p1.Type].icon ~= nil and src.createElement("ImageLabel", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Image = t1[p1.Type].icon,
        Size = UDim2.fromOffset(14, 14),
        ScaleType = Enum.ScaleType.Fit
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v3 then
        t3[v2 + 1] = v3
    end

    t3[#t3 + 1] = src.createElement("TextLabel", {
        LayoutOrder = 2,
        TextSize = 12,
        TextWrapped = true,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Text = p1.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
        TextColor3 = t1[p1.Type].textColor
    })

    return src.createFragment({
        ClanAuctionItemTagBanner = src.createElement("Frame", t2, t3)
    })
end

return {
    ClanAuctionItemTagBanner = src2.new(src)(v1)
}
