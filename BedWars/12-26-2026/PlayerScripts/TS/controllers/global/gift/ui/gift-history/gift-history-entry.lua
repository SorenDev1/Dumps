-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ImageId, PlayerRender = out.ColorUtil, out.DeviceUtil, out.ImageId, out.PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function getPaymentLabel(p1) -- line: 12
    if p1.giftTokenSource == "content_creator" then
        return "CREATOR TOKEN"
    end

    if p1.direction == "received" then
        return "RECEIVED"
    end

    if p1.usedGiftToken then
        return "GIFT TOKEN"
    end

    return "STANDARD GIFT"
end

local function v1(p2) -- line: 24
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ImageId (copy), PlayerRender (copy), src (copy), GiftMeta (copy), Theme (copy)
    local Entry = p2.Entry
    local v2 = DeviceUtil.isSmallScreen()
    local v3 = GiftMeta[Entry.giftType]

    if v3 ~= nil then
        v3 = v3.imageId
    end

    local v4 = if Entry.direction == "sent" then "To" else "From"
    local v5 = DateTime.fromUnixTimestamp(Entry.timestamp)
    local v6 = if v2 then v5:FormatLocalTime("L", "en-us") .. "\n" .. v5:FormatLocalTime("LT", "en-us") else v5:FormatLocalTime("lll", "en-us")
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, v2 and 68 or 76),
        BackgroundColor3 = Theme.backgroundTertiary,
        LayoutOrder = p2.LayoutOrder
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v2 and 7 or 10)
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromOffset(v2 and 38 or 44, v2 and 38 or 44)
    }

    t4.Image = if v3 == nil then ImageId.GIFTS_SOLID else v3
    t4.ScaleType = Enum.ScaleType.Fit
    t4.BackgroundTransparency = 1
    t4.LayoutOrder = 1
    t3.GiftImage = src.createElement("ImageLabel", t4)
    t3.Player = src.createElement(PlayerRender, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromOffset(v2 and 34 or 40, v2 and 34 or 40),
        PlayerUserId = Entry.otherPlayer.userId
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })

    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, v2 and -198 or -238, 1, 0)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 1)
        }),
        GiftName = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, v2 and 17 or 19),
            Text = Entry.giftName,
            TextColor3 = ColorUtil.WHITE,
            TextSize = v2 and 14 or 16,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        PlayerAndPayment = src.createElement("TextLabel", {
            TextTransparency = 0.28,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AutoLocalize = false,
            Size = UDim2.new(1, 0, 0, v2 and 15 or 17),
            Text = v4 .. " @" .. Entry.otherPlayer.name .. "  -  " .. (if Entry.giftTokenSource == "content_creator" then "CREATOR TOKEN"
                elseif Entry.direction == "received" then "RECEIVED"
                elseif Entry.usedGiftToken then "GIFT TOKEN"
                else "STANDARD GIFT"),
            TextColor3 = ColorUtil.WHITE,
            TextSize = v2 and 11 or 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Font = Enum.Font.Roboto
        })
    }
    local v9 = #t7
    local v10 = not v2 and Entry.message ~= "" and src.createFragment({
        Message = src.createElement("TextLabel", {
            TextTransparency = 0.45,
            TextSize = 12,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            AutoLocalize = false,
            Size = UDim2.new(1, 0, 0, 15),
            Text = "\"" .. Entry.message .. "\"",
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Font = Enum.Font.Roboto
        })
    })

    if v10 then
        t7[v9 + 1] = v10
    end

    t3.Details = src.createElement("Frame", t6, t7)
    t3.Timestamp = src.createElement("TextLabel", {
        TextTransparency = 0.35,
        TextWrapped = true,
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.new(0, v2 and 72 or 102, 1, 0),
        Text = v6,
        TextColor3 = ColorUtil.WHITE,
        TextSize = v2 and 10 or 12,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Enum.Font.Roboto
    })

    return src.createFragment({
        [Entry.id] = src.createElement("Frame", t1, t3)
    })
end

return {
    GiftHistoryEntry = src2.new(src)(v1)
}
