-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Empty, StringUtil, TooltipContainer = out.AutoSizedText, out.Empty, out.StringUtil, out.TooltipContainer
local OutCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutCubic
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), Empty (copy), StringUtil (copy), TooltipContainer (copy), OutCubic (copy), src (copy), default (copy), BedwarsKitMeta (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    local function v3() -- line: 18
        -- upvalues: v2 (copy), OutCubic (copy), default (copy)
        local v4 = v2:getValue()

        if v4 then
            default(0.2, OutCubic, function(p3) -- line: 21
                -- upvalues: v4 (copy)
                v4.Position = p3
            end, UDim2.fromScale(1, -0.4), UDim2.fromScale(1, 0))
        end
    end

    local BanData = p1.BanData

    if BanData ~= nil then
        BanData = BanData.Kit
    end

    useEffect(v3, { BanData })

    local BanData2 = p1.BanData

    if BanData2 ~= nil then
        BanData2 = BanData2.Probability
    end

    local v5 = BanData2 ~= nil

    if v5 then
        local t1 = {
            Size = UDim2.fromScale(1, 0.25)
        }
        local BanData = p1.BanData

        if BanData ~= nil then
            BanData = BanData.Probability
        end

        if BanData == nil then
            BanData = 0
        end

        t1.Text = StringUtil.roundNumber(BanData * 100, 1) .. "%"
        t1.TextColor3 = Color3.fromRGB(255, 255, 255)
        t1.TextXAlignment = "Center"
        t1.TextScaled = true
        t1.Font = Enum.Font.SourceSansBold
        t1.AutoLocalize = false
        t1.BorderSizePixel = 0
        t1.BackgroundTransparency = 1
        t1.LayoutOrder = 1
        v5 = src.createFragment({
            Probability = src.createElement("TextLabel", t1)
        })
    end

    local t2 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        Position = p1.Position,
        AnchorPoint = p1.AnchorPoint
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.9
        })
    }
    local v6 = #t3

    if v5 then
        t3[v6 + 1] = v5
    end

    local _ = #t3
    local _UDim2 = UDim2
    local BanData3 = p1.BanData

    if BanData3 ~= nil then
        BanData3 = BanData3.Probability
    end

    local t4 = {
        Size = _UDim2.fromScale(1, BanData3 == nil and 1 or 0.7),
        SizeConstraint = "RelativeYY",
        BackgroundColor3 = Color3.fromRGB(159, 49, 49),
        BorderColor3 = p1.TeamColor or Color3.fromRGB(28, 28, 28),
        LayoutOrder = 2
    }
    local BanData4 = p1.BanData

    if BanData4 ~= nil then
        BanData4 = BanData4.Kit
    end

    local v7 = BanData4 and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = BedwarsKitMeta[p1.BanData.Kit].name,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v8 = #t5

    if v7 then
        t5[v8 + 1] = v7
    end

    local v9 = #t5
    local BanData5 = p1.BanData

    if BanData5 ~= nil then
        BanData5 = BanData5.Kit
    end

    local v10 = BanData5 and src.createFragment({
        KitImage = src.createElement("ImageLabel", {
            Image = BedwarsKitMeta[p1.BanData.Kit].renderImage,
            BorderSizePixel = 0,
            ScaleType = "Crop",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = "RelativeYY",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            [src.Ref] = v2
        })
    })

    if v10 then
        t5[v9 + 1] = v10
    end

    local v11 = #t5
    local BanData6 = p1.BanData

    if BanData6 ~= nil then
        BanData6 = BanData6.LockedIn
    end

    local v12 = BanData6 and src.createFragment({
        BanIcon = src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            ScaleType = "Crop",
            BackgroundTransparency = 1,
            SizeConstraint = "RelativeYY",
            Image = BedwarsImageId.BLOCK_ICON,
            Size = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v12 then
        t5[v11 + 1] = v12
    end

    local v13 = #t5
    local v14 = p1[src.Children]

    if v14 then
        for v15, v16 in v14 do
            if type(v15) == "number" then
                t5[v13 + v15] = v16
            else
                t5[v15] = v16
            end
        end
    end

    t3.Box = src.createElement("Frame", t4, t5)

    return src.createFragment({
        MatchDraftBanBox = src.createElement(Empty, t2, t3)
    })
end

return {
    MatchDraftBanBox = src2.new(src)(v1)
}
