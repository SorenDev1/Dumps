-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, Empty, EmptyButton = out.DarkBackground, out.DeviceUtil, out.Empty, out.EmptyButton
local SlideIn = out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedTeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-type").BedTeamUpgrade
local getSortedTeamUpgrades = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-meta").getSortedTeamUpgrades
local TeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-type").TeamUpgrade
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedTeamUpgradeCard = RuntimeLib.import(script, script.Parent, "bed-team-upgrade-card").BedTeamUpgradeCard
local TeamUpgradeCard = RuntimeLib.import(script, script.Parent, "team-upgrade-card").TeamUpgradeCard
local TeamUpgradeCurrencyCount = RuntimeLib.import(script, script.Parent, "team-upgrade-currency-count").TeamUpgradeCurrencyCount

local function v2(p1, p2) -- line: 26
    -- upvalues: RuntimeLib (copy), Flamework (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), SlideIn (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), getQueueMeta (copy), BedTeamUpgrade (copy), getSortedTeamUpgrades (copy), TeamUpgrade (copy), TeamUpgradeUtil (copy), GamePlayerUtil (copy), default (copy), BedTeamUpgradeCard (copy), TeamUpgradeCard (copy), TeamUpgradeCurrencyCount (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = p1.TeamUpgradesPurchased[TeamUpgrade.DAMAGE]

    if v3 == nil then
        v3 = 0
    end

    local v4, v5 = useState(v3)
    local v6 = p1.TeamUpgradesPurchased[TeamUpgrade.ARMOR]

    if v6 == nil then
        v6 = 0
    end

    local v7, v8 = useState(v6)
    local v9 = p1.TeamUpgradesPurchased[TeamUpgrade.TEAM_GENERATOR]

    if v9 == nil then
        v9 = 0
    end

    local v10, v11 = useState(v9)
    local v12 = p1.TeamUpgradesPurchased[TeamUpgrade.DIAMOND_GENERATOR]

    if v12 == nil then
        v12 = 0
    end

    local v13, v14 = useState(v12)
    local v15 = p1.TeamUpgradesPurchased[TeamUpgrade.BREAK_SPEED]

    if v15 == nil then
        v15 = 0
    end

    local v16, v17 = useState(v15)
    local v18, v19 = useState(p1.BedTeamUpgradesPurchased[BedTeamUpgrade.BED_ALARM] == true)
    local v20, v21 = useState(p1.BedTeamUpgradesPurchased[BedTeamUpgrade.BED_SHIELD] == true)
    local v22 = p1.TeamUpgradesPurchased[TeamUpgrade.SURVIVAL_BED_UPGRADE]

    if v22 == nil then
        v22 = 0
    end

    local v23, v24 = useState(v22)
    local v25 = p1.TeamUpgradesPurchased[TeamUpgrade.SURVIVAL_PLUNDER_UPGRADE]

    if v25 == nil then
        v25 = 0
    end

    local v26, v27 = useState(v25)
    local v28 = if DeviceUtil.isHoarceKat() then 0 else GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
    local v29 = getSortedTeamUpgrades()

    if not p1.QueueType then
        return src.createFragment()
    end

    local v30 = getQueueMeta(p1.QueueType)
    local v31 = v1.values(BedTeamUpgrade)
    local t1 = {}
    local n1 = 0

    for v32, v33 in v31 do
        local _ = v32 - 1
        local v34 = true

        if v30.disabledBedTeamUpgrades ~= nil then
            local disabledBedTeamUpgrades = v30.disabledBedTeamUpgrades

            v34 = table.find(disabledBedTeamUpgrades, v33) == nil
        end

        if v34 == true then
            n1 += 1
            t1[n1] = v33
        end
    end

    local v35 = false

    if p1.QueueType then
        local disabledFeatures = getQueueMeta(p1.QueueType).disabledFeatures

        if disabledFeatures ~= nil then
            disabledFeatures = disabledFeatures.disableBedTeamUpgrades
        end

        v35 = disabledFeatures == true
    end

    local function getHasBedUpgrade(p3) -- line: 121
        -- upvalues: v18 (copy), v20 (copy), BedTeamUpgrade (copy)
        if p3 == BedTeamUpgrade.BED_ALARM then
            return v18
        end

        if p3 == BedTeamUpgrade.BED_SHIELD then
            return v20
        end
    end

    local function getUpgradeTier(p4) -- line: 131
        -- upvalues: v4 (copy), v7 (copy), v10 (copy), v13 (copy), v16 (copy), v23 (copy), v26 (copy), TeamUpgrade (copy)
        if p4 == TeamUpgrade.DAMAGE then
            return v4
        end

        if p4 == TeamUpgrade.ARMOR then
            return v7
        end

        if p4 == TeamUpgrade.TEAM_GENERATOR then
            return v10
        end

        if p4 == TeamUpgrade.DIAMOND_GENERATOR then
            return v13
        end

        if p4 == TeamUpgrade.BREAK_SPEED then
            return v16
        end

        if p4 == TeamUpgrade.SURVIVAL_BED_UPGRADE then
            return v23
        end

        if p4 == TeamUpgrade.SURVIVAL_PLUNDER_UPGRADE then
            return v26
        end
    end

    local function setUpgradeTier(p5, p6) -- line: 156
        -- upvalues: v5 (copy), v8 (copy), v11 (copy), v14 (copy), v17 (copy), v24 (copy), v27 (copy), TeamUpgrade (copy)
        if p5 == TeamUpgrade.DAMAGE then
            v5(p6)
        elseif p5 == TeamUpgrade.ARMOR then
            v8(p6)
        elseif p5 == TeamUpgrade.TEAM_GENERATOR then
            v11(p6)
        elseif p5 == TeamUpgrade.DIAMOND_GENERATOR then
            v14(p6)
        elseif p5 == TeamUpgrade.BREAK_SPEED then
            v17(p6)
        elseif p5 == TeamUpgrade.SURVIVAL_BED_UPGRADE then
            v24(p6)
        elseif p5 == TeamUpgrade.SURVIVAL_PLUNDER_UPGRADE then
            v27(p6)
        end
    end

    local function setBedTeamUpgrade(p7, p8) -- line: 188
        -- upvalues: v19 (copy), v21 (copy), BedTeamUpgrade (copy)
        if p7 == BedTeamUpgrade.BED_ALARM then
            v19(p8)
        elseif p7 == BedTeamUpgrade.BED_SHIELD then
            v21(p8)
        end
    end

    useEffect(function() -- line: 200
        -- upvalues: setUpgradeTier (copy), setBedTeamUpgrade (copy), v28 (copy), RuntimeLib (copy), Flamework (copy), DeviceUtil (copy), Players (copy), default (copy)
        local v36 = true

        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character
        end

        if LocalPlayer then
            local Position = Players.LocalPlayer.Character:GetPivot().Position

            RuntimeLib.Promise.defer(function() -- line: 212
                -- upvalues: v36 (ref), Position (copy), Flamework (copy), Players (copy)
                while true do
                    local v37 = task.wait(0.2)

                    if v37 ~= 0 and v37 == v37 then
                        v37 = v37 and v36
                    end

                    local Character, v38

                    if v37 == 0 then
                        v38 = true
                    elseif v37 == v37 and v37 then
                        Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character = Character:GetPivot().Position
                        end

                        v38 = false
                    else
                        v38 = true
                    end

                    if v38 then
                        break
                    end

                    if ((if Character == nil then Vector3.new() else Character) - Position).Magnitude > 6 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TeamUpgradeApp")
                    end
                end
            end)
        end

        local connection = default.Client:Get("TeamUpgradePurchased"):Connect(function(p9, p10) -- line: 237
            -- upvalues: setUpgradeTier (copy), v28 (copy)
            if v28 ~= p9 then
                return
            end

            for v39, v40 in p10 do
                setUpgradeTier(v39, v40)
            end
        end)
        local connection2 = default.Client:Get("BedTeamUpgradeChanged"):Connect(function(p11, p12) -- line: 249
            -- upvalues: setBedTeamUpgrade (copy), v28 (copy)
            if v28 ~= p11 then
                return
            end

            for v41, v42 in p12 do
                setBedTeamUpgrade(v41, v42)
            end
        end)

        return function() -- line: 260
            -- upvalues: v36 (ref), connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            v36 = false
        end
    end, {})

    local t2 = {
        DisplayOrder = 20
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = "TeamUpgradeApp"
        })
    }
    local v43 = #t3
    local t4 = {}
    local _ = #t4
    local t5 = {
        Modal = true,
        Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.9 or 0.75, DeviceUtil.isSmallScreen() and 0.75 or 0.75),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.03 or 0.05),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t6 = {
        CurrencyWrapper = src.createElement(Empty, {
            Size = UDim2.fromScale(0.33, 0.08),
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0, 0)
        }, {
            src.createElement(TeamUpgradeCurrencyCount, {
                ObservedInventory = p1.ObservedInventory,
                Currency = TeamUpgradeUtil.TEAM_UPGRADE_RESOURCE,
                IsHomeBase = p1.IsHomeBase,
                FrameProps = {
                    Size = UDim2.fromScale(1, 1)
                },
                ListProps = {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left
                }
            })
        })
    }
    local _ = #t6
    local t7 = {
        Size = UDim2.fromScale(1, 0.925),
        Position = UDim2.fromScale(0, 0.1)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.015, 0)
        })
    }
    local _ = #t8

    local function v44(p13, p14) -- line: 317
        -- upvalues: p1 (copy), getUpgradeTier (copy), KnitClient (copy), v1 (copy), src (copy), TeamUpgrade (copy), TeamUpgradeCard (copy)
        return src.createElement(TeamUpgradeCard, {
            FrameProps = {
                Size = UDim2.new(1 / #v1.values(TeamUpgrade) - (#v1.values(TeamUpgrade) - 1) * 0.015 / #v1.values(TeamUpgrade), 0, 1, 0),
                LayoutOrder = p14
            },
            ObservedInventory = p1.ObservedInventory,
            TeamUpgrade = p13,
            CurrentTier = getUpgradeTier(p13),
            Selected = function(p15) -- Selected | line: 326
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.TeamUpgradeController:requestPurchaseTeamUpgrade(p15)
            end,
            IsHomeBase = p1.IsHomeBase,
            GamepadShouldAutoSelect = p14 == 0
        })
    end

    local v45 = table.create(#v29)

    for v46, v47 in v29 do
        v45[v46] = v44(v47, v46 - 1, v29)
    end

    local t9 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.79),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            HorizontalFlex = "Fill",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.015, 0)
        })
    }
    local v48 = #t10

    for v49, v50 in v45 do
        t10[v48 + v49] = v50
    end

    t8.TieredUpgradesWrapper = src.createElement("Frame", t9, t10)

    local v51 = not v35

    if v51 then
        local function v52(p16, p17) -- line: 363
            -- upvalues: p1 (copy), v18 (copy), v20 (copy), KnitClient (copy), v1 (copy), src (copy), BedTeamUpgrade (copy), BedTeamUpgradeCard (copy)
            local createElement = src.createElement
            local t11 = {
                FrameProps = {
                    Size = UDim2.new(1 / (#v1.values(BedTeamUpgrade) + 1), 0, 1, 0),
                    LayoutOrder = p17
                },
                ObservedInventory = p1.ObservedInventory,
                BedTeamUpgrade = p16
            }
            local v53 = if p16 == BedTeamUpgrade.BED_ALARM then v18 elseif p16 == BedTeamUpgrade.BED_SHIELD then v20 else nil

            t11.Purchased = v53 == true

            function t11.AttemptPurchase(p18) -- line: 372
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.BedTeamUpgradeController:requestPurchaseBedTeamUpgrade(p18)
            end

            t11.IsHomeBase = p1.IsHomeBase
            t11.BedStatus = p1.BedStatus

            return createElement(BedTeamUpgradeCard, t11)
        end

        v51 = table.create(#t1)

        for v54, v55 in t1 do
            v51[v54] = v52(v55, v54 - 1, t1)
        end
    end

    local t12 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 0.21),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            HorizontalFlex = "Fill",
            Padding = UDim.new(0.015, 0)
        })
    }
    local v56 = #t13

    if v51 then
        for v57, v58 in v51 do
            t13[v56 + v57] = v58
        end
    end

    t8.BedUpgradesWrapper = src.createElement("Frame", t12, t13)
    t6.UpgradesContainer = src.createElement(Empty, t7, t8)
    t4.TeamUpgradeAppContainer = src.createElement(EmptyButton, t5, t6)
    t3[v43 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createFragment({
        TeamUpgradeApp = src.createElement("ScreenGui", t2, t3)
    })
end

local v59 = src2.new(src)(v2)

return {
    TeamUpgradeApp = src3.connect(function(p19, p20) -- line: 419
        local t14 = {}

        for v60, v61 in p20 do
            t14[v60] = v61
        end

        t14.TeamUpgradesPurchased = p19.Bedwars.myTeamUpgrades
        t14.BedTeamUpgradesPurchased = p19.Bedwars.myBedTeamUpgrades
        t14.QueueType = p19.Game.queueType
        t14.ObservedInventory = p19.Inventory.observedInventory
        t14.BedStatus = p19.Bedwars.teamBedStatus[p20.TeamId]

        return t14
    end)(v59)
}
