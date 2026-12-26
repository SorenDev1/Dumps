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

    local v17 = table.create(#claimedEggs)

    for v18, v19 in claimedEggs do
        local _ = v18 - 1

        v17[v18] = v19.egg
    end

    if v17 ~= nil then
        local v20

        for v21, v22 in v17 do
            local _ = v21 - 1

            if v22 == p19 == true then
                v20 = v22
                break
            end

            v20 = nil
        end

        v17 = v20
    end

    return v17 ~= nil
end

function self.displayEgg(p21, p22, p23) -- line: 184
    -- upvalues: scaleModel (copy), CollectionService (copy), ClientStore (copy)
    local _ = ClientStore:getState().Event.profileData.events[p21.eventType]
    local v23

    if p23 then
        v23 = p23
    else
        for v24, v25 in (CollectionService:GetTagged("EasterEventEggStand")) do
            local _ = v24 - 1
            local v26 = tonumber(v25.Name)

            if v26 == nil then
                v26 = -1
            end

            if (v26 ~= -1 and not (#p21.easterEggs < v26) and p22 == p21.easterEggs[v26 - 1 + 1][1]) == true then
                v23 = v25
                break
            end

            v23 = nil
        end
    end

    if not v23 then
        return
    end

    local v27 = p21:getEggModel(p22)

    if v27 ~= nil then
        v27 = v27:Clone()
    end

    if not v27 then
        return nil
    end

    scaleModel(v27, 0.13)

    local Descendants = v27:GetDescendants()

    local function v28(p24) -- line: 230
        if p24:IsA("BasePart") then
            p24.Anchored = true
        end
    end

    for v29, v30 in Descendants do
        local _ = v29 - 1

        if v30:IsA("BasePart") then
            v30.Anchored = true
        end
    end

    if v27.PrimaryPart then
        v27.PrimaryPart.PivotOffset = CFrame.new((Vector3.new(0, 0, 0)))
    end

    local v31 = p21:getEggShowcaseLoc(v23, v27)

    v27.Parent = v23.Parent
    v27:PivotTo(v31)

    return v27
end

function self.getEggShowcaseLoc(_, p26, p27) -- line: 248
    -- upvalues: Players (copy), Workspace (copy)
    local v32 = RaycastParams.new()

    v32.IgnoreWater = true
    v32.FilterType = Enum.RaycastFilterType.Blacklist

    local Players2 = Players:GetPlayers()

    local function v33(p28) -- line: 254
        return p28.Character
    end

    local t4 = {}
    local n1 = 0

    for v34, player in Players2 do
        local _ = v34 - 1
        local Character = player.Character

        if Character ~= nil then
            n1 += 1
            t4[n1] = Character
        end
    end

    local t5 = {
        p27
    }
    local v35 = #t5

    table.move(t4, 1, #t4, v35 + 1, t5)
    v32.FilterDescendantsInstances = t5

    local v36 = Workspace:Raycast(p26.Position, Vector3.new(-0, -20, -0, -0), v32)

    if not v36 or not p27.PrimaryPart then
        return p26.CFrame
    end

    local v38 = v36.Position + Vector3.new(0, p27.PrimaryPart.Size.Y * 0.5, 0)

    return CFrame.new(v38) * CFrame.Angles(0, math.rad(p26.Orientation.Y), 0)
end

function self.playEffect(_, p30, p31) -- line: 289
    -- upvalues: Maid (copy), Players (copy), RunService (copy), Workspace (copy)
    local v40 = p31
    local Character = p31

    if p31 == nil then
        Character = Players.LocalPlayer.Character
        v40 = Character
    end

    local v41 = Maid.new()
    local _CFrame = p30.CFrame
    local v42 = math.random() * 3.141592653589793 * 2
    local v45 = Vector3.new(math.cos(v42), 0, (math.sin(v42))) * 3

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()
    local t6 = {}

    t6[1] = PrimaryPartCFrame

    local _ = p30.CFrame - p30.Position
    local n2 = 0

    v41:GiveTask(RunService.Heartbeat:Connect(function(p32) -- line: 313
        -- upvalues: v40 (ref), p30 (copy), v41 (copy), _CFrame (copy), v45 (copy), t6 (copy), n2 (ref), Workspace (copy)
        local v46 = v40

        if v46 ~= nil then
            v46 = v46.PrimaryPart

            if v46 ~= nil then
                v46 = v46.CFrame
            end
        end

        if v46 then
            local v47 = p32 * 80
            local Magnitude = (t6[1].Position - v46.Position).Magnitude
            local v48 = v47 / Magnitude

            if Magnitude > 20 then
                v48 = (Magnitude - 20 + v47) / Magnitude
            end

            t6[1] = t6[1]:Lerp(v46, (math.clamp(v48, 0, 1)))

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                n2 += p32

                local n3 = 0
                local v49 = n2

                n3 += 0.14

                if v49 < n3 then
                    local v50 = (n2 - (n3 - 0.14)) / 0.14
                    local v52 = v46 + (v45 + Vector3.new(0, 8, 0))
                    local v53 = CFrame.new(v52.Position)
                    local Position = v52.Position
                    local LookVector = CFrame.new(Position, CurrentCamera.Position).LookVector
                    local v54 = Vector3.new(LookVector.X, 0, LookVector.Z)

                    if v54.Magnitude == 0 then
                        v54 = Vector3.new(1, 0, 0)
                    end

                    local Unit = v54.Unit

                    p30.CFrame = _CFrame:Lerp(v53 * CFrame.new(Vector3.new(0, 0, 0), Unit), (math.pow(v50, 0.4)))
                else
                    local v57 = n2

                    n3 += 0.12

                    if v57 < n3 then
                        local v58 = (n2 - (n3 - 0.12)) / 0.12
                        local v60 = v45 + Vector3.new(0, 6, 0)
                        local v61 = (v45 + Vector3.new(0, 8, 0)):Lerp(v60, (math.pow(v58, 0.25)))
                        local Position = t6[1].Position

                        p30.CFrame = CFrame.new(v61 + Position)
                    else
                        local v62 = n2

                        n3 += 0.08

                        if v62 < n3 then
                            local v63 = v45 + Vector3.new(0, 6, 0)
                            local Position = t6[1].Position

                            p30.CFrame = CFrame.new(v63 + Position)
                        else
                            local v64 = n2

                            n3 += 0.06

                            if not (v64 < n3) then
                                v41:DoCleaning()

                                return nil
                            end

                            local v65 = (n2 - (n3 - 0.06)) / 0.06
                            local v67 = v45 + Vector3.new(0, 3, 0)
                            local v68 = (v45 + Vector3.new(0, 6, 0)):Lerp(v67, v65)
                            local Position = t6[1].Position

                            p30.CFrame = CFrame.new(v68 + Position)
                            p30.Size = p30.Size:Lerp(Vector3.new(0, 0, 0), v65)
                        end
                    end
                end

                return
            end
        end

        v41:DoCleaning()

        return nil
    end))

    return v41
end

function self.mountApp(_, p34, p35, p36) -- line: 425
    -- upvalues: src (copy), src2 (copy), StoreProvider (copy), Players (copy), ClientStore (copy), EggHuntBoardBase (copy)
    local v69 = if p36 == nil then p36 else p36.parent

    if v69 == nil then
        v69 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)
    end

    local v70 = src2.connect(function(p37, _) -- line: 435
        -- upvalues: p34 (copy), p35 (copy)
        return {
            uiHook = p34,
            hookProps = p35(p37)
        }
    end)(EggHuntBoardBase)

    return src.mount(src.createElement(StoreProvider, {
        store = ClientStore
    }, { src.createElement(v70) }), v69)
end

return {
    EggHuntLobbyController = self
}
