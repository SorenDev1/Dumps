-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, DarkBackground, DeviceUtil, ImageId = out.ButtonComponent, out.DarkBackground, out.DeviceUtil, out.ImageId
local OfflinePlayerUtil, ScaleComponent, SlideIn, WidgetComponent = out.OfflinePlayerUtil, out.ScaleComponent, out.SlideIn, out.WidgetComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SuggestedPlayerListTabs = RuntimeLib.import(script, script.Parent, "gift-ui-types").SuggestedPlayerListTabs
local GiftingForm = RuntimeLib.import(script, script.Parent, "gifting-form", "gifting-form").GiftingForm
local GiftingSuggestedList = RuntimeLib.import(script, script.Parent, "gifting-suggested-list", "gifting-suggested-list").GiftingSuggestedList

local function v2(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), ButtonComponent (copy), DarkBackground (copy), DeviceUtil (copy), ImageId (copy), OfflinePlayerUtil (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), v1 (copy), src (copy), Players (copy), BedwarsAppIds (copy), GiftMeta (copy), Theme (copy), SuggestedPlayerListTabs (copy), GiftingForm (copy), GiftingSuggestedList (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(SuggestedPlayerListTabs.SERVER)
    local v5

    if DeviceUtil.isHoarceKat() then
        local v6 = v1.values(OfflinePlayerUtil.Dummy)

        local function v7(p3) -- line: 31
            return {
                displayName = "",
                name = p3.name,
                userId = p3.userId
            }
        end

        v5 = table.create(#v6)

        for v9, v10 in v6 do
            local _ = v9 - 1

            v5[v9] = {
                displayName = "",
                name = v10.name,
                userId = v10.userId
            }
        end
    else
        v5 = p1.RobloxFriends

        if v5 ~= nil then
            local function v11(p4) -- line: 49
                return {
                    displayName = "",
                    name = p4.username,
                    userId = p4.userId
                }
            end

            local v13 = table.create(#v5)

            for v14, v15 in v5 do
                local _ = v14 - 1

                v13[v14] = {
                    displayName = "",
                    name = v15.username,
                    userId = v15.userId
                }
            end

            v5 = v13
        end

        if v5 == nil then
            v5 = {}
        end
    end

    local v16 = useState(v5)
    local v17, v18 = useState({})
    local v19, v20 = useState(nil)
    local v21 = GiftMeta[p1.GiftType]

    useEffect(function() -- line: 76
        -- upvalues: v18 (copy), DeviceUtil (copy), OfflinePlayerUtil (copy), v1 (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            local v22 = v1.values(OfflinePlayerUtil.Dummy)

            local function v23(p5) -- line: 79
                return {
                    name = p5.name,
                    displayName = p5.displayName,
                    userId = p5.userId
                }
            end

            local v25 = table.create(#v22)

            for v26, v27 in v22 do
                local _ = v26 - 1

                v25[v26] = {
                    name = v27.name,
                    displayName = v27.displayName,
                    userId = v27.userId
                }
            end

            v18(v25)
        else
            local Players2 = Players:GetPlayers()

            local function v28(p6) -- line: 96
                -- upvalues: OfflinePlayerUtil (copy), Players (copy)
                if p6 == Players.LocalPlayer then
                    return nil
                end

                return OfflinePlayerUtil.getOfflinePlayer(p6)
            end

            local t1 = {}
            local n1 = 0

            for v29, player in Players2 do
                local _ = v29 - 1
                local v30 = if player == Players.LocalPlayer then nil else OfflinePlayerUtil.getOfflinePlayer(player)

                if v30 ~= nil then
                    n1 += 1
                    t1[n1] = v30
                end
            end

            v18(t1)
        end
    end, {})

    local t2 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v31 = #t3
    local t4 = {}
    local v32 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(620, 463)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(775, 579),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v33 = #t6
    local t7 = {
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        TitleIcon = ImageId.GIFTS_SOLID,
        Title = "Gift " .. v21.name,
        HeaderChildren = src.createFragment({
            GiftHistory = src.createElement(ButtonComponent, {
                Text = "HISTORY",
                TextSize = 12,
                ZIndex = 5,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -53, 0.5, 0),
                Size = UDim2.fromOffset(86, 28),
                BackgroundColor3 = Theme.interactionPrimary,
                CornerRadius = UDim.new(0, 5),
                OnClick = function() -- OnClick | line: 158
                    -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFT_HISTORY, {
                        ReturnGiftType = p1.GiftType,
                        ReturnCustomImage = p1.CustomImage
                    })
                end
            })
        })
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        }),
        src.createElement(GiftingSuggestedList, {
            LayoutOrder = 1,
            SetSelectedUser = v20,
            SuggestedPlayerListTab = v3,
            SetSuggestedPlayerListTab = v4,
            Friends = v16,
            PlayersInServer = v17,
            Size = UDim2.new(0.43, -8, 1, 0)
        })
    }
    local v34 = #t10
    local t11 = {
        SelectedUser = v19
    }
    local t12 = {}
    local v35 = #t12
    local v36 = #v17

    table.move(v17, 1, v36, v35 + 1, t12)

    local v37 = v35 + v36

    table.move(v16, 1, #v16, v37 + 1, t12)
    t11.Players = t12
    t11.GiftType = p1.GiftType
    t11.CustomImage = p1.CustomImage
    t11.Size = UDim2.new(0.57, -8, 1, 0)
    t11.LayoutOrder = 2
    t10[v34 + 1] = src.createElement(GiftingForm, t11)
    t6[v33 + 1] = src.createElement(WidgetComponent, t7, t10)
    t4[v32 + 1] = src.createElement("Frame", t5, t6)
    t3[v31 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", t2, t3)
end

local v38 = src2.new(src)(v2)

return {
    GiftingCore = src3.connect(function(p7, p8) -- line: 207
        local t13 = {}

        for v39, v40 in p8 do
            t13[v39] = v40
        end

        t13.RobloxFriends = p7.Friends.friends

        return t13
    end)(v38)
}
