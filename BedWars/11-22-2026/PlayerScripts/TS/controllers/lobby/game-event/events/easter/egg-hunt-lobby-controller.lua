-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local StoreProvider = src2.StoreProvider
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EggHuntBoardBase = RuntimeLib.import(script, script.Parent, "ui", "egg-hunt-board-base").EggHuntBoardBase
local EggHuntBoardCore = RuntimeLib.import(script, script.Parent, "ui", "egg-hunt-board-core").EggHuntBoardCore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "EggHuntLobbyController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 33
    -- upvalues: v1 (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.eventType = p2
    p1.eggMeta = p3
    p1.milestoneMeta = p4
    p1.milestoneRewardMeta = p5
    p1.eggFolder = p6
    p1.Name = "EggHuntLobbyController"

    local v3 = v1.entries(p3)

    local function v4(p7, p8) -- line: 42
        local _ = p7[1]
        local v5 = p7[2]
        local _ = p8[1]
        local v6 = p8[2]

        return v5.order < v6.order
    end

    table.sort(v3, v4)
    p1.easterEggs = v3
end

function self.KnitStart(p9) -- line: 52
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), KnitController (copy), EventMeta (copy), default (copy), EggHuntBoardCore (copy)
    KnitController.KnitStart(p9)

    if not EventMeta[p9.eventType].active then
        return nil
    end

    default.Client:GetNamespace("Event"):Get("MissionClaimed"):Connect(function(p10) -- line: 58
        -- upvalues: p9 (copy)
        local metaId = p10.mission.metaId
        local v7

        for v8, v9 in p9.easterEggs do
            local _ = v8 - 1
            local v10 = v9[1]
            local _ = v9[2]

            if v10 == metaId == true then
                v7 = v9
                break
            end

            v7 = nil
        end

        if not v7 then
            return nil
        end

        p9:displayEgg(metaId)
    end)
    WatchCollectionTag("EventProgressBoard", function(p11) -- line: 82
        -- upvalues: p9 (copy), EggHuntBoardCore (copy)
        p9.eventProgressBoardTree = p9:mountApp(EggHuntBoardCore, function(p12) -- line: 83
            -- upvalues: p9 (copy)
            local v11 = p12.Event.profileData.events[p9.eventType]
            local t3 = {
                milestoneMeta = p9.milestoneMeta,
                milestoneRewardsMeta = p9.milestoneRewardMeta
            }

            if v11 ~= nil then
                v11 = v11.claimedEggs

                if v11 ~= nil then
                    v11 = #v11
                end
            end

            t3.numEggsCollected = if v11 == nil then 0 else v11

            return t3
        end, {
            parent = p11
        })
    end)
    WatchCollectionTag("EasterEventEggStand", function(p13) -- line: 108
        p13.Position += Vector3.new(0, 1, 0)
        p13.CanCollide = false
        p13.Transparency = 1
    end)
    KnitClient.Controllers.EventController:waitForEventDataAsync(p9.eventType):andThen(function(_) -- line: 118
        -- upvalues: p9 (copy), WatchCollectionTag (copy)
        WatchCollectionTag("EasterEventEggStand", function(p15) -- line: 119
            -- upvalues: p9 (copy)
            local v12 = tonumber(p15.Name)

            if v12 == nil then
                v12 = -1
            end

            if v12 == -1 or #p9.easterEggs < v12 then
                return nil
            end

            local v13 = p9.easterEggs[v12 - 1 + 1][1]

            if p9:hasCollectedEgg(v13) then
                p9:displayEgg(v13, p15)
            end
        end)
    end)
end

function self.getEggModel(p16, p17) -- line: 141
    local eggFolder = p16.eggFolder

    if eggFolder ~= nil then
        eggFolder = eggFolder:FindFirstChild(p17)
    end

    return eggFolder
end

