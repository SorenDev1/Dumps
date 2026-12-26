-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ButtonComponent, ColorUtil, DeviceUtil = out.AudioCategory, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty, Padding, AudioManager, TimedProgressBar = out.Empty, out.Padding, out.AudioManager, out.TimedProgressBar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local OutCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutCubic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KitShopItemList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "lobby-kit-shop", "kit-shop-item-list").KitShopItemList
local CircleCountdown = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown").CircleCountdown
local getMatchDraftSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "draft", "match-draft-config").getMatchDraftSettings
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta")
local BedwarsKitMeta, getBedwarsKitMeta = v2.BedwarsKitMeta, v2.getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchDraftPhase = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-phase").MatchDraftPhase
local MatchDraftSelectorOption = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-selector-options").MatchDraftSelectorOption
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MatchDraftBanIcon = RuntimeLib.import(script, script.Parent, "match-draft-ban-icon").MatchDraftBanIcon
local MatchDraftPlayerRow = RuntimeLib.import(script, script.Parent, "match-draft-player-row").MatchDraftPlayerRow
local MatchDraftTeamCardRow = RuntimeLib.import(script, script.Parent, "match-draft-team-card-row").MatchDraftTeamCardRow
local spaceEvenly

local function v3(p1, p2) -- line: 40
    -- upvalues: Flamework (copy), AudioCategory (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TimedProgressBar (copy), v1 (copy), OutCubic (copy), Maid (copy), make (copy), src (copy), Players (copy), TweenService (copy), Workspace (copy), default (copy), KitShopItemList (copy), CircleCountdown (copy), getMatchDraftSettings (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), default2 (copy), GameSound (copy), Theme (copy), MatchDraftBanIcon (copy), MatchDraftPlayerRow (copy), MatchDraftTeamCardRow (copy), spaceEvenly (ref)
    local useEffect, useState, _, useMemo = p2.useEffect, p2.useState, p2.useValue, p2.useMemo
    local myTeam = p1.store.Game.myTeam

    if not myTeam then
        return src.createFragment()
    end

    local v4, v5 = useState(nil)
    local v6, v7 = useState({})
    local v8, v9 = useState({})
    local v10, v11 = useState({})
    local LOADING, LOADING2 = useState("LOADING")
    local v12, v13 = useState(Workspace:GetServerTimeNow())
    local v14 = src.createRef()
    local v15 = src.createRef()
    local t1 = {}

    local function v16() -- line: 58
        -- upvalues: p1 (copy), myTeam (copy), v11 (copy), v15 (copy), t1 (copy), v1 (copy), Maid (copy), make (copy), TweenService (copy), getMatchDraftSettings (copy), BedwarsImageId (copy), MatchDraftPhase (copy)
        local v17 = v15:getValue()

        if not v17 then
            return nil
        end

        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v18 = sharedData == MatchDraftPhase.BANNING_TRANSITION
        local v19 = Maid.new()
        local v21 = TweenService:Create(v17, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, v18 and 1.2 or 0)
        })

        v21:Play()
        v19:GiveTask(function() -- line: 73
            -- upvalues: v21 (copy)
            v21:Cancel()
            v21:Destroy()
        end)

        if v18 then
            local n1 = 0

            for _, v22 in t1 do
                local kit, imageLabelRef, containerRef = v22.kit, v22.imageLabelRef, v22.containerRef
                local v23 = imageLabelRef:getValue()
                local v24 = containerRef:getValue()

                if v23 and v24 then
                    local v25 = 1 / #t1
                    local v26 = n1 * v25

                    task.delay(v26, function() -- line: 93
                        -- upvalues: v19 (copy), kit (copy), v23 (copy), v24 (copy), v25 (copy), v26 (copy), p1 (copy), myTeam (copy), make (copy), TweenService (copy), BedwarsImageId (copy)
                        local v27 = TweenService:Create(v23, TweenInfo.new(v25), {
                            ImageTransparency = 0,
                            BackgroundTransparency = 0.3,
                            Position = UDim2.fromScale(0.5, 0)
                        })

                        v27:Play()
                        v19:GiveTask(function() -- line: 100
                            -- upvalues: v27 (copy)
                            v27:Cancel()
                            v27:Destroy()
                        end)

                        local sharedData = p1.store.Draft.sharedData

                        if sharedData ~= nil then
                            sharedData = sharedData.kitBans[myTeam.id]

                            if sharedData ~= nil then
                                sharedData = table.find(sharedData, kit) ~= nil
                            end
                        end

                        if not sharedData then
                            v19:GiveTask(task.delay(1 - v26 + 1, function() -- line: 114
                                -- upvalues: v19 (copy), v23 (copy), v25 (copy), TweenService (copy)
                                local v28 = TweenService:Create(v23, TweenInfo.new(v25), {
                                    ImageTransparency = 1,
                                    BackgroundTransparency = 1,
                                    Position = UDim2.fromScale(0.5, 0.5)
                                })

                                v28:Play()
                                v19:GiveTask(function() -- line: 121
                                    -- upvalues: v28 (copy)
                                    v28:Cancel()
                                    v28:Destroy()
                                end)
                            end))

                            return
                        end

                        local v29 = make("ImageLabel", {
                            BorderSizePixel = 0,
                            ImageTransparency = 1,
                            BackgroundTransparency = 1,
                            Parent = v23,
                            Image = BedwarsImageId.BLOCK_ICON,
                            ScaleType = Enum.ScaleType.Crop,
                            Size = UDim2.fromScale(2, 2),
                            SizeConstraint = Enum.SizeConstraint.RelativeYY,
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.fromScale(1, 1)
                        })

                        v19:GiveTask(task.delay(1 - v26 + 1, function() -- line: 139
                            -- upvalues: v29 (copy), v19 (copy), v23 (copy), v24 (copy), TweenService (copy)
                            local v31 = TweenService:Create(v23, TweenInfo.new(1), {
                                BackgroundColor3 = Color3.fromRGB(159, 49, 49)
                            })

                            v31:Play()
                            v19:GiveTask(function() -- line: 144
                                -- upvalues: v31 (copy)
                                v31:Cancel()
                                v31:Destroy()
                            end)

                            local v32 = TweenService:Create(v24, TweenInfo.new(1), {
                                Position = UDim2.fromScale(0, 0)
                            })

                            v32:Play()
                            v19:GiveTask(function() -- line: 152
                                -- upvalues: v32 (copy)
                                v32:Cancel()
                                v32:Destroy()
                            end)

                            local v33 = TweenService:Create(v29, TweenInfo.new(0.5), {
                                ImageTransparency = 0,
                                Size = UDim2.fromScale(0.5, 0.5)
                            })

                            v33:Play()
                            v19:GiveTask(function() -- line: 161
                                -- upvalues: v33 (copy)
                                v33:Cancel()
                                v33:Destroy()
                            end)
                        end))
                        v19:GiveTask(task.delay(1 - v26 + 3, function() -- line: 166
                            -- upvalues: v29 (copy), v19 (copy), v23 (copy), TweenService (copy)
                            local v35 = TweenService:Create(v23, TweenInfo.new(1), {
                                ImageTransparency = 1,
                                BackgroundTransparency = 1,
                                Position = UDim2.fromScale(0.5, -0.5)
                            })

                            v35:Play()
                            v19:GiveTask(function() -- line: 173
                                -- upvalues: v35 (copy)
                                v35:Cancel()
                                v35:Destroy()
                            end)

                            local v36 = TweenService:Create(v29, TweenInfo.new(1), {
                                ImageTransparency = 1
                            })

                            v36:Play()
                            v19:GiveTask(function() -- line: 181
                                -- upvalues: v36 (copy)
                                v36:Cancel()
                                v36:Destroy()
                            end)
                        end))
                    end)
                    n1 += 1
                end
            end

            local t3 = {}
            local t4 = {
                myTeam.id
            }
            local v37 = #t4
            local v38 = v1.keys(p1.store.Draft.enemyTeamData)

            table.move(v38, 1, #v38, v37 + 1, t4)

            local function v39(p3) -- line: 196
                -- upvalues: t3 (copy), p1 (copy)
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.kitBans[p3] ~= nil
                end

                local t5 = {}

                if sharedData then
                    local v40 = #t5
                    local v41 = p1.store.Draft.sharedData.kitBans[p3]

                    table.move(v41, 1, #v41, v40 + 1, t5)
                end

                t3[p3] = t5
            end

            for v42, v43 in t4 do
                v39(v43, v42 - 1, t4)
            end

            v19:GiveTask(task.delay(getMatchDraftSettings(p1.store.Game.queueType).banningTransitionTimeSeconds - 1, function() -- line: 222
                -- upvalues: t3 (copy), v11 (copy)
                v11(t3)
            end))
        end

        return function() -- line: 226
            -- upvalues: v19 (copy)
            v19:Destroy()
        end
    end

    local sharedData = p1.store.Draft.sharedData

    if sharedData ~= nil then
        sharedData = sharedData.matchDraftPhase
    end

    useEffect(v16, { sharedData })
    useEffect(function() -- line: 235
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), DeviceUtil (copy), v1 (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
        table.clear(v6)

        local v45 = v1.entries(p1.store.Draft.teamData.kitSelection)

        local function v46(p4) -- line: 238
            -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), DeviceUtil (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
            local v47 = p4[1]
            local v48 = p4[2]

            v6[tonumber(v47)] = v48
            v7(v6)

            local v50 = not DeviceUtil.isHoarceKat() and tonumber(v47) == Players.LocalPlayer.UserId and v48.selectorOption == MatchDraftSelectorOption.HOVER

            if v50 then
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                v50 = sharedData == MatchDraftPhase.KIT_SELECT
            end

            if v50 then
                v5(v48.kit)
            end
        end

        for v51, v52 in v45 do
            v46(v52, v51 - 1, v45)
        end
    end, { p1.store.Draft.teamData.kitSelection })
    useEffect(function() -- line: 260
        -- upvalues: p1 (copy), v8 (copy), v9 (copy), v1 (copy)
        table.clear(v8)

        for v53, v54 in (v1.entries(p1.store.Draft.teamData.votedKitBans)) do
            local _ = v53 - 1
            local v55 = v54[1]
            local v56 = v54[2]

            v8[tonumber(v55)] = v56
            v9(v8)
        end
    end, { p1.store.Draft.teamData.votedKitBans })

    local function v58() -- line: 274
        -- upvalues: p1 (copy), v5 (copy), v13 (copy), v14 (copy), AudioManager (copy), OutCubic (copy), Workspace (copy), default (copy), MatchDraftPhase (copy), GameSound (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData ~= MatchDraftPhase.KIT_SELECT then
            v5(nil)
        end

        local sharedData2 = p1.store.Draft.sharedData

        if sharedData2 ~= nil then
            local _ = sharedData2.matchDraftPhase
        end

        AudioManager:playAudio(GameSound.SKULL_DROP_SKULL_DEPOSIT_04)

        local sharedData3 = p1.store.Draft.sharedData

        if sharedData3 ~= nil then
            sharedData3 = sharedData3.matchDraftPhaseEndTime
        end

        if sharedData3 ~= 0 and sharedData3 == sharedData3 and sharedData3 then
            v13(Workspace:GetServerTimeNow())
        end

        local v59 = v14:getValue()

        if v59 then
            default(0.2, OutCubic, function(p5) -- line: 302
                -- upvalues: v59 (copy)
                v59.Position = p5
            end, UDim2.fromScale(0.5, -0.4), UDim2.fromScale(0.5, 0))
        end
    end

    local sharedData2 = p1.store.Draft.sharedData

    if sharedData2 ~= nil then
        sharedData2 = sharedData2.matchDraftPhaseEndTime
    end

    useEffect(v58, { sharedData2 })

    local function v60() -- line: 312
        -- upvalues: p1 (copy), LOADING2 (copy), Maid (copy), getMatchDraftSettings (copy), MatchDraftPhase (copy)
        local v61 = Maid.new()

        local function v62(p6) -- line: 314
            -- upvalues: p1 (copy)
            local completedPhases = p1.store.Draft.sharedData.completedPhases
            local t6 = {}
            local n2 = 0

            for v63, v64 in completedPhases do
                local _ = v63 - 1

                if v64 == p6 == true then
                    n2 += 1
                    t6[n2] = v64
                end
            end

            return #t6 + 1
        end

        local banningRounds = getMatchDraftSettings(p1.store.Game.queueType).banningRounds
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData == MatchDraftPhase.BANNING then
            local v65 = v62(MatchDraftPhase.BANNING)

            LOADING2("BAN A KIT" .. (if banningRounds > 1 then "\n(" .. tostring(v65) .. "/" .. tostring(banningRounds) .. ")" else ""))
        elseif sharedData == MatchDraftPhase.BANNING_TRANSITION then
            local v67 = v62(MatchDraftPhase.BANNING_TRANSITION)

            LOADING2("BANNING A KIT" .. (if banningRounds > 1 then "\n(" .. tostring(v67) .. "/" .. tostring(banningRounds) .. ")" else ""))
        elseif sharedData == MatchDraftPhase.KIT_SELECT then
            LOADING2("SELECT YOUR KIT")
        elseif sharedData == MatchDraftPhase.KIT_SELECT_POST then
            LOADING2("STARTING MATCH...")
        elseif sharedData == MatchDraftPhase.START_MATCH then
            LOADING2("STARTING")
        elseif sharedData == MatchDraftPhase.LOADING then
            local v69 = true

            v61:GiveTask(task.spawn(function() -- line: 361
                -- upvalues: v69 (ref), LOADING2 (copy)
                local n3 = 0

                while v69 do
                    if n3 > 3 then
                        n3 = 0
                    end

                    LOADING2("WAITING FOR PLAYERS\n" .. string.rep(".", n3))
                    n3 += 1
                    task.wait(0.5)
                end
            end))
            v61:GiveTask(function() -- line: 373
                -- upvalues: v69 (ref)
                v69 = false
            end)
        else
            LOADING2("LOADING")
        end

        return function() -- line: 381
            -- upvalues: v61 (copy)
            v61:DoCleaning()
        end
    end

    local sharedData3 = p1.store.Draft.sharedData

    if sharedData3 ~= nil then
        sharedData3 = sharedData3.matchDraftPhase
    end

    useEffect(v60, { sharedData3 })

    local function v70(p7, p8) -- line: 390
        -- upvalues: p1 (copy), v5 (copy), Flamework (copy), DeviceUtil (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), default2 (copy)
        local v71 = if p8 == nil then MatchDraftSelectorOption.HOVER else p8

        if p7 then
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.BANNING then
                if DeviceUtil.isHoarceKat() then
                    v5(p7)

                    return true
                end

                local v72 = default2.Client:Get("BanKit"):CallServer(p7, v71)

                if if v72 == nil then v72 else v72.success then
                    v5(p7)

                    return true
                end

                local v73 = if v72 == nil then v72 else v72.message

                if v73 ~= "" and v73 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = v72.message
                    })
                end
            elseif sharedData == MatchDraftPhase.KIT_SELECT then
                if DeviceUtil.isHoarceKat() then
                    v5(p7)

                    return true
                end

                local v74 = default2.Client:Get("SelectKit"):CallServer(p7, v71)

                if if v74 == nil then v74 else v74.success then
                    v5(p7)

                    return true
                end

                local v75 = if v74 == nil then v74 else v74.message

                if v75 ~= "" and v75 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = v74.message
                    })
                end
            end
        end

        return false
    end

    local function v76() -- line: 457
        -- upvalues: v4 (copy), v70 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), MatchDraftSelectorOption (copy), GameSound (copy)
        if not v4 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "No Kit Selected"
            })

            return nil
        end

        AudioManager:playAudio(GameSound.SHIELD_CHARGE_START, {
            volumeMultiplier = 0.75,
            category = AudioCategory.UI
        })
        v70(v4, MatchDraftSelectorOption.SELECT)
    end

    local v82 = (function() -- line: 470
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), DeviceUtil (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), Theme (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData == MatchDraftPhase.BANNING then
            local t7 = {
                text = "Ban"
            }

            if DeviceUtil.isHoarceKat() then
                t7.backgroundColor = Theme.mcRed
            else
                local v78 = v8[Players.LocalPlayer.UserId]

                if v78 ~= nil then
                    v78 = v78.selectorOption
                end

                t7.backgroundColor = if v78 == MatchDraftSelectorOption.SELECT then Theme.mcDarkGray else Theme.mcRed
            end

            if DeviceUtil.isHoarceKat() then
                t7.disabled = false
            else
                local v79 = v8[Players.LocalPlayer.UserId]

                if v79 ~= nil then
                    v79 = v79.selectorOption
                end

                t7.disabled = v79 == MatchDraftSelectorOption.SELECT
            end

            return t7
        end

        if sharedData == MatchDraftPhase.KIT_SELECT then
            local t8 = {
                text = "SELECT KIT"
            }

            if DeviceUtil.isHoarceKat() then
                t8.backgroundColor = Theme.backgroundSuccess
            else
                local v80 = v8[Players.LocalPlayer.UserId]

                if v80 ~= nil then
                    v80 = v80.selectorOption
                end

                t8.backgroundColor = if v80 == MatchDraftSelectorOption.SELECT then Theme.mcDarkGray else Theme.backgroundSuccess
            end

            if DeviceUtil.isHoarceKat() then
                t8.disabled = false
            else
                local v81 = v6[Players.LocalPlayer.UserId]

                if v81 ~= nil then
                    v81 = v81.selectorOption
                end

                t8.disabled = v81 == MatchDraftSelectorOption.SELECT
            end

            return t8
        end

        if sharedData == MatchDraftPhase.KIT_SELECT_POST or sharedData == MatchDraftPhase.START_MATCH then
            return {
                text = "SELECTED",
                disabled = true,
                backgroundColor = Theme.Gray
            }
        end

        if sharedData == MatchDraftPhase.LOADING then
        end

        return {
            text = "SELECT",
            disabled = true,
            backgroundColor = Theme.Gray
        }
    end)()

    local function v83(p9) -- line: 569
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData == MatchDraftPhase.BANNING then
            local v84 = v8[p9]

            if (if v84 == nil then v84 else v84.kit) and v84.selectorOption == MatchDraftSelectorOption.SELECT then
                return "VOTED " .. BedwarsKitMeta[v84.kit].name
            end
        else
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.KIT_SELECT then
                local v85 = v6[p9]

                if (if v85 == nil then v85 else v85.kit) and v85.selectorOption == MatchDraftSelectorOption.SELECT then
                    return getBedwarsKitMeta(v85.kit).name
                end
            end
        end

        return ""
    end

    local function v86(p10) -- line: 617
        -- upvalues: v8 (copy)
        local n4 = 0

        for _, v87 in v8 do
            if v87.kit == p10 then
                n4 += 1
            end
        end

        if next(v8) == nil then
            return 0
        end

        local n5 = 0

        for _ in v8 do
            n5 += 1
        end

        return n4 / n5
    end

    local t9 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t10 = {}
    local _ = #t10
    local t11 = {
        Size = UDim2.fromScale(1, 0.25),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0)
    }
    local t12 = {}
    local v88 = #t12

    local function v89() -- line: 653
        -- upvalues: p1 (copy), v12 (copy), Empty (copy), TimedProgressBar (copy), src (copy), CircleCountdown (copy), GameSound (copy)
        local _math = math
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhaseEndTime
        end

        if sharedData == nil then
            sharedData = 0
        end

        local v90 = _math.max(sharedData, 0)

        return src.createFragment({
            CountdownSection = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.68)
            }, {
                src.createElement(Empty, {
                    Size = UDim2.new(0.45, 0, 0.15, 0),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5)
                }, {
                    src.createElement("UIPadding", {
                        PaddingRight = UDim.new(0.1, 0),
                        PaddingLeft = UDim.new(0.1, 0)
                    }),
                    src.createElement(TimedProgressBar, {
                        Rotation = 180,
                        Size = UDim2.fromScale(1, 1),
                        StartTime = v12,
                        EndTime = v90,
                        BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                        ProgressBarConfig = {
                            GradientRotation = 180,
                            Flip = true,
                            BarGradient = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                            })
                        }
                    })
                }),
                src.createElement(CircleCountdown, {
                    OnlyPlaySoundLastNSec = 10,
                    EndTime = v90,
                    FrameProps = {
                        ZIndex = 3,
                        Size = UDim2.fromScale(0.2, 0.9),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5)
                    },
                    PlayCustomSoundAtTime = {
                        timeLeftSec = 3,
                        sound = GameSound.LTM_GOAL_MOVING_SOUND
                    }
                }),
                src.createElement(Empty, {
                    Size = UDim2.new(0.45, 0, 0.15, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.fromScale(1, 0.5)
                }, {
                    src.createElement("UIPadding", {
                        PaddingRight = UDim.new(0.1, 0),
                        PaddingLeft = UDim.new(0.1, 0)
                    }),
                    src.createElement(TimedProgressBar, {
                        Size = UDim2.fromScale(1, 1),
                        StartTime = v12,
                        EndTime = v90,
                        BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                        ProgressBarConfig = {
                            GradientRotation = 180,
                            Flip = true,
                            BarGradient = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                            })
                        }
                    })
                })
            })
        })
    end

    local sharedData4 = p1.store.Draft.sharedData

    if sharedData4 ~= nil then
        sharedData4 = sharedData4.matchDraftPhaseEndTime
    end

    local t13 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t14 = {
        PhaseTitleContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0),
            [src.Ref] = v14
        }, {
            src.createElement("TextLabel", {
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextStrokeTransparency = 1,
                TextWrapped = true,
                TextScaled = true,
                Text = LOADING,
                Size = UDim2.fromScale(0.3, 0.7),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = ColorUtil.WHITE
            })
        })
    }

    t14[#t14 + 1] = useMemo(v89, { sharedData4, v12 })
    t12[v88 + 1] = src.createElement(Empty, t13, t14)
    t10.HeaderContainer = src.createElement(Empty, t11, t12)

    local t15 = {
        Size = UDim2.fromScale(1, 0.75),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.25)
    }
    local t16 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0.04, 0),
            PaddingLeft = UDim.new(0.04, 0),
            PaddingRight = UDim.new(0.04, 0)
        })
    }
    local _ = #t16
    local v91 = if myTeam == nil then myTeam else myTeam.members
    local v92 = v1.values(v91)

    local function v93(p11) -- line: 788
        -- upvalues: p1 (copy), myTeam (copy), v6 (copy), v8 (copy), v83 (copy), v86 (copy), DeviceUtil (copy), src (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftPlayerRow (copy)
        local v94 = v8[p11.userId]

        if v94 ~= nil then
            v94 = v94.kit
        end

        local v95 = not not (DeviceUtil.isHoarceKat() or p11.userId == Players.LocalPlayer.UserId)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v96

        if sharedData == MatchDraftPhase.BANNING then
            if DeviceUtil.isHoarceKat() then
                v96 = false
            else
                local v97 = v8[p11.userId]

                if v97 ~= nil then
                    v97 = v97.selectorOption
                end

                v96 = v97 == MatchDraftSelectorOption.SELECT
            end
        else
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.KIT_SELECT then
                if DeviceUtil.isHoarceKat() then
                    v96 = false
                else
                    local v98 = p1.store.Draft.teamData.kitSelection[tostring(p11.userId)]

                    if v98 ~= nil then
                        v98 = v98.selectorOption
                    end

                    v96 = v98 == MatchDraftSelectorOption.SELECT
                end
            else
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                v96 = sharedData == MatchDraftPhase.BANNING_TRANSITION
            end
        end

        local sharedData2 = p1.store.Draft.sharedData

        if sharedData2 ~= nil then
            sharedData2 = sharedData2.matchDraftPhase
        end

        local t17 = {}

        t17.HideBanBox = sharedData2 ~= MatchDraftPhase.BANNING

        local t18 = {
            Player = p11
        }
        local v99 = v6[p11.userId]

        t18.Kit = if v99 ~= nil then v99.kit else v99

        local v100 = v6[p11.userId]

        if v100 ~= nil then
            v100 = v100.selectorOption
        end

        t18.KitLockedIn = v100 == MatchDraftSelectorOption.SELECT
        t18.ActionText = v83(p11.userId)
        t18.TeamColor = if myTeam ~= nil then myTeam.color else myTeam
        t17.CardData = t18
        t17.BanData = {
            Kit = v94,
            Probability = if v94 then v86(v94) else 0,
            LockedIn = v96
        }
        t17.LayoutOrder = v95 and 0 or 1
        t17.HighlightConfig = {
            Color = if v96 then Color3.fromRGB(128, 255, 133) elseif v95 then Color3.fromRGB(255, 217, 128) else nil,
            DisableAnimation = v96
        }

        return src.createElement(MatchDraftPlayerRow, t17)
    end

    local v103 = table.create(#v92)

    for v104, v105 in v92 do
        v103[v104] = v93(v105, v104 - 1, v92)
    end

    local t21 = {
        Size = UDim2.fromScale(0.22, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v106 = #t22

    for v107, v108 in v103 do
        t22[v106 + v107] = v108
    end

    t16.Team1Column = src.createElement(Empty, t21, t22)

    local teams = p1.store.Game.teams

    local function v109(p12, p13) -- line: 910
        return {
            team = p12,
            index = p13
        }
    end

    local v111 = table.create(#teams)

    for v112, v113 in teams do
        v111[v112] = {
            team = v113,
            index = v112 - 1
        }
    end

    local function v114(p14, p15) -- line: 922
        -- upvalues: myTeam (copy)
        local v115 = p14.team.id == myTeam.id

        if v115 == (p15.team.id == myTeam.id) then
            return p14.index < p15.index
        end

        return v115
    end

    table.sort(v111, v114)

    local function v116(p16) -- line: 931
        -- upvalues: p1 (copy), myTeam (copy), v1 (copy), src (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftTeamCardRow (copy)
        local team = p16.team
        local v117 = team.id == myTeam.id
        local Draft = p1.store.Draft
        local sharedData = Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v118 = sharedData ~= MatchDraftPhase.BANNING

        if v118 then
            local sharedData = Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            v118 = sharedData ~= MatchDraftPhase.KIT_SELECT
        end

        local sharedData2 = Draft.sharedData

        if sharedData2 ~= nil then
            sharedData2 = sharedData2.matchDraftPhase
        end

        local v119 = false

        if v117 then
            local myTeam = p1.store.Game.myTeam

            if myTeam ~= nil then
                local members = myTeam.members

                myTeam = 0

                for _ in members do
                    myTeam += 1
                end
            end

            if myTeam == nil then
                myTeam = 0
            end

            if sharedData2 == MatchDraftPhase.BANNING then
                local v120 = v1.values(Draft.teamData.votedKitBans)

                local function v121(p17) -- line: 972
                    -- upvalues: MatchDraftSelectorOption (copy)
                    return p17.selectorOption == MatchDraftSelectorOption.SELECT
                end

                local v122 = true

                for v123, v124 in v120 do
                    local _ = v123 - 1

                    if v124.selectorOption ~= MatchDraftSelectorOption.SELECT then
                        v122 = false
                        break
                    end
                end

                v119 = v122 and #v1.values(Draft.teamData.votedKitBans) == myTeam
            elseif sharedData2 == MatchDraftPhase.KIT_SELECT then
                local v125 = v1.values(Draft.teamData.kitSelection)

                local function v126(p18) -- line: 991
                    -- upvalues: MatchDraftSelectorOption (copy)
                    return p18.selectorOption == MatchDraftSelectorOption.SELECT
                end

                local v127 = true

                for v128, v129 in v125 do
                    local _ = v128 - 1

                    if v129.selectorOption ~= MatchDraftSelectorOption.SELECT then
                        v127 = false
                        break
                    end
                end

                v119 = v127 and #v1.values(Draft.teamData.kitSelection) == myTeam
            end
        else
            local v130 = Draft.enemyTeamData[team.id]
            local v131

            for v132, v133 in p1.store.Game.teams do
                local _ = v132 - 1

                if v133.id == team.id == true then
                    v131 = v133
                    break
                end

                v131 = nil
            end

            if v131 ~= nil then
                local members = v131.members

                v131 = 0

                for _ in members do
                    v131 += 1
                end
            end

            if sharedData2 == MatchDraftPhase.BANNING then
                if v130 ~= nil then
                    local playersVoted = v130.playersVoted

                    v130 = 0

                    for _ in playersVoted do
                        v130 += 1
                    end
                end

                local v134

                for v135, v136 in p1.store.Game.teams do
                    local _ = v135 - 1

                    if v136.id == team.id == true then
                        v134 = v136
                        break
                    end

                    v134 = nil
                end

                if v134 ~= nil then
                    local members = v134.members

                    v134 = 0

                    for _ in members do
                        v134 += 1
                    end
                end

                v119 = v130 == v134
            elseif sharedData2 == MatchDraftPhase.KIT_SELECT then
                if v130 ~= nil then
                    local kitSelection = v130.kitSelection

                    v130 = 0

                    for _ in kitSelection do
                        v130 += 1
                    end
                end

                v119 = v130 == v131
            end
        end

        return src.createElement(MatchDraftTeamCardRow, {
            HighlightConfig = {
                Color = if v119 or v118 then Color3.fromRGB(128, 255, 133) else nil,
                DisableAnimation = v119 or v118
            },
            Size = UDim2.fromScale(1, 0.18),
            CardData = {
                store = p1.store,
                Team = team,
                IsTeamLockedIn = v119 or v118
            }
        })
    end

    local v138 = table.create(#v111)

    for v139, v140 in v111 do
        v138[v139] = v116(v140, v139 - 1, v111)
    end

    local t25 = {
        Size = UDim2.fromScale(0.22, 1),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0)
    }
    local t26 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v141 = #t26

    for v142, v143 in v138 do
        t26[v141 + v142] = v143
    end

    t16.TeamsColumn = src.createElement(Empty, t25, t26)

    local t27 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        [src.Ref] = v15
    }
    local t28 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.01, 0)
        })
    }
    local v144 = #t28
    local t29 = {
        SelectionMode = "SELECTION_ONLY",
        Size = UDim2.fromScale(1, 0.9),
        store = p1.store,
        SelectedKit = v4,
        SetSelectedKit = v70
    }
    local sharedData5 = p1.store.Draft.sharedData

    if sharedData5 ~= nil then
        sharedData5 = sharedData5.matchDraftPhase
    end

    t29.ShowAllKits = sharedData5 == MatchDraftPhase.BANNING

    local sharedData6 = p1.store.Draft.sharedData

    if sharedData6 ~= nil then
        sharedData6 = sharedData6.matchDraftPhase
    end

    t29.ExcludeNonShopKits = sharedData6 == MatchDraftPhase.BANNING

    local v145 = v1.values(v10)

    local function v146(p19, p20) -- line: 1157
        for v147, v148 in p20 do
            local _ = v147 - 1

            table.insert(p19, v148)
        end

        return p19
    end

    local v149 = {}

    for i = 1, #v145 do
        v149 = v146(v149, v145[i], i - 1, v145)
    end

    t29.BannedKits = v149
    t28[v144 + 1] = src.createElement(KitShopItemList, t29)
    t28[v144 + 2] = src.createElement(ButtonComponent, {
        TextScaled = true,
        Size = UDim2.fromScale(0.4, 0.1),
        Text = string.upper(v82.text),
        BackgroundColor3 = v82.backgroundColor,
        OnClick = v76,
        Disabled = v82.disabled
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.15, 0)
        })
    })
    t16.KitSelection = src.createElement(Empty, t27, t28)

    local t30 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t31 = {}
    local v150 = #t31
    local teamData = p1.store.Draft.teamData

    if teamData ~= nil then
        teamData = teamData.votedKitBans
    end

    if teamData then
        local v151 = v1.values(p1.store.Draft.teamData.votedKitBans)

        local function v152(p21, p22) -- line: 1205
            -- upvalues: p1 (copy), t1 (copy), src (copy), MatchDraftBanIcon (copy), spaceEvenly (ref)
            local v153 = src.createRef()
            local v154 = src.createRef()

            table.insert(t1, {
                kit = p21.kit,
                imageLabelRef = v153,
                containerRef = v154
            })

            local t33 = {
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0)
            }
            local _UDim2 = UDim2
            local n6 = 0

            for _ in p1.store.Draft.teamData.votedKitBans do
                n6 += 1
            end

            t33.Position = _UDim2.fromScale(spaceEvenly(n6)[p22 + 1], 0)
            t33.Kit = p21.kit
            t33[src.Ref] = v154
            t33.imageLabelRef = v153

            return src.createElement(MatchDraftBanIcon, t33)
        end

        teamData = table.create(#v151)

        for v156, v157 in v151 do
            teamData[v156] = v152(v157, v156 - 1, v151)
        end
    end

    local t34 = {
        Size = UDim2.fromScale(0.8, 0.25),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t35 = {}
    local v158 = #t35

    for v159, v160 in teamData do
        t35[v158 + v159] = v160
    end

    t31[v150 + 1] = src.createElement(Empty, t34, t35)
    t16.KitSelectionOverlay = src.createElement(Empty, t30, t31)
    t10.BodyContainer = src.createElement(Empty, t15, t16)

    return src.createElement(Empty, t9, t10)
end

function spaceEvenly(p23) -- line: 1254
    if p23 <= 0 then
        return {}
    end

    if p23 == 1 then
        return { 0.5 }
    end

    local v161 = 1 / (p23 - 1)
    local t36 = {}
    local n7 = 0
    local v162 = false

    while true do
        if v162 then
            n7 += 1
        else
            v162 = true
        end

        if n7 < p23 then
            table.insert(t36, n7 * v161)
            continue
        end

        break
    end

    return t36
end

return {
    MatchDraftMultiTeamPage = src2.new(src)(v3)
}
