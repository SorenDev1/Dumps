-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, TabsComponent = out.ColorUtil, out.DeviceUtil, out.Empty, out.TabsComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanWarActiveWarInfo = RuntimeLib.import(script, script.Parent, "clan-war-active-war-info").ClanWarActiveWarInfo
local ClanWarPlayerMissions = RuntimeLib.import(script, script.Parent, "clan-war-player-missions").ClanWarPlayerMissions
local ClanWarLeaderboard = RuntimeLib.import(script, script.Parent, "leaderboard", "clan-war-leaderboard").ClanWarLeaderboard
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WAR = "war"
t1.war = "WAR"
self.LEADERBOARD = "leaderboard"
t1.leaderboard = "LEADERBOARD"
self.MISSIONS = "missions"
t1.missions = "MISSIONS"

local function v3(p1, p2) -- line: 32
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), TabsComponent (copy), v1 (copy), Maid (copy), src (copy), ClanWarUtils (copy), default (copy), Theme (copy), ClanProfilePageLayout (copy), ClanWarActiveWarInfo (copy), ClanWarPlayerMissions (copy), ClanWarLeaderboard (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(self.WAR)
    local v6, v7 = useState(nil)
    local v8 = Maid.new()
    local v9 = ClanWarUtils.getActiveClanWarId()
    local v10 = ClanWarUtils.areClanWarsDisabled()
    local myClanId = p1.store.Clans.myClanId

    useEffect(function() -- line: 42
        -- upvalues: v7 (copy), v8 (copy), v9 (copy), myClanId (copy), DeviceUtil (copy), default (copy)
        local v11 = true

        if v9 == "" then
        elseif v9 then
            if not DeviceUtil.isHoarceKat() then
                default.Client:Get("RequestClanWarInfo"):CallServerAsync():andThen(function(p3) -- line: 48
                    -- upvalues: v7 (copy)
                    if p3 then
                        v7(p3)
                    end
                end)
            end

            v11 = false
        end

        if v11 then
            return nil
        end

        if not DeviceUtil.isHoarceKat() then
            v8:GiveTask(default.Client:Get("SendClanWarInfo"):Connect(function(p4) -- line: 56
                -- upvalues: v7 (copy)
                v7(p4.clanWarInfo)
            end))
        end

        v8:GiveTask(function() -- line: 61
            -- upvalues: myClanId (copy), DeviceUtil (copy), default (copy)
            local v12 = not DeviceUtil.isHoarceKat() and myClanId

            if v12 ~= "" and v12 then
                default.Client:Get("UnsubscribeClanWarInfo"):CallServerAsync(myClanId)
            end
        end)

        return function() -- line: 67
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    local t4 = {
        PaddingBottom = true
    }
    local t5 = {}
    local v13 = #t5
    local v14 = v10 and src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 0.25),
        Text = "<b>CLAN WARS CURRENTLY <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">DISABLED</font></b>",
        TextColor3 = ColorUtil.WHITE,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    })

    if v14 then
        t5[v13 + 1] = v14
    end

    local v15 = #t5
    local v16 = not v10

    if v16 then
        local t6 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t7 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            })
        }
        local v17 = #t7
        local t8 = {
            Value = v4
        }
        local v18 = v1.values(self)

        local function v19(p5, p6) -- line: 112
            return {
                value = p5,
                text = string.upper(p5),
                layoutOrder = p6
            }
        end

        local v21 = table.create(#v18)

        for v22, v23 in v18 do
            local v24 = v22 - 1

            v21[v22] = {
                value = v23,
                text = string.upper(v23),
                layoutOrder = v24
            }
        end

        t8.Tabs = v21

        t8.OnChange = function(p7) -- line: 126
            -- upvalues: v5 (copy)
            v5(p7.value)
        end

        t8.FrameProps = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.08)
        }
        t8.UIListLayout = {
            HorizontalAlignment = Enum.HorizontalAlignment.Left
        }
        t7[v17 + 1] = src.createElement(TabsComponent, t8)

        local v25 = v17 + 2

        if v4 == self.WAR then
            t7[v25] = src.createElement(ClanWarActiveWarInfo, {
                store = p1.store,
                ActiveClanWar = v6
            })
        else
            t7[v25] = src.createFragment()
        end

        local v26 = #t7
        local v27 = v4 == self.LEADERBOARD and src.createElement(ClanWarLeaderboard)

        if v27 then
            t7[v26 + 1] = v27
        end

        local v28 = #t7
        local v29 = v4 == self.MISSIONS and src.createElement(ClanWarPlayerMissions, {
            store = p1.store
        })

        if v29 then
            t7[v28 + 1] = v29
        end

        v16 = src.createElement(Empty, t6, t7)
    end

    if v16 then
        t5[v15 + 1] = v16
    end

    return src.createElement(ClanProfilePageLayout, t4, t5)
end

return {
    ClanWarTab = src2.new(src)(v3)
}
