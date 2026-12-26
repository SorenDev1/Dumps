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
local MatchDraftBanBox = RuntimeLib.import(script, script.Parent, "match-draft-ban-box").MatchDraftBanBox
local MatchDraftBanIcon = RuntimeLib.import(script, script.Parent, "match-draft-ban-icon").MatchDraftBanIcon
local MatchDraftPlayerRow = RuntimeLib.import(script, script.Parent, "match-draft-player-row").MatchDraftPlayerRow
local spaceEvenly

local function v3(p1, p2) -- line: 40
    -- upvalues: Flamework (copy), AudioCategory (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TimedProgressBar (copy), v1 (copy), OutCubic (copy), Maid (copy), make (copy), src (copy), Players (copy), TweenService (copy), Workspace (copy), default (copy), KitShopItemList (copy), CircleCountdown (copy), getMatchDraftSettings (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), default2 (copy), GameSound (copy), Theme (copy), MatchDraftBanBox (copy), MatchDraftBanIcon (copy), MatchDraftPlayerRow (copy), spaceEvenly (ref)
    local useEffect, useState, useMemo = p2.useEffect, p2.useState, p2.useValue

    useMemo = p2.useMemo

    local myTeam = p1.store.Game.myTeam
    local v4

    for v5, v6 in p1.store.Game.teams do
        local id = v5 - 1

        if v6.id ~= (if myTeam == nil then myTeam else myTeam.id) == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    if not (myTeam and v4) then
        return src.createFragment()
    end

    local v7, v8 = useState(nil)
    local v9, v10 = useState({})
    local v11, v12 = useState({})
    local v13, v14 = useState({})
    local LOADING, LOADING2 = useState("LOADING")
    local v15, v16 = useState(Workspace:GetServerTimeNow())
    local v17 = src.createRef()
    local v18 = src.createRef()
    local v19 = src.createRef()
    local v20 = src.createRef()
    local t1 = {}

    local function v21() -- line: 79
        -- upvalues: p1 (copy), myTeam (copy), v4 (ref), v14 (copy), v18 (copy), v19 (copy), t1 (copy), Maid (copy), make (copy), TweenService (copy), getMatchDraftSettings (copy), BedwarsImageId (copy), MatchDraftPhase (copy)
        local v22 = v18:getValue()

        if not v22 then
            return nil
        end

        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v23 = sharedData == MatchDraftPhase.BANNING_TRANSITION
        local v24 = Maid.new()
        local v26 = TweenService:Create(v22, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, v23 and 1.2 or 0)
        })

        v26:Play()
        v24:GiveTask(function() -- line: 94
            -- upvalues: v26 (copy)
            v26:Cancel()
            v26:Destroy()
        end)

        if v23 then
            local n1 = 0

            for _, v27 in t1 do
                local kit, imageLabelRef, containerRef = v27.kit, v27.imageLabelRef, v27.containerRef
                local v28 = imageLabelRef:getValue()
                local v29 = containerRef:getValue()
                local v30 = v19:getValue()

                if v28 and v29 then
                    local v31 = 1 / #t1
                    local v32 = n1 * v31

                    task.delay(v32, function() -- line: 115
                        -- upvalues: v24 (copy), kit (copy), v28 (copy), v29 (copy), v30 (copy), v31 (copy), v32 (copy), p1 (copy), myTeam (copy), make (copy), TweenService (copy), BedwarsImageId (copy)
                        local v33 = TweenService:Create(v28, TweenInfo.new(v31), {
                            ImageTransparency = 0,
                            BackgroundTransparency = 0.3,
                            Position = UDim2.fromScale(0.5, 0)
                        })

                        v33:Play()
                        v24:GiveTask(function() -- line: 122
                            -- upvalues: v33 (copy)
                            v33:Cancel()
                            v33:Destroy()
                        end)

                        local sharedData = p1.store.Draft.sharedData

                        if sharedData ~= nil then
                            sharedData = sharedData.kitBans[myTeam.id]

                            if sharedData ~= nil then
                                sharedData = table.find(sharedData, kit) ~= nil
                            end
                        end

                        if not sharedData then
                            v24:GiveTask(task.delay(1 - v32 + 1, function() -- line: 136
                                -- upvalues: v24 (copy), v28 (copy), v31 (copy), TweenService (copy)
                                local v34 = TweenService:Create(v28, TweenInfo.new(v31), {
                                    ImageTransparency = 1,
                                    BackgroundTransparency = 1,
                                    Position = UDim2.fromScale(0.5, 0.5)
                                })

                                v34:Play()
                                v24:GiveTask(function() -- line: 143
                                    -- upvalues: v34 (copy)
                                    v34:Cancel()
                                    v34:Destroy()
                                end)
                            end))

                            return
                        end

                        local v35 = make("ImageLabel", {
                            BorderSizePixel = 0,
                            ImageTransparency = 1,
                            BackgroundTransparency = 1,
                            Parent = v28,
                            Image = BedwarsImageId.BLOCK_ICON,
                            ScaleType = Enum.ScaleType.Crop,
                            Size = UDim2.fromScale(2, 2),
                            SizeConstraint = Enum.SizeConstraint.RelativeYY,
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.fromScale(1, 1)
                        })
                        local v36 = if v30 then make("ImageLabel", {
                            BorderSizePixel = 0,
                            ImageTransparency = 1,
                            BackgroundTransparency = 1,
                            Parent = v30,
                            Image = BedwarsImageId.BLOCK_ICON,
                            ScaleType = Enum.ScaleType.Crop,
                            Size = UDim2.fromScale(2, 2),
                            SizeConstraint = Enum.SizeConstraint.RelativeYY,
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.fromScale(1, 1)
                        }) else nil

                        v24:GiveTask(task.delay(1 - v32 + 1, function() -- line: 176
                            -- upvalues: v35 (copy), v36 (copy), v24 (copy), v28 (copy), v29 (copy), v30 (copy), TweenService (copy)
                            local v38 = TweenService:Create(v28, TweenInfo.new(1), {
                                BackgroundColor3 = Color3.fromRGB(159, 49, 49)
                            })

                            v38:Play()
                            v24:GiveTask(function() -- line: 181
                                -- upvalues: v38 (copy)
                                v38:Cancel()
                                v38:Destroy()
                            end)

                            local v39 = TweenService:Create(v29, TweenInfo.new(1), {
                                Position = UDim2.fromScale(0, 0)
                            })

                            v39:Play()
                            v24:GiveTask(function() -- line: 189
                                -- upvalues: v39 (copy)
                                v39:Cancel()
                                v39:Destroy()
                            end)

                            local v40 = TweenService:Create(v35, TweenInfo.new(0.5), {
                                ImageTransparency = 0,
                                Size = UDim2.fromScale(0.5, 0.5)
                            })

                            v40:Play()
                            v24:GiveTask(function() -- line: 198
                                -- upvalues: v40 (copy)
                                v40:Cancel()
                                v40:Destroy()
                            end)

                            if v30 then
                                local v41 = TweenService:Create(v30, TweenInfo.new(1), {
                                    ImageTransparency = 0,
                                    BackgroundTransparency = 0,
                                    BackgroundColor3 = Color3.fromRGB(159, 49, 49)
                                })

                                v41:Play()
                                v24:GiveTask(function() -- line: 209
                                    -- upvalues: v41 (copy)
                                    v41:Cancel()
                                    v41:Destroy()
                                end)
                            end

                            if not v36 then
                                return
                            end

                            local v42 = TweenService:Create(v36, TweenInfo.new(0.5), {
                                ImageTransparency = 0,
                                Size = UDim2.fromScale(0.5, 0.5)
                            })

                            v42:Play()
                            v24:GiveTask(function() -- line: 220
                                -- upvalues: v42 (copy)
                                v42:Cancel()
                                v42:Destroy()
                            end)
                        end))
                        v24:GiveTask(task.delay(1 - v32 + 3, function() -- line: 226
                            -- upvalues: v35 (copy), v36 (copy), v24 (copy), v28 (copy), v30 (copy), TweenService (copy)
                            local v44 = TweenService:Create(v28, TweenInfo.new(1), {
                                ImageTransparency = 1,
                                BackgroundTransparency = 1,
                                Position = UDim2.fromScale(0.5, -0.5)
                            })

                            v44:Play()
                            v24:GiveTask(function() -- line: 233
                                -- upvalues: v44 (copy)
                                v44:Cancel()
                                v44:Destroy()
                            end)

                            local v45 = TweenService:Create(v35, TweenInfo.new(1), {
                                ImageTransparency = 1
                            })

                            v45:Play()
                            v24:GiveTask(function() -- line: 241
                                -- upvalues: v45 (copy)
                                v45:Cancel()
                                v45:Destroy()
                            end)

                            if v30 then
                                local v46 = TweenService:Create(v30, TweenInfo.new(1), {
                                    ImageTransparency = 1,
                                    BackgroundTransparency = 1,
                                    Position = UDim2.fromScale(0.5, -1.5)
                                })

                                v46:Play()
                                v24:GiveTask(function() -- line: 252
                                    -- upvalues: v46 (copy)
                                    v46:Cancel()
                                    v46:Destroy()
                                end)
                            end

                            if not v36 then
                                return
                            end

                            local v47 = TweenService:Create(v36, TweenInfo.new(1), {
                                ImageTransparency = 1
                            })

                            v47:Play()
                            v24:GiveTask(function() -- line: 262
                                -- upvalues: v47 (copy)
                                v47:Cancel()
                                v47:Destroy()
                            end)
                        end))
                    end)
                    n1 += 1
                end
            end

            local t3 = {}
            local t4 = {
                myTeam.id,
                v4.id
            }

            local function v48(p3) -- line: 274
                -- upvalues: t3 (copy), p1 (copy)
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.kitBans[p3] ~= nil
                end

                local t5 = {}

                if sharedData then
                    local v49 = #t5
                    local v50 = p1.store.Draft.sharedData.kitBans[p3]

                    table.move(v50, 1, #v50, v49 + 1, t5)
                end

                t3[p3] = t5
            end

            for v51, v52 in t4 do
                v48(v52, v51 - 1, t4)
            end

            v24:GiveTask(task.delay(getMatchDraftSettings(p1.store.Game.queueType).banningTransitionTimeSeconds - 1, function() -- line: 300
                -- upvalues: t3 (copy), v14 (copy)
                v14(t3)
            end))
        end

        return function() -- line: 304
            -- upvalues: v24 (copy)
            v24:Destroy()
        end
    end

    local sharedData = p1.store.Draft.sharedData

    if sharedData ~= nil then
        sharedData = sharedData.matchDraftPhase
    end

    useEffect(v21, { sharedData })
    useEffect(function() -- line: 313
        -- upvalues: p1 (copy), v8 (copy), v9 (copy), v10 (copy), DeviceUtil (copy), v1 (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
        table.clear(v9)

        local v54 = v1.entries(p1.store.Draft.teamData.kitSelection)

        local function v55(p4) -- line: 316
            -- upvalues: p1 (copy), v8 (copy), v9 (copy), v10 (copy), DeviceUtil (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
            local v56 = p4[1]
            local v57 = p4[2]

            v9[tonumber(v56)] = v57
            v10(v9)

            local v59 = not DeviceUtil.isHoarceKat() and tonumber(v56) == Players.LocalPlayer.UserId and v57.selectorOption == MatchDraftSelectorOption.HOVER

            if v59 then
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                v59 = sharedData == MatchDraftPhase.KIT_SELECT
            end

            if v59 then
                v8(v57.kit)
            end
        end

        for v60, v61 in v54 do
            v55(v61, v60 - 1, v54)
        end
    end, { p1.store.Draft.teamData.kitSelection })
    useEffect(function() -- line: 338
        -- upvalues: p1 (copy), v11 (copy), v12 (copy), v1 (copy)
        table.clear(v11)

        for v62, v63 in (v1.entries(p1.store.Draft.teamData.votedKitBans)) do
            local _ = v62 - 1
            local v64 = v63[1]
            local v65 = v63[2]

            v11[tonumber(v64)] = v65
            v12(v11)
        end
    end, { p1.store.Draft.teamData.votedKitBans })

    sharedData = function() -- line: 352
        -- upvalues: p1 (copy), v8 (copy), v16 (copy), v17 (copy), AudioManager (copy), OutCubic (copy), Workspace (copy), default (copy), MatchDraftPhase (copy), GameSound (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData ~= MatchDraftPhase.KIT_SELECT then
            v8(nil)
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
            v16(Workspace:GetServerTimeNow())
        end

        local v67 = v17:getValue()

        if v67 then
            default(0.2, OutCubic, function(p5) -- line: 379
                -- upvalues: v67 (copy)
                v67.Position = p5
            end, UDim2.fromScale(0.5, -0.4), UDim2.fromScale(0.5, 0))
        end
    end

    v21 = p1.store.Draft.sharedData

    if v21 ~= nil then
        v21 = v21.matchDraftPhaseEndTime
    end

    useEffect(sharedData, { v21 })

    sharedData = function() -- line: 389
        -- upvalues: p1 (copy), LOADING2 (copy), Maid (copy), getMatchDraftSettings (copy), MatchDraftPhase (copy)
        local v68 = Maid.new()

        local function v69(p6) -- line: 391
            -- upvalues: p1 (copy)
            local completedPhases = p1.store.Draft.sharedData.completedPhases
            local t6 = {}
            local n2 = 0

            for v70, v71 in completedPhases do
                local _ = v70 - 1

                if v71 == p6 == true then
                    n2 += 1
                    t6[n2] = v71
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
            local v72 = v69(MatchDraftPhase.BANNING)

            LOADING2("BAN A KIT" .. (if banningRounds > 1 then "\n(" .. tostring(v72) .. "/" .. tostring(banningRounds) .. ")" else ""))
        elseif sharedData == MatchDraftPhase.BANNING_TRANSITION then
            local v74 = v69(MatchDraftPhase.BANNING_TRANSITION)

            LOADING2("BANNING A KIT" .. (if banningRounds > 1 then "\n(" .. tostring(v74) .. "/" .. tostring(banningRounds) .. ")" else ""))
        elseif sharedData == MatchDraftPhase.KIT_SELECT then
            LOADING2("SELECT YOUR KIT")
        elseif sharedData == MatchDraftPhase.KIT_SELECT_POST then
            LOADING2("STARTING MATCH...")
        elseif sharedData == MatchDraftPhase.START_MATCH then
            LOADING2("STARTING")
        elseif sharedData == MatchDraftPhase.LOADING then
            local v76 = true

            v68:GiveTask(task.spawn(function() -- line: 438
                -- upvalues: v76 (ref), LOADING2 (copy)
                local n3 = 0

                while v76 do
                    if n3 > 3 then
                        n3 = 0
                    end

                    LOADING2("WAITING FOR PLAYERS\n" .. string.rep(".", n3))
                    n3 += 1
                    task.wait(0.5)
                end
            end))
            v68:GiveTask(function() -- line: 450
                -- upvalues: v76 (ref)
                v76 = false
            end)
        else
            LOADING2("LOADING")
        end

        return function() -- line: 458
            -- upvalues: v68 (copy)
            v68:DoCleaning()
        end
    end

    v21 = p1.store.Draft.sharedData

    if v21 ~= nil then
        v21 = v21.matchDraftPhase
    end

    useEffect(sharedData, { v21 })

    local function v77(p7, p8) -- line: 467
        -- upvalues: p1 (copy), v8 (copy), Flamework (copy), DeviceUtil (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), default2 (copy)
        local v78 = if p8 == nil then MatchDraftSelectorOption.HOVER else p8

        if p7 then
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.BANNING then
                if DeviceUtil.isHoarceKat() then
                    v8(p7)

                    return true
                end

                local v79 = default2.Client:Get("BanKit"):CallServer(p7, v78)

                if if v79 == nil then v79 else v79.success then
                    v8(p7)

                    return true
                end

                local v80 = if v79 == nil then v79 else v79.message

                if v80 ~= "" and v80 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = v79.message
                    })
                end
            elseif sharedData == MatchDraftPhase.KIT_SELECT then
                if DeviceUtil.isHoarceKat() then
                    v8(p7)

                    return true
                end

                local v81 = default2.Client:Get("SelectKit"):CallServer(p7, v78)

                if if v81 == nil then v81 else v81.success then
                    v8(p7)

                    return true
                end

                local v82 = if v81 == nil then v81 else v81.message

                if v82 ~= "" and v82 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = v81.message
                    })
                end
            end
        end

        return false
    end

    v21 = function() -- line: 534
        -- upvalues: v7 (copy), v77 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), MatchDraftSelectorOption (copy), GameSound (copy)
        if not v7 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "No Kit Selected"
            })

            return nil
        end

        AudioManager:playAudio(GameSound.SHIELD_CHARGE_START, {
            volumeMultiplier = 0.75,
            category = AudioCategory.UI
        })
        v77(v7, MatchDraftSelectorOption.SELECT)
    end

    local v87 = (function() -- line: 547
        -- upvalues: p1 (copy), v9 (copy), v11 (copy), DeviceUtil (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), Theme (copy)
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
                local v83 = v11[Players.LocalPlayer.UserId]

                if v83 ~= nil then
                    v83 = v83.selectorOption
                end

                t7.backgroundColor = if v83 == MatchDraftSelectorOption.SELECT then Theme.mcDarkGray else Theme.mcRed
            end

            if DeviceUtil.isHoarceKat() then
                t7.disabled = false
            else
                local v84 = v11[Players.LocalPlayer.UserId]

                if v84 ~= nil then
                    v84 = v84.selectorOption
                end

                t7.disabled = v84 == MatchDraftSelectorOption.SELECT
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
                local v85 = v11[Players.LocalPlayer.UserId]

                if v85 ~= nil then
                    v85 = v85.selectorOption
                end

                t8.backgroundColor = if v85 == MatchDraftSelectorOption.SELECT then Theme.mcDarkGray else Theme.backgroundSuccess
            end

            if DeviceUtil.isHoarceKat() then
                t8.disabled = false
            else
                local v86 = v9[Players.LocalPlayer.UserId]

                if v86 ~= nil then
                    v86 = v86.selectorOption
                end

                t8.disabled = v86 == MatchDraftSelectorOption.SELECT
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

    local function v88(p9) -- line: 646
        -- upvalues: p1 (copy), v4 (ref), v9 (copy), v11 (copy), DeviceUtil (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        if sharedData == MatchDraftPhase.BANNING then
            local v89 = v11[p9]

            if (if v89 == nil then v89 else v89.kit) and v89.selectorOption == MatchDraftSelectorOption.SELECT then
                return "VOTED " .. BedwarsKitMeta[v89.kit].name
            end

            local v90 = not DeviceUtil.isHoarceKat()

            if v90 then
                local v91 = p1.store.Draft.enemyTeamData[v4.id]

                if v91 ~= nil then
                    v91 = v91.playersVoted
                end

                v90 = v91[tostring(p9)] ~= nil
            end

            if v90 then
                return ""
            end

            return "VOTING..."
        end

        local sharedData2 = p1.store.Draft.sharedData

        if sharedData2 ~= nil then
            sharedData2 = sharedData2.matchDraftPhase
        end

        if sharedData2 == MatchDraftPhase.KIT_SELECT then
            local v92 = v9[p9]

            if (if v92 == nil then v92 else v92.kit) and v92.selectorOption == MatchDraftSelectorOption.SELECT then
                return getBedwarsKitMeta(v92.kit).name
            end

            local v93 = p1.store.Draft.enemyTeamData[v4.id]

            if v93 ~= nil then
                v93 = v93.playersVoted
            end

            if v93[tostring(p9)] == nil then
                return "SELECTING KIT..."
            end
        end

        return ""
    end

    local function v94(p10) -- line: 719
        -- upvalues: v11 (copy)
        local n4 = 0

        for _, v95 in v11 do
            if v95.kit == p10 then
                n4 += 1
            end
        end

        if next(v11) == nil then
            return 0
        end

        local n5 = 0

        for _ in v11 do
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
    local v96 = #t10

    v96 = {
        Size = UDim2.fromScale(1, 0.25),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0)
    }

    local t11 = {}
    local v97 = #t11

    local function v98() -- line: 755
        -- upvalues: p1 (copy), v15 (copy), Empty (copy), TimedProgressBar (copy), src (copy), CircleCountdown (copy), GameSound (copy)
        local _math = math
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhaseEndTime
        end

        if sharedData == nil then
            sharedData = 0
        end

        local v99 = _math.max(sharedData, 0)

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
                        StartTime = v15,
                        EndTime = v99,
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
                    EndTime = v99,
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
                        StartTime = v15,
                        EndTime = v99,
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

    local sharedData2 = p1.store.Draft.sharedData

    if sharedData2 ~= nil then
        sharedData2 = sharedData2.matchDraftPhaseEndTime
    end

    local v100 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local v101 = {
        PhaseTitleContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0),
            [src.Ref] = v17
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

    v101[#v101 + 1] = useMemo(v98, { sharedData2, v15 })
    t11[v97 + 1] = src.createElement(Empty, v100, v101)
    v101 = {
        Size = UDim2.fromScale(0.25, 1),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    v100 = {}
    sharedData2 = #v100
    sharedData2 = {
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(1, 0.8),
        AnchorPoint = Vector2.new(1, 1)
    }
    v98 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 30)
        })
    }
    LOADING = #v98
    useMemo = {
        Size = UDim2.fromScale(0.25, 1)
    }

    local t12

    if v13[myTeam.id] ~= nil and v13[myTeam.id][1] then
        t12 = {
            Kit = v13[myTeam.id][1]
        }
        t12.LockedIn = true
    end

    useMemo.BanData = t12
    v98[LOADING + 1] = src.createElement(MatchDraftBanBox, useMemo)

    local v102 = {
        Size = UDim2.fromScale(0.25, 1)
    }
    local t13

    if v13[myTeam.id] ~= nil and v13[myTeam.id][2] then
        t13 = {
            Kit = v13[myTeam.id][2]
        }
        t13.LockedIn = true
    end

    v102.BanData = t13
    v98[LOADING + 2] = src.createElement(MatchDraftBanBox, v102)
    v100.Team1Bans = src.createElement(Empty, sharedData2, v98)
    t11[v97 + 2] = src.createElement(Empty, v101, v100)

    local v103 = {
        Size = UDim2.fromScale(0.25, 1),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(1, 0.5)
    }
    local v104 = {}

    v102 = #v104
    v102 = {
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(1, 0.8),
        AnchorPoint = Vector2.new(1, 1)
    }
    v101 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 30)
        })
    }
    v100 = #v101
    sharedData2 = {
        Size = UDim2.fromScale(0.25, 1)
    }
    v98 = {}

    if v13[v4.id] ~= nil then
        v98.Kit = v13[v4.id][1]
    else
        v98.Kit = nil
    end

    v98.LockedIn = true
    sharedData2.BanData = v98
    v101[v100 + 1] = src.createElement(MatchDraftBanBox, sharedData2)

    local t14 = {
        Size = UDim2.fromScale(0.25, 1)
    }

    sharedData2 = {}

    if v13[v4.id] ~= nil then
        sharedData2.Kit = v13[v4.id][2]
    else
        sharedData2.Kit = nil
    end

    sharedData2.LockedIn = true
    t14.BanData = sharedData2
    v101[v100 + 2] = src.createElement(MatchDraftBanBox, t14)
    v104.Team2Bans = src.createElement(Empty, v102, v101)
    t11[v97 + 3] = src.createElement(Empty, v103, v104)
    t10.HeaderContainer = src.createElement(Empty, v96, t11)

    local t15 = {
        Size = UDim2.fromScale(1, 0.75),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.25)
    }

    t14 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0.04, 0),
            PaddingLeft = UDim.new(0.04, 0),
            PaddingRight = UDim.new(0.04, 0)
        })
    }
    v103 = #t14
    v104 = if myTeam ~= nil then myTeam.members else myTeam

    local v105 = v1.values(v104)

    v103 = function(p11) -- line: 1018
        -- upvalues: p1 (copy), myTeam (copy), v9 (copy), v11 (copy), v88 (copy), v94 (copy), DeviceUtil (copy), src (copy), Players (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftPlayerRow (copy)
        local v106 = v11[p11.userId]

        if v106 ~= nil then
            v106 = v106.kit
        end

        local v107 = not not (DeviceUtil.isHoarceKat() or p11.userId == Players.LocalPlayer.UserId)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v108

        if sharedData == MatchDraftPhase.BANNING then
            if DeviceUtil.isHoarceKat() then
                v108 = false
            else
                local v109 = v11[p11.userId]

                if v109 ~= nil then
                    v109 = v109.selectorOption
                end

                v108 = v109 == MatchDraftSelectorOption.SELECT
            end
        else
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.KIT_SELECT then
                if DeviceUtil.isHoarceKat() then
                    v108 = false
                else
                    local v110 = p1.store.Draft.teamData.kitSelection[tostring(p11.userId)]

                    if v110 ~= nil then
                        v110 = v110.selectorOption
                    end

                    v108 = v110 == MatchDraftSelectorOption.SELECT
                end
            else
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                v108 = sharedData == MatchDraftPhase.BANNING_TRANSITION
            end
        end

        local sharedData2 = p1.store.Draft.sharedData

        if sharedData2 ~= nil then
            sharedData2 = sharedData2.matchDraftPhase
        end

        local t16 = {}

        t16.HideBanBox = sharedData2 ~= MatchDraftPhase.BANNING

        local t17 = {
            Player = p11
        }
        local v111 = v9[p11.userId]

        t17.Kit = if v111 ~= nil then v111.kit else v111

        local v112 = v9[p11.userId]

        if v112 ~= nil then
            v112 = v112.selectorOption
        end

        t17.KitLockedIn = v112 == MatchDraftSelectorOption.SELECT
        t17.ActionText = v88(p11.userId)
        t17.TeamColor = if myTeam ~= nil then myTeam.color else myTeam
        t16.CardData = t17
        t16.BanData = {
            Kit = v106,
            Probability = if v106 then v94(v106) else 0,
            LockedIn = v108
        }
        t16.LayoutOrder = v107 and 0 or 1
        t16.HighlightConfig = {
            Color = if v108 then Color3.fromRGB(128, 255, 133) elseif v107 then Color3.fromRGB(255, 217, 128) else nil,
            DisableAnimation = v108
        }

        return src.createElement(MatchDraftPlayerRow, t16)
    end

    local v115 = table.create(#v105)

    for v116, v117 in v105 do
        v115[v116] = v103(v117, v116 - 1, v105)
    end

    v103 = {
        Size = UDim2.fromScale(0.22, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0)
    }
    v102 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    v101 = #v102

    for v118, v119 in v115 do
        v102[v101 + v118] = v119
    end

    t14.Team1Column = src.createElement(Empty, v103, v102)
    v104 = if v4 ~= nil then v4.members else v4
    v105 = v1.values(v104)

    v103 = function(p12) -- line: 1145
        -- upvalues: p1 (copy), v4 (ref), v9 (copy), v88 (copy), DeviceUtil (copy), src (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftPlayerRow (copy)
        local sharedData = p1.store.Draft.sharedData

        if sharedData ~= nil then
            sharedData = sharedData.matchDraftPhase
        end

        local v120

        if sharedData == MatchDraftPhase.BANNING then
            if DeviceUtil.isHoarceKat() then
                v120 = false
            else
                local v121 = p1.store.Draft.enemyTeamData[v4.id]

                if v121 ~= nil then
                    v121 = v121.playersVoted
                end

                v120 = v121[tostring(p12.userId)] ~= nil

                if v120 == nil then
                    v120 = false
                end
            end
        else
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.KIT_SELECT then
                if DeviceUtil.isHoarceKat() then
                    v120 = false
                else
                    local v122 = p1.store.Draft.enemyTeamData[v4.id]

                    if v122 ~= nil then
                        v122 = v122.kitSelection
                    end

                    v120 = v122[tostring(p12.userId)] ~= nil

                    if v120 == nil then
                        v120 = false
                    end
                end
            else
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                v120 = sharedData == MatchDraftPhase.BANNING_TRANSITION
            end
        end

        local t20 = {
            HideBanBox = true
        }
        local t21 = {
            Player = p12
        }
        local v123 = p1.store.Draft.enemyTeamData[v4.id]

        if v123 ~= nil then
            v123 = v123.kitSelection
        end

        local v124

        if v123 ~= nil then
            local v125 = p1.store.Draft.enemyTeamData[v4.id]

            if v125 ~= nil then
                v125 = v125.kitSelection
            end

            v124 = v125[tostring(p12.userId)]

            if v124 ~= nil then
                v124 = v124.kit
            end
        end

        t21.Kit = v124

        local v126 = v9[p12.userId]

        if v126 ~= nil then
            v126 = v126.selectorOption
        end

        t21.KitLockedIn = v126 == MatchDraftSelectorOption.SELECT
        t21.ActionText = v88(p12.userId)

        local v127 = v4

        t21.TeamColor = if v4 ~= nil then v4.color else v127
        t20.CardData = t21
        t20.HighlightConfig = {
            Mode = "RIGHT",
            Color = if v120 then Color3.fromRGB(128, 255, 133) else nil,
            DisableAnimation = v120
        }

        return src.createElement(MatchDraftPlayerRow, t20)
    end

    local v114 = #v105

    v115 = table.create(v114)

    for v128, v129 in v105 do
        v115[v128] = v103(v129, v128 - 1, v105)
    end

    v103 = {
        Size = UDim2.fromScale(0.22, 1),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0)
    }
    v102 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.02, 0)
        })
    }
    v101 = #v102

    for v130, v131 in v115 do
        v102[v101 + v130] = v131
    end

    t14.Team2Column = src.createElement(Empty, v103, v102)
    v103 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        [src.Ref] = v18
    }
    v104 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.01, 0)
        })
    }
    v102 = #v104
    v101 = {
        SelectionMode = "SELECTION_ONLY",
        Size = UDim2.fromScale(1, 0.9),
        store = p1.store,
        SelectedKit = v7,
        SetSelectedKit = v77
    }
    v100 = p1.store.Draft.sharedData

    if v100 ~= nil then
        v100 = v100.matchDraftPhase
    end

    v101.ShowAllKits = v100 == MatchDraftPhase.BANNING
    v100 = p1.store.Draft.sharedData

    if v100 ~= nil then
        v100 = v100.matchDraftPhase
    end

    v101.ExcludeNonShopKits = v100 == MatchDraftPhase.BANNING
    v105 = v1.values(v13)

    sharedData2 = function(p13, p14) -- line: 1316
        for v132, v133 in p14 do
            local _ = v132 - 1

            table.insert(p13, v133)
        end

        return p13
    end

    local v134 = {}

    for i = 1, #v105 do
        v134 = sharedData2(v134, v105[i], i - 1, v105)
    end

    v101.BannedKits = v134
    v104[v102 + 1] = src.createElement(KitShopItemList, v101)
    v104[v102 + 2] = src.createElement(ButtonComponent, {
        TextScaled = true,
        Size = UDim2.fromScale(0.4, 0.1),
        Text = string.upper(v87.text),
        BackgroundColor3 = v87.backgroundColor,
        OnClick = v21,
        Disabled = v87.disabled
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.15, 0)
        })
    })
    t14.KitSelection = src.createElement(Empty, v103, v104)
    v103 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }

    local t23 = {}

    v102 = #t23
    v101 = p1.store.Draft.teamData

    if v101 ~= nil then
        v101 = v101.votedKitBans
    end

    if v101 then
        v105 = v1.values(p1.store.Draft.teamData.votedKitBans)

        sharedData2 = function(p15, p16) -- line: 1364
            -- upvalues: p1 (copy), t1 (copy), src (copy), MatchDraftBanIcon (copy), spaceEvenly (ref)
            local v135 = src.createRef()
            local v136 = src.createRef()

            table.insert(t1, {
                kit = p15.kit,
                imageLabelRef = v135,
                containerRef = v136
            })

            local t25 = {
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0)
            }
            local _UDim2 = UDim2
            local n6 = 0

            for _ in p1.store.Draft.teamData.votedKitBans do
                n6 += 1
            end

            t25.Position = _UDim2.fromScale(spaceEvenly(n6)[p16 + 1], 0)
            t25.Kit = p15.kit
            t25[src.Ref] = v136
            t25.imageLabelRef = v135

            return src.createElement(MatchDraftBanIcon, t25)
        end

        v114 = #v105
        v101 = table.create(v114)

        for v137, v138 in v105 do
            v101[v137] = sharedData2(v138, v137 - 1, v105)
        end
    end

    v97 = {
        Size = UDim2.fromScale(0.8, 0.25),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }

    local t26 = {}

    v96 = #t26

    for v139, v140 in v101 do
        t26[v96 + v139] = v140
    end

    v96 = #t26
    v100 = p1.store.Draft.sharedData

    if v100 ~= nil then
        v100 = v100.kitBans[v4.id]
    end

    if v100 then
        v100 = {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(1, 1)
        }
        v100.Kit = p1.store.Draft.sharedData.kitBans[v4.id][#p1.store.Draft.sharedData.kitBans[v4.id] - 1 + 1]
        v100[src.Ref] = v20
        v100.imageLabelRef = v19
        v100 = src.createElement(MatchDraftBanIcon, v100)
    end

    if v100 then
        t26[v96 + 1] = v100
    end

    t23[v102 + 1] = src.createElement(Empty, v97, t26)
    t14.KitSelectionOverlay = src.createElement(Empty, v103, t23)
    t10.BodyContainer = src.createElement(Empty, t15, t14)

    return src.createElement(Empty, t9, t10)
end

function spaceEvenly(p17) -- line: 1440
    if p17 <= 0 then
        return {}
    end

    if p17 == 1 then
        return { 0.5 }
    end

    local v141 = 1 / (p17 - 1)
    local t27 = {}
    local n7 = 0
    local v142 = false

    while true do
        if v142 then
            n7 += 1
        else
            v142 = true
        end

        if n7 < p17 then
            table.insert(t27, n7 * v141)
            continue
        end

        break
    end

    return t27
end

return {
    MatchDraftTwoTeamsPage = src2.new(src)(v3)
}
