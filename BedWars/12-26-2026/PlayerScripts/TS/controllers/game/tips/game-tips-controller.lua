-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BED_DEFENSE = "bed_defense"
t1.bed_defense = "BED_DEFENSE"
self.DIAMOND_GUARDIANS = "diamond_guardians"
t1.diamond_guardians = "DIAMOND_GUARDIANS"
self.TITAN = "titan"
t1.titan = "TITAN"
self.BHAA = "bhaa"
t1.bhaa = "BHAA"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "GameTipsController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 44
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 48
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GameTipsController"
    p1.tipsQueued = false
    p1.tipsShown = {}
end

function self2.KnitStart(p2) -- line: 54
    -- upvalues: BlockEngine (copy), KnitClient (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), GameType (copy), ItemType (copy), MatchState (copy), GamePlayerUtil (copy), default (copy), StatefulEntityTag (copy), self (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 56
        -- upvalues: p2 (copy), BlockEngine (copy), KnitClient (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), GameType (copy), ItemType (copy), MatchState (copy), GamePlayerUtil (copy), self (copy)
        if p3.matchState == MatchState.RUNNING and not p2.tipsQueued then
            local v4 = KnitClient2.Controllers.MatchController:getQueueMeta()

            task.delay(180, function() -- line: 60
                -- upvalues: v4 (copy), p2 (copy), BlockEngine (copy), KnitClient (copy), CollectionService (copy), Players (copy), GameType (copy), ItemType (copy), MatchState (copy), GamePlayerUtil (copy), self (copy)
                local v5 = v4

                if v4 ~= nil then
                    v5 = v4.game
                end

                if v5 ~= GameType.BEDWARS or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
                    return nil
                end

                local v6 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

                if v6 == "" or not v6 then
                    return nil
                end

                local v7 = CollectionService:GetTagged("bed:" .. v6)[1]

                if not (v7 and v7:IsDescendantOf(game)) then
                    return nil
                end

                local t7 = {
                    (Vector3.new(1, 0, 0)),
                    (Vector3.new(-1, 0, 0)),
                    (Vector3.new(0, 0, 1)),
                    (Vector3.new(0, 0, -1)),
                    (Vector3.new(0, 1, 0))
                }
                local v8 = false
                local v9 = BlockEngine:getHandlerRegistry():getHandler(ItemType.BED)

                if v9 ~= nil then
                    local v10 = v9:getContainedPositions(v7)

                    local function v11(p4) -- line: 85
                        -- upvalues: t7 (copy), v8 (ref), BlockEngine (copy)
                        for v12, v13 in t7 do
                            local _ = v12 - 1
                            local v14 = BlockEngine:getStore():getBlockAt(p4 + v13)

                            if v14 and v14.Name ~= "bed" then
                                v8 = true
                            end
                        end
                    end

                    for v15, v16 in v10 do
                        v11(v16, v15 - 1, v10)
                    end
                end

                if not v8 then
                    p2:showTip(self.BED_DEFENSE, "Your bed is unprotected! Remember you can build blocks around the bed to defend it.", {
                        v7:FindFirstChild("Bed", true) or v7
                    })
                end
            end)
            p2.tipsQueued = true
        end
    end)
    default.Client:Get("DiamondGuardiansSpawned"):Connect(function() -- line: 111
        -- upvalues: p2 (copy), CollectionService (copy), StatefulEntityTag (copy), self (copy)
        p2:showTip(self.DIAMOND_GUARDIANS, "Diamond guardians at generators can be slain for extra diamonds.", CollectionService:GetTagged("GameEntity_" .. StatefulEntityTag.DIAMOND_GUARDIAN))
    end)
    default.Client:Get("BossSpawned"):Connect(function(p5) -- line: 115
        -- upvalues: p2 (copy), CollectionService (copy), StatefulEntityTag (copy), self (copy)
        if p5.bossType == "Golem" or p5.bossType == "SpiritGolem" or p5.bossType == "VoidGolem" then
            p2:showTip(self.TITAN, "Titans can be slain to grant enormous buffs to the entire team!", CollectionService:GetTagged("GameEntity_" .. StatefulEntityTag.GOLEM_BOSS))
        end

        if p5.bossType == "Bhaa" then
            p2:showTip(self.BHAA, "Bhaa grants an extra life to every member on the team if slain!", CollectionService:GetTagged("GameEntity_" .. StatefulEntityTag.BHAA))
        end
    end)
end

function self2.showTip(p6, p7, p8, p9) -- line: 124
    -- upvalues: KnitClient (copy)
    local tipsShown = p6.tipsShown

    if table.find(tipsShown, p7) ~= nil then
        return nil
    end

    local t8 = {}

    KnitClient.Controllers.TipsController:showTip(p8, {
        duration = 10,
        onMount = function() -- onMount | line: 133
            -- upvalues: p6 (copy), p9 (copy), t8 (copy)
            if p9 == nil then
                return
            end

            for v17, v18 in p9 do
                local _ = v17 - 1

                table.insert(t8, (p6:highlight(v18)))
            end
        end,
        onDismount = function() -- onDismount | line: 145
            -- upvalues: t8 (copy)
            local function v20(p10) -- line: 146
                return p10:Destroy()
            end

            for v21, v22 in t8 do
                local _ = v21 - 1

                v22:Destroy()
            end

            return nil
        end
    })
    table.insert(p6.tipsShown, p7)
end

function self2.highlight(_, p12) -- line: 159
    -- upvalues: make (copy)
    local v23 = Color3.fromRGB(0, 255, 255)

    return make("Highlight", {
        Name = "TipHighlight",
        FillTransparency = 0.7,
        Parent = p12,
        FillColor = v23,
        OutlineColor = v23
    })
end

KnitClient.CreateController(self2.new())

return nil
