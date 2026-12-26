-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), ClanUtil (copy)
    local _ = p2.useState
    local v2 = if p1.Clan.extraData.emblem == "" or p1.Clan.extraData.emblem == nil then ClanUtil.FALLBACK_CLAN_ICON else p1.Clan.extraData.emblem
    local t1 = {
        Size = UDim2.new(0.96, 0, 0, 60),
        BackgroundColor3 = if p1.Selected then Color3.fromRGB(64, 69, 112) else Color3.fromRGB(47, 49, 80)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    t1[src.Event.Activated] = p1.OnClick

    local t2 = {}
    local v5 = #t2
    local v6 = p1.Selected and src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.WHITE
    })

    if v6 then
        t2[v5 + 1] = v6
    end

    local v7 = #t2

    t2[v7 + 1] = src.createElement(Padding, {
        Padding = {
            Vertical = 4,
            Horizontal = 8
        }
    })
    t2[v7 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })
    t2[v7 + 3] = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.03, 0)
    })
    t2.ClanIcon = src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromOffset(54, 54),
        Image = v2
    })
    t2.ClanIdentity = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.35, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        }),
        ClanName = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 18,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = p1.Clan.name,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        ClanTag = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 14,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 14),
            Text = "[" .. p1.Clan.tag .. "]",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        })
    })
    t2.ClanStats = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.5, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        ClanLevel = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 14,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.33, 1),
            Text = "Lv. " .. tostring(p1.Clan.extraData.clanLevel),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        }),
        ClanMembersCount = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 14,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            Size = UDim2.fromScale(0.33, 1),
            Text = tostring(#p1.Clan.members) .. "/" .. tostring(p1.Clan.maxMembers),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        })
    })

    return src.createFragment({
        ClanSearchListingCard = src.createElement("ImageButton", t1, t2)
    })
end

return {
    ClanSearchListingCard = src2.new(src)(v1)
}
