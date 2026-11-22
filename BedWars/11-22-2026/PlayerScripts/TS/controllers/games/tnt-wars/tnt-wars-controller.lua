-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CORE_HP = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants").CORE_HP
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TNTWarsHud = RuntimeLib.import(script, script.Parent, "ui", "tnt-wars-hud").TNTWarsHud
local v1 = TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1e999, true, 0)
local v2 = TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1e999, false, 0)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "TNTWarsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TNTWarsController"
    p1.cores = {}
    p1.coreMap = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: KnitController (copy), ClientStore (copy), QueueType (copy), MatchState (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p3, _, _) -- line: 45
        -- upvalues: p2 (copy), ClientStore (copy), QueueType (copy), MatchState (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p3 == MatchState.RUNNING and queueType == QueueType.TNT_WARS then
            p2:handleCores()
        end
    end)
end

function self.handleCores(p6) -- line: 52
    -- upvalues: WatchCollectionTag (copy)
    WatchCollectionTag("tnt-wars-core", function(p7) -- line: 53
        -- upvalues: p6 (copy)
        p6:animateCore(p7)
        p6:handleCoreSpawned(p7)
        p6:handleCoreDamaged(p7)
    end)
end

function self.animateCore(_, p9) -- line: 60
    -- upvalues: TweenService (copy), v1 (copy), v2 (copy)
    TweenService:Create(p9, v1, {
        Position = p9.Position + Vector3.new(0, 1, 0)
    }):Play()
    TweenService:Create(p9, v2, {
        Orientation = p9.Orientation + Vector3.new(360, 0, 0)
    }):Play()
end

function self.handleCoreSpawned(p10, p11) -- line: 78
    -- upvalues: CORE_HP (copy)
    local TeamId = p11:GetAttribute("TeamId")
    local CoreUUID = p11:GetAttribute("CoreUUID")
    local v5 = p10.coreMap[TeamId]
    local t6 = {
        hp = CORE_HP,
        teamId = TeamId,
        position = p11.Position,
        coreUUID = CoreUUID,
        corePart = p11
    }

    table.insert(p10.cores, t6)

    if v5 then
        table.insert(v5, t6)

        local _ = #v5
    else
        p10.coreMap[TeamId] = { t6 }
    end

    if #p10.cores == 4 then
        p10:onCoresSpawned()
    end
end

function self.handleCoreDamaged(p12, p13) -- line: 102
    local CoreUUID = p13:GetAttribute("CoreUUID")

    p13:GetAttributeChangedSignal("Hp"):Connect(function() -- line: 104
        -- upvalues: p12 (copy), p13 (copy), CoreUUID (copy)
        local v6 = p12:getCoreByUUID(CoreUUID)

        if not v6 then
            return nil
        end

        local hp = v6.hp
        local Hp = p13:GetAttribute("Hp")

        v6.hp = Hp
        p12:showDamageNumber(v6, (math.abs(hp - Hp)))
    end)
end

function self.showDamageNumber(_, p15, p16) -- line: 116
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.DamageIndicatorController:spawnDamageIndicator(p15.position, p16, {
        infiniteRange = true,
        color = Color3.fromRGB(255, 0, 0)
    })
end

function self.onCoresSpawned(p17) -- line: 122
    -- upvalues: src (copy), default (copy), Players (copy), TNTWarsHud (copy)
    local Team = Players.LocalPlayer:GetAttribute("Team")
    local v9 = {}
    local v10 = {}

    for v11, v12 in p17.coreMap do
        if Team == v11 then
            v9 = v12
        else
            v10 = v12
        end
    end

    local v13 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v13 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    src.mount(src.createElement(TNTWarsHud, {
        enemyCores = v10,
        friendlyCores = v9
    }), v13)
end

function self.getCoreByUUID(p18, p19) -- line: 149
    for v14, v15 in p18.cores do
        local _ = v14 - 1

        if v15.coreUUID == p19 == true then
            return v15
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
