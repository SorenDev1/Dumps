-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, AudioManager = out.ComponentUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local NpcSpawnComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "npc-spawn-component").NpcSpawnComponent
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "EventLobbyController"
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
    p1.Name = "EventLobbyController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: ComponentUtil (copy), KnitClient (copy), v1 (copy), CollectionService (copy), RunService (copy), KnitController (copy), NpcSpawnComponent (copy), EventMeta (copy)
    KnitController.KnitStart(p2)

    local v4 = v1.entries(EventMeta)

    local function v5(p3) -- line: 41
        -- upvalues: ComponentUtil (copy), KnitClient (copy), CollectionService (copy), RunService (copy), NpcSpawnComponent (copy)
        local v6 = p3[1]
        local v7 = p3[2]

        if not v7.active then
            return nil
        end

        local Tagged = CollectionService:GetTagged(v7.npcCollectionTag)

        local function v8(p4) -- line: 49
            -- upvalues: v6 (copy), v7 (copy), ComponentUtil (copy), KnitClient (copy), RunService (copy), NpcSpawnComponent (copy)
            task.delay(RunService:IsStudio() and 3 or 0, function() -- line: 51
                -- upvalues: p4 (copy), v7 (copy), ComponentUtil (copy), NpcSpawnComponent (copy)
                local v9 = ComponentUtil:getComponent(p4, NpcSpawnComponent)

                if v9 ~= nil then
                    v9:setNametag(v7.name, v7.subtitle)
                end
            end)
            KnitClient.Controllers.EventLobbyController:mountEventApp(p4, v6)
        end

        for v10, v11 in Tagged do
            v8(v11, v10 - 1, Tagged)
        end

        local shops = v7.shops

        local function v12(p5) -- line: 65
            -- upvalues: v6 (copy), KnitClient (copy), CollectionService (copy)
            local collectionTag = p5.collectionTag

            if collectionTag ~= "" and collectionTag then
                for v13, v14 in (CollectionService:GetTagged(p5.collectionTag)) do
                    local _ = v13 - 1

                    KnitClient.Controllers.EventLobbyController:mountEventShop(v14, v6)
                end
            end
        end

        for v15, v16 in shops do
            v12(v16, v15 - 1, shops)
        end
    end

    for v17, v18 in v4 do
        v5(v18, v17 - 1, v4)
    end
end

function self.mountEventApp(_, p7, p8) -- line: 85
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), BedwarsAppIds (copy), EventMeta (copy), GameSound (copy)
    local v19 = EventMeta[p8]

    KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = false,
        MaxActivationDistance = 12,
        HoldDuration = 0,
        ObjectText = "Open Event",
        ActionText = v19.name,
        Parent = p7
    }).Triggered:Connect(function(p9) -- line: 95
        -- upvalues: p8 (copy), Flamework (copy), AudioManager (copy), Players (copy), BedwarsAppIds (copy), GameSound (copy)
        if p9 == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.UI_OPEN)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.EVENT_APP, {
                event = p8
            })
        end
    end)
end

function self.mountEventShop(_, p11, p12) -- line: 104
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), BedwarsAppIds (copy), EventMeta (copy), GameSound (copy)
    local v20 = EventMeta[p12]

    KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = false,
        MaxActivationDistance = 11,
        HoldDuration = 0,
        ObjectText = "Open Shop",
        ActionText = v20.name .. "Shop",
        Parent = p11
    }).Triggered:Connect(function(p13) -- line: 114
        -- upvalues: p12 (copy), Flamework (copy), AudioManager (copy), Players (copy), BedwarsAppIds (copy), GameSound (copy)
        if p13 == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.UI_OPEN)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.EVENT_APP, {
                tab = "shop",
                event = p12
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
