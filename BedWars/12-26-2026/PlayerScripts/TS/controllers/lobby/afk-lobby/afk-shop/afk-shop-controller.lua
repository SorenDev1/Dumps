-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, AudioManager = out.ComponentUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local NpcSpawnComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "npc-spawn-component").NpcSpawnComponent
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "AfkShopController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: Signal (copy), KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "AfkShopController"
    p1.eventRemotes = default.Client:GetNamespace("AfkPlace")
    p1.afkDataSignal = Signal.new()
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: ComponentUtil (copy), CollectionService (copy), RunService (copy), KnitController (copy), ClientStore (copy), NpcSpawnComponent (copy), AfkShopUtils (copy)
    KnitController.KnitStart(p2)

    for v3, v4 in (CollectionService:GetTagged("AfkNPC")) do
        local _ = v3 - 1

        task.delay(if RunService:IsStudio() then 3 else 0, function() -- line: 46
            -- upvalues: v4 (copy), ComponentUtil (copy), NpcSpawnComponent (copy), AfkShopUtils (copy)
            local v5 = ComponentUtil:getComponent(v4, NpcSpawnComponent)

            if v5 ~= nil then
                v5:setNametag(AfkShopUtils.name)
            end
        end)
        p2:mountAfkApp(v4)
    end

    p2.eventRemotes:Get("AfkDataUpdate"):Connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.afkData = p3
        ClientStore:dispatch({
            type = "SetAfkDataAll",
            afkData = p3
        })
        p2.afkDataSignal:Fire(p3)
    end)
end

function self.mountAfkApp(_, p5) -- line: 67
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), BedwarsAppIds (copy), GameSound (copy), AfkShopUtils (copy)
    KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = false,
        MaxActivationDistance = 12,
        HoldDuration = 0,
        ObjectText = "Open Shop",
        ActionText = AfkShopUtils.name,
        Parent = p5
    }).Triggered:Connect(function(p6) -- line: 76
        -- upvalues: Flamework (copy), AudioManager (copy), Players (copy), BedwarsAppIds (copy), GameSound (copy)
        if p6 == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.UI_OPEN)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.AFK_APP, {})
        end
    end)
end

function self.purchaseItem(p7, p8) -- line: 83
    local v6 = p7.eventRemotes:Get("PurchaseShopItem"):CallServer(p8)

    if v6 == nil then
        v6 = false
    end

    return v6
end

KnitClient.CreateController(self.new())

return nil
