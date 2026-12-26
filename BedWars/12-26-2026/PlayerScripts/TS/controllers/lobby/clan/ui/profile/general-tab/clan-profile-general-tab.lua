-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfileGeneralDailyContribution = RuntimeLib.import(script, script.Parent, "clan-profile-general-daily-contribution").ClanProfileGeneralDailyContribution
local ClanProfileGeneralHeader = RuntimeLib.import(script, script.Parent, "clan-profile-general-header").ClanProfileGeneralHeader
local ClanProfileGeneralKitUnlocks = RuntimeLib.import(script, script.Parent, "clan-profile-general-kit-unlocks").ClanProfileGeneralKitUnlocks
local ClanProfileGeneralTextBox = RuntimeLib.import(script, script.Parent, "clan-profile-general-textbox").ClanProfileGeneralTextBox

local function v1(p1, p2) -- line: 11
    -- upvalues: Empty (copy), src (copy), Theme (copy), ClanProfileGeneralDailyContribution (copy), ClanProfileGeneralHeader (copy), ClanProfileGeneralKitUnlocks (copy), ClanProfileGeneralTextBox (copy)
    local _ = p2.useState
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        local n1 = 0

        for _ in myClan.kitShop.unlocks do
            n1 += 1
        end

        myClan = n1
    end

    if myClan == nil then
        myClan = 0
    end

    local v2 = myClan > 0
    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIPadding", {
            PaddingBottom = UDim.new(0, 15)
        })
    }
    local v3 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 0.85)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        }),
        src.createElement(ClanProfileGeneralHeader, {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 150),
            BackgroundColor3 = Theme.backgroundTertiary,
            Clan = p1.Clan,
            GuestView = p1.GuestView
        })
    }
    local v4 = #t4
    local v5 = p1.GuestView and src.createElement(ClanProfileGeneralTextBox, {
        Title = "Introduction",
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Text = p1.Clan.introduction,
        Size = UDim2.fromScale(1, 0.3),
        BackgroundColor3 = Theme.backgroundPrimary
    })

    if v5 then
        t4[v4 + 1] = v5
    end

    local v6 = #t4
    local v7 = not p1.GuestView
    local v8

    if v7 then
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.announcement
        end

        v8 = myClan ~= nil

        if v8 then
            local t5 = {
                Title = "Announcement",
                Text = p1.store.Clans.myClan.announcement
            }
            local myClan = p1.store.Clans.myClan

            if myClan ~= nil then
                local n2 = 0

                for _ in myClan.kitShop.unlocks do
                    n2 += 1
                end

                myClan = n2
            end

            t5.BorderBottom = myClan > 0
            t5.Size = UDim2.fromScale(1, 0.3)
            t5.BackgroundColor3 = Theme.backgroundPrimary
            t5.BorderSizePixel = 0
            t5.LayoutOrder = 2
            v8 = src.createElement(ClanProfileGeneralTextBox, t5)
        end
    else
        v8 = v7
    end

    if v8 then
        t4[v6 + 1] = v8
    end

    local v9 = #t4
    local v10 = not p1.GuestView and v2 and src.createElement(ClanProfileGeneralKitUnlocks, {
        BorderSizePixel = 0,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.3),
        BackgroundColor3 = Theme.backgroundPrimary,
        KitShopUnlocks = p1.store.Clans.myClan.kitShop.unlocks
    })

    if v10 then
        t4[v9 + 1] = v10
    end

    t2[v3 + 1] = src.createElement(Empty, t3, t4)

    local v11 = not p1.GuestView and p1.store.Clans.myClanMember

    if v11 then
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            local n3 = 0

            for _ in myClan.members do
                n3 += 1
            end

            myClan = n3
        end

        local t6 = {}

        t6.MemberCount = myClan

        local myClan2 = p1.store.Clans.myClan

        t6.DailyMemberContributions = if myClan2 ~= nil then myClan2.clanContribution.dailyMemberContributions else myClan2

        local myClan3 = p1.store.Clans.myClan

        t6.DailyClanContribution = if myClan3 ~= nil then myClan3.clanContribution.dailyClanContribution else myClan3
        v11 = src.createElement(ClanProfileGeneralDailyContribution, t6)
    end

    if v11 then
        t2[v3 + 2] = v11
    end

    return src.createElement(Empty, t1, t2)
end

return {
    ClanProfileGeneralTab = src2.new(src)(v1)
}
