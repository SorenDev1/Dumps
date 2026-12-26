-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "octo-tree", "out")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "LaunchPadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LaunchPadController"
    p1.launchpadData = {}
    p1.lastLaunch = -1
    p1.launched = false
    p1.usedCount = 0
    p1.lastUsed = 0
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: MapUtil (copy), WatchCollectionTag (copy), Maid (copy), out (copy), CollectionService (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), KnitController (copy), BLOCK_SIZE (copy), default (copy)
    KnitController.KnitStart(p2)

    local v3 = out.new()

    WatchCollectionTag("launch-pad", function(p3) -- line: 46
        -- upvalues: p2 (copy), v3 (copy), MapUtil (copy), Maid (copy), Players (copy)
        local PlacedByUserId = p3:GetAttribute("PlacedByUserId")
        local Team

        if not p3:GetAttribute("IgnoreTeam") and PlacedByUserId ~= nil and PlacedByUserId ~= 0 then
            local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

            if PlayerByUserId == nil then
                return nil
            end

            Team = PlayerByUserId:GetAttribute("Team")
        end

        if p3:GetAttribute("ClientPlaced") then
            return nil
        end

        local v4 = Maid.new()
        local v5 = v3:CreateNode(p3.Position, {
            launchpad = p3,
            ownerTeam = Team
        })

        MapUtil.getOrCreate(p2.launchpadData, p3, {
            maid = v4
        })
        v4:GiveTask(function() -- line: 68
            -- upvalues: v5 (copy), v3 (copy)
            v3:RemoveNode(v5)
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("launch-pad"):Connect(function(p4) -- line: 72
        -- upvalues: p2 (copy)
        local v6 = p2.launchpadData[p4]

        if v6 then
            v6.maid:DoCleaning()
            p2.launchpadData[p4] = nil
        end
    end)
    RunService.Heartbeat:Connect(function() -- line: 83
        -- upvalues: p2 (copy), v3 (copy), Players (copy), BLOCK_SIZE (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        for _, v7 in (v3:SearchRadius(Character, 6)) do
            if not (((v7.Position - Character) * Vector3.new(1, 0, 1)).Magnitude > BLOCK_SIZE / 2) then
                p2:attemptLaunch(v7.Object.launchpad, v7.Object.ownerTeam)

                return nil
            end
        end
    end)
    default.Client:OnEvent("LaunchPadUsed", function(p5) -- line: 104
        -- upvalues: Players (copy), ClientSyncEvents (copy)
        if p5.player ~= Players.LocalPlayer then
            ClientSyncEvents.LaunchPadUsed:fire(p5.launchpad)
        end
    end)
end

function self.attemptLaunch(p6, p7, p8) -- line: 110
    -- upvalues: Players (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), default (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if p8 ~= nil and Players.LocalPlayer:GetAttribute("Team") ~= p8 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local v8 = EntityUtil:getLocalPlayerEntity()

    if v8 and StatusEffectUtil:isActive(v8:getInstance(), StatusEffectType.GROUNDED) or v8 and StatusEffectUtil:isActive(v8:getInstance(), StatusEffectType.FROSTED) or Workspace:GetServerTimeNow() - p6.lastLaunch < 1 then
        return nil
    end

    p6.lastLaunch = Workspace:GetServerTimeNow()

    local Strength = p7:GetAttribute("Strength")
    local v9 = p7:GetAttribute("Direction") or Vector3.new(0, 1, 0)
    local _ = Character.HumanoidRootPart.AssemblyLinearVelocity

    task.spawn(function() -- line: 134
        -- upvalues: p6 (copy), p7 (copy), Character (copy), Strength (copy), v9 (copy), Workspace (copy), default (copy)
        default.Client:Get("UseLaunchPad"):SendToServer({
            launchPad = p7
        })

        local ServerTimeNow = Workspace:GetServerTimeNow()

        if p6.lastUsed + 5 < ServerTimeNow then
            p6.usedCount = 0
        end

        p6.lastUsed = ServerTimeNow

        local v11 = 1 - math.min(0.7, p6.usedCount * 0.05)

        p6.usedCount += 1
        Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

        local v12 = Character.PrimaryPart.AssemblyMass * 100
        local v13 = Strength

        if Strength == nil then
            v13 = 1
        end

        local v14 = v12 * v13 * v11

        Character.PrimaryPart:ApplyImpulse(Vector3.new(v14, v14, v14) * v9)
    end)
    p6.launched = true
    ClientSyncEvents.LaunchPadUsed:fire(p7)
end

KnitClient.CreateController(self.new())

return nil
