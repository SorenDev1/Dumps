-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCollectionTag = out.GameQueryUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuint, OutExpo = v1.InQuint, v1.OutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ActionUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "util", "action-util").ActionUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local BlockInvulnTimer = RuntimeLib.import(script, script.Parent, "ui", "block-invuln-timer").BlockInvulnTimer
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "LuckyblockTowersController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.LB_ONEBLOCK })
    p1.Name = "LuckyblockTowersController"
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 49
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ActionUtil (copy), EntityUtil (copy), MatchState (copy)
    WatchCollectionTag("LBT_LuckyBlock", function(p4) -- line: 50
        -- upvalues: p3 (copy)
        local InvulnEndTime = p4:GetAttribute("InvulnEndTime")

        if InvulnEndTime == nil then
            InvulnEndTime = 0
        end

        local elapsed = os.clock()

        if InvulnEndTime > 0 and elapsed < InvulnEndTime then
            p3:applyBlockShield(p4, InvulnEndTime)
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 62
        -- upvalues: p3 (copy), KnitClient (copy), ActionUtil (copy), MatchState (copy)
        if p5.matchState == MatchState.RUNNING then
            KnitClient.Controllers.MapController:getCFrame("center"):andThen(function(p6) -- line: 65
                -- upvalues: p3 (copy), ActionUtil (copy)
                if p6 then
                    p3:pointPlayerCameraTo(p6.Position)
                end

                local v4 = ActionUtil:disableMovementInput()

                task.delay(0.6, function() -- line: 70
                    -- upvalues: v4 (copy)
                    v4()
                end)
            end)
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p7) -- line: 77
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), MatchState (copy)
        if KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
            return nil
        end

        local v5 = EntityUtil:getEntity(p7.entityInstance)

        if v5 ~= nil then
            v5 = v5:getPlayer()
        end

        if v5 == Players.LocalPlayer then
            KnitClient.Controllers.MapController:getCFrame("center"):andThen(function(p8) -- line: 89
                -- upvalues: p3 (copy)
                if p8 then
                    p3:pointPlayerCameraTo(p8.Position)
                end
            end)
        end
    end)
end

function self.pointPlayerCameraTo(_, p10) -- line: 98
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    CurrentCamera.CFrame = CFrame.lookAt(CurrentCamera.CFrame.Position, p10)
end

function self.applyBlockShield(_, p12, p13) -- line: 105
    -- upvalues: GameQueryUtil (copy), InQuint (copy), OutExpo (copy), default (copy), Maid (copy), src (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), ModelUtil (copy), BlockInvulnTimer (copy)
    local v6 = Maid.new()
    local v7 = src.mount(src.createElement(BlockInvulnTimer, {
        Adornee = p12,
        EndTime = p13
    }), p12)

    v6:GiveTask(function() -- line: 112
        -- upvalues: v7 (copy), src (copy)
        src.unmount(v7)
    end)

    local v8 = Color3.fromRGB(46, 46, 46)

    p12.Color = v8
    v6:GiveTask(function() -- line: 118
        -- upvalues: p12 (copy)
        p12.Color = Color3.fromRGB(255, 255, 255)
    end)
    task.delay(0.05, function() -- line: 121
        -- upvalues: p12 (copy), v6 (copy), v8 (copy)
        if p12 == nil then
            return
        end

        for v9, descendant in (p12:GetDescendants()) do
            local _ = v9 - 1

            if descendant:IsA("Texture") or descendant:IsA("Decal") then
                descendant.Color3 = v8
                v6:GiveTask(function() -- line: 128
                    -- upvalues: descendant (copy)
                    descendant.Color3 = Color3.fromRGB(255, 255, 255)
                end)
            end
        end
    end)

    local _CFrame = p12.CFrame
    local clone = ReplicatedStorage.Assets.Effects.BedShield:Clone()

    clone:PivotTo(_CFrame)
    scaleModel(clone, 0.05)
    clone.Parent = Workspace

    local Shields = clone:FindFirstChild("Shields")

    if if Shields == nil then Shields else Shields:IsA("BasePart") then
        local v10 = default2(1.1, OutExpo, function(p14) -- line: 155
            -- upvalues: clone (copy), Shields (copy)
            if Shields:IsDescendantOf(clone) then
                Shields.Transparency = p14
            end
        end, 1, 0)

        v6:GiveTask(function() -- line: 160
            -- upvalues: v10 (copy)
            return v10:Cancel()
        end)
        ModelUtil.tweenModelSize(clone, 1.1, OutExpo, 10)

        for _, child in clone:GetChildren() do
            if child:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(child, true)
            end
        end

        local n1 = 0

        v6:GiveTask(RunService.Heartbeat:Connect(function(p15) -- line: 170
            -- upvalues: _CFrame (copy), clone (copy), Shields (copy), n1 (ref)
            n1 += p15

            if Shields:IsDescendantOf(clone) then
                Shields.CFrame = _CFrame * CFrame.Angles(0, n1 * 0.8, 0)
            end
        end))
        v6:GiveTask(function() -- line: 177
            -- upvalues: clone (copy), InQuint (copy), ModelUtil (copy)
            ModelUtil.tweenModelSize(clone, 0.3, InQuint, 0):andThen(function() -- line: 179
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
        v6:GiveTask(function() -- line: 184
            -- upvalues: p12 (copy), v6 (copy)
            p12.AncestryChanged:Once(function() -- line: 185
                -- upvalues: v6 (copy)
                v6:DoCleaning()
            end)
        end)
        task.delay(p13 - Workspace:GetServerTimeNow(), function() -- line: 189
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end)
    else
        default.Error("BedShield effect has no Shields part")
        clone:Destroy()
        v6:DoCleaning()
    end

    return v6
end

KnitClient.CreateController(self.new())

return nil
