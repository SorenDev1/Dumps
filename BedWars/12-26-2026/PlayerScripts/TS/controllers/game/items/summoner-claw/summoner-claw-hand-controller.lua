-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MobileTouchType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MobileTouchType
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local summoner_isItemClaw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-util").summoner_isItemClaw
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "SummonerClawHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SummonerClawHandController"
    p1.maid = Maid.new()
    p1.lastAttackTime = 0
    p1.enableTime = 0
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.onEnable(p3, p4) -- line: 42
    -- upvalues: Flamework (copy), MobileTouchType (copy), Workspace (copy), ClientSyncEvents (copy)
    p3.enableTime = Workspace:GetServerTimeNow()

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Summoner Claw Attack",
        boundFunction = function(_, p6, _) -- boundFunction | line: 48
            -- upvalues: p3 (copy), p4 (copy)
            if p6 == Enum.UserInputState.Begin then
                p3:attack(p4.itemType)
            end
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 55
                -- upvalues: p3 (copy), p4 (copy)
                p3:attack(p4.itemType)
            end
        }
    })

    p3.maid:GiveTask(v4)
    p3.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:connect(function(_) -- line: 62
        -- upvalues: p3 (copy), p4 (copy)
        p3:attack(p4.itemType)
    end))
end

function self.onDisable(p9) -- line: 66
    p9.maid:DoCleaning()
end

function self.isRelevantItem(_, p11) -- line: 69
    -- upvalues: summoner_isItemClaw (copy)
    return summoner_isItemClaw(p11.itemType)
end

function self.attack(p12, p13) -- line: 72
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), EntityUtil (copy), SummonerKitBalance (copy), default (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v5 = EntityUtil:getEntity(Players.LocalPlayer)

    if not v5 or StatusEffectUtil:isActive(v5:getInstance(), StatusEffectType.FROZEN) or Workspace:GetServerTimeNow() - p12.enableTime < 0.1 or Workspace:GetServerTimeNow() - p12.lastAttackTime < SummonerKitBalance.CLAW_COOLDOWN then
        return nil
    end

    p12.lastAttackTime = Workspace:GetServerTimeNow()

    local LookVector = Workspace.CurrentCamera.CFrame.LookVector
    local PrimaryPartPosition = Players.LocalPlayer.Character.PrimaryPart.Position

    task.spawn(function() -- line: 90
        -- upvalues: p13 (copy), LookVector (copy), PrimaryPartPosition (copy), KnitClient (copy), Players (copy)
        KnitClient.Controllers.SummonerClawController:clawAttack(Players.LocalPlayer, PrimaryPartPosition, LookVector, p13)
    end)
    default.Client:Get("SummonerClawAttackRequest"):SendToServer({
        position = PrimaryPartPosition,
        direction = LookVector,
        clientTime = Workspace:GetServerTimeNow()
    })
end

KnitClient.CreateController(self.new())

return nil