function self.hasCollectedEgg(p18, p19) -- line: 148
    -- upvalues: ClientStore (copy)
    local v14 = ClientStore:getState().Event.profileData.events[p18.eventType]

    if not v14 or v14.claimedEggs == nil then
        return false
    end

    local claimedEggs = v14.claimedEggs

    local function v15(p20) -- line: 157
        return p20.egg
    end

    local v16 = table.create(#claimedEggs)

    for v17, v18 in claimedEggs do
        local _ = v17 - 1

        v16[v17] = v18.egg
    end

    if v16 ~= nil then
        local v19

        for v20, v21 in v16 do
            local _ = v20 - 1

            if v21 == p19 == true then
                v19 = v21
                break
            end

            v19 = nil
        end

        v16 = v19
    end

    return v16 ~= nil
end

function self.displayEgg(p21, p22, p23) -- line: 184
    -- upvalues: scaleModel (copy), CollectionService (copy), ClientStore (copy)
    local _ = ClientStore:getState().Event.profileData.events[p21.eventType]
    local v22

    if p23 then
        v22 = p23
    else
        for v23, v24 in (CollectionService:GetTagged("EasterEventEggStand")) do
            local _ = v23 - 1
            local v25 = tonumber(v24.Name)

            if v25 == nil then
                v25 = -1
            end

            if (v25 ~= -1 and not (#p21.easterEggs < v25) and p22 == p21.easterEggs[v25 - 1 + 1][1]) == true then
                v22 = v24
                break
            end

            v22 = nil
        end
    end

    if not v22 then
        return
    end

    local v26 = p21:getEggModel(p22)

    if v26 ~= nil then
        v26 = v26:Clone()
    end

    if not v26 then
        return nil
    end

    scaleModel(v26, 0.13)

    local Descendants = v26:GetDescendants()

    local function v27(p24) -- line: 230
        if p24:IsA("BasePart") then
            p24.Anchored = true
        end
    end

    for v28, v29 in Descendants do
        local _ = v28 - 1

        if v29:IsA("BasePart") then
            v29.Anchored = true
        end
    end

    if v26.PrimaryPart then
        v26.PrimaryPart.PivotOffset = CFrame.new((Vector3.new(0, 0, 0)))
    end

    local v30 = p21:getEggShowcaseLoc(v22, v26)

    v26.Parent = v22.Parent
    v26:PivotTo(v30)

    return v26
end

function self.getEggShowcaseLoc(_, p26, p27) -- line: 248
    -- upvalues: Players (copy), Workspace (copy)
    local v31 = RaycastParams.new()

    v31.IgnoreWater = true
    v31.FilterType = Enum.RaycastFilterType.Blacklist

    local Players2 = Players:GetPlayers()

    local function v32(p28) -- line: 254
        return p28.Character
    end

    local t4 = {}
    local n1 = 0

    for v33, player in Players2 do
        local _ = v33 - 1
        local Character = player.Character

        if Character ~= nil then
            n1 += 1
            t4[n1] = Character
        end
    end

    local t5 = {
        p27
    }
    local v34 = #t5

    table.move(t4, 1, #t4, v34 + 1, t5)
    v31.FilterDescendantsInstances = t5

    local v35 = Workspace:Raycast(p26.Position, Vector3.new(-0, -20, -0, -0), v31)

    if not v35 or not p27.PrimaryPart then
        return p26.CFrame
    end

    local v37 = v35.Position + Vector3.new(0, p27.PrimaryPart.Size.Y * 0.5, 0)

    return CFrame.new(v37) * CFrame.Angles(0, math.rad(p26.Orientation.Y), 0)
end

function self.playEffect(_, p30, p31) -- line: 289
    -- upvalues: Maid (copy), Players (copy), RunService (copy), Workspace (copy)
    local v39 = p31
    local Character = p31

    if p31 == nil then
        Character = Players.LocalPlayer.Character
        v39 = Character
    end

    local v40 = Maid.new()
    local _CFrame = p30.CFrame
    local v41 = math.random() * 3.141592653589793 * 2
    local v44 = Vector3.new(math.cos(v41), 0, (math.sin(v41))) * 3

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()
    local t6 = {}

    t6[1] = PrimaryPartCFrame

    local _ = p30.CFrame - p30.Position
    local n2 = 0

    v40:GiveTask(RunService.Heartbeat:Connect(function(p32) -- line: 313
        -- upvalues: v39 (ref), p30 (copy), v40 (copy), _CFrame (copy), v44 (copy), t6 (copy), n2 (ref), Workspace (copy)
        local v45 = v39

        if v45 ~= nil then
            v45 = v45.PrimaryPart

            if v45 ~= nil then
                v45 = v45.CFrame
            end
        end

        if v45 then
            local v46 = p32 * 80
            local Magnitude = (t6[1].Position - v45.Position).Magnitude
            local v47 = v46 / Magnitude

            if Magnitude > 20 then
                v47 = (Magnitude - 20 + v46) / Magnitude
            end

            t6[1] = t6[1]:Lerp(v45, (math.clamp(v47, 0, 1)))

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                n2 += p32

                local n3 = 0
                local v48 = n2

                n3 += 0.14

                if v48 < n3 then
                    local v49 = (n2 - (n3 - 0.14)) / 0.14
                    local v51 = v45 + (v44 + Vector3.new(0, 8, 0))
                    local v52 = CFrame.new(v51.Position)
                    local Position = v51.Position
                    local LookVector = CFrame.new(Position, CurrentCamera.Position).LookVector
                    local v53 = Vector3.new(LookVector.X, 0, LookVector.Z)

                    if v53.Magnitude == 0 then
                        v53 = Vector3.new(1, 0, 0)
                    end

                    local Unit = v53.Unit

                    p30.CFrame = _CFrame:Lerp(v52 * CFrame.new(Vector3.new(0, 0, 0), Unit), (math.pow(v49, 0.4)))
                else
                    local v56 = n2

                    n3 += 0.12

                    if v56 < n3 then
                        local v57 = (n2 - (n3 - 0.12)) / 0.12
                        local v59 = v44 + Vector3.new(0, 6, 0)
                        local v60 = (v44 + Vector3.new(0, 8, 0)):Lerp(v59, (math.pow(v57, 0.25)))
                        local Position = t6[1].Position

                        p30.CFrame = CFrame.new(v60 + Position)
                    else
                        local v61 = n2

                        n3 += 0.08

                        if v61 < n3 then
                            local v62 = v44 + Vector3.new(0, 6, 0)
                            local Position = t6[1].Position

                            p30.CFrame = CFrame.new(v62 + Position)
                        else
                            local v63 = n2

                            n3 += 0.06

                            if not (v63 < n3) then
                                v40:DoCleaning()

                                return nil
                            end

                            local v64 = (n2 - (n3 - 0.06)) / 0.06
                            local v66 = v44 + Vector3.new(0, 3, 0)
                            local v67 = (v44 + Vector3.new(0, 6, 0)):Lerp(v66, v64)
                            local Position = t6[1].Position

                            p30.CFrame = CFrame.new(v67 + Position)
                            p30.Size = p30.Size:Lerp(Vector3.new(0, 0, 0), v64)
                        end
                    end
                end

                return
            end
        end

        v40:DoCleaning()

        return nil
    end))

    return v40
end

function self.mountApp(_, p34, p35, p36) -- line: 425
    -- upvalues: src (copy), src2 (copy), StoreProvider (copy), Players (copy), ClientStore (copy), EggHuntBoardBase (copy)
    local v68 = if p36 == nil then p36 else p36.parent

    if v68 == nil then
        v68 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)
    end

    local v69 = src2.connect(function(p37, _) -- line: 435
        -- upvalues: p34 (copy), p35 (copy)
        return {
            uiHook = p34,
            hookProps = p35(p37)
        }
    end)(EggHuntBoardBase)

    return src.mount(src.createElement(StoreProvider, {
        store = ClientStore
    }, { src.createElement(v69) }), v68)
end

return {
    EggHuntLobbyController = self
}
