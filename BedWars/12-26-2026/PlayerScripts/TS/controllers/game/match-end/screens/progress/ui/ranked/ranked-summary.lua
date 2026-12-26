-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), src (copy), RankMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = RankMeta[p1.RankChangeData.newDivision.division]
    local WHITE = ColorUtil.WHITE

    if p1.RankChangeData.rpDelta > 0 then
        WHITE = ColorUtil.hexColor(10419264)
    elseif p1.RankChangeData.rpDelta < 0 then
        WHITE = ColorUtil.hexColor(16737380)
    end

    local v3 = p1.RankChangeData.oldDivision.division < p1.RankChangeData.newDivision.division
    local v4 = p1.RankChangeData.oldDivision.division > p1.RankChangeData.newDivision.division
    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v5 = #t2

    if v3 or v4 then
        v4 = src.createFragment({
            RankDivision = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.12 or 0.09),
                Text = v3 and "PROMOTION" or "DEMOTION",
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = WHITE
            })
        })
    end

    if v4 then
        t2[v5 + 1] = v4
    end

    local _ = #t2

    t2.RankIcon = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.5 or 0.45),
        ScaleType = Enum.ScaleType.Fit,
        Image = v2.image
    })
    t2.RankDivision = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.2 or 0.14),
        Text = "<font color=\"" .. ColorUtil.richTextColor(WHITE) .. "\">" .. (if p1.RankChangeData.rpDelta >= 0 then "+" else "") .. tostring(p1.RankChangeData.rpDelta) .. "</font> LP",
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    t2.RankTitle = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        TextScaled = true,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.1 or 0.08),
        Text = v2.name,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    return src.createElement("Frame", t1, t2)
end

return {
    RankedSummary = src2.new(src)(v1)
}
