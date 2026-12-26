-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "HuntersEchoController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HuntersEchoController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: RuntimeLib (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), PlayerEntity (copy), ItemType (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HUNTERS_ECHO, {
        sounds = { GameSound.MIDNIGHT_ACTIVATE },
        animations = { AnimationType.ZEN_HOVER }
    })
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 48
        -- upvalues: p2 (copy), RuntimeLib (copy), KnitClient (copy), Players (copy), PlayerEntity (copy), ItemType (copy), PlaceUtil (copy)
        if p3.itemType ~= ItemType.HUNTERS_ECHO then
            return nil
        end

        local v4 = p3.entity:getInstance() == Players.LocalPlayer.Character

        if v4 and Players.LocalPlayer.Character then
            local v5 = Players.LocalPlayer.Character:GetPivot().Position or Vector3.new(0, 0, 0)

            KnitClient.Controllers.ScreenShakeController:shake(v5, v5 + Vector3.new(0, -1, 0), {
                cycles = 2,
                zMagnitude = 1,
                duration = 0.08
            })
        end

        local Position = p3.entity:getInstance():GetPivot().Position

        if RuntimeLib.instanceof(p3.entity, PlayerEntity) then
            if PlaceUtil.isGameServer() then
                local v6 = KnitClient.Controllers.TeamController:getPlayerTeam(p3.entity:getPlayer())

                if v6 ~= nil then
                    v6 = v6.id
                end

                p2:playHawkeyeEffect(Position, {
                    myTeamId = v6
                })
            elseif PlaceUtil.isLobbyServer() and v4 then
                p2:playHawkeyeEffect(Position)
            end
        end
    end)
end

function self.playHawkeyeEffect(p4, p5, p6) -- line: 82
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), make (copy), Players (copy), Workspace (copy), default (copy), EntityUtil (copy), GameSound (copy), PlaceUtil (copy)
    AudioManager:playAudio(GameSound.MIDNIGHT_ACTIVATE, {
        category = AudioCategory.COSMETICS
    })

    local v7 = if p6 == nil then p6 else p6.maxSize

    if v7 == nil then
        v7 = 500
    end

    local v8 = if p6 == nil then p6 else p6.expansionDurationSec

    if v8 == nil then
        v8 = 3
    end

    local elapsed = os.clock()

    p4:playBubbleEffect(p5, v7, v8)
    task.spawn(function() -- line: 106
        -- upvalues: p5 (copy), p6 (copy), v7 (ref), v8 (ref), elapsed (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), make (copy), Players (copy), Workspace (copy), default (copy), EntityUtil (copy), GameSound (copy), PlaceUtil (copy)
        local t5 = {}

        for _, player in Players:GetPlayers() do
            if PlaceUtil.isLobbyServer() then
                local v9 = EntityUtil:getEntity(player)

                if (if v9 == nil then v9 else v9:getInstance()) and v9:isAlive() then
                    if v9 ~= nil then
                        v9 = v9:getInstance()
                    end

                    t5[v9] = true
                end
            else
                local v10 = p6

                if p6 ~= nil then
                    v10 = p6.myTeamId
                end

                if v10 == "" then
                    local v11 = EntityUtil:getEntity(player)

                    if (if v11 == nil then v11 else v11:getInstance()) and v11:isAlive() then
                        t5[v11:getInstance()] = true
                    end
                elseif v10 then
                    local v12 = KnitClient.Controllers.TeamController:getPlayerTeam(player)

                    if v12 ~= nil then
                        v12 = v12.id
                    end

                    local v13 = p6

                    if p6 ~= nil then
                        v13 = p6.myTeamId
                    end

                    if v12 ~= v13 then
                        local v14 = EntityUtil:getEntity(player)

                        if (if v14 == nil then v14 else v14:getInstance()) and v14:isAlive() then
                            t5[v14:getInstance()] = true
                        end
                    end
                else
                    local v15 = EntityUtil:getEntity(player)

                    if (if v15 == nil then v15 else v15:getInstance()) and v15:isAlive() then
                        t5[v15:getInstance()] = true
                    end
                end
            end
        end

        local t6 = {}

        local function v16(p7) -- line: 166
            -- upvalues: t5 (copy), t6 (copy), p6 (copy), AudioCategory (copy), AudioManager (copy), OutQuad (copy), make (copy), Players (copy), Workspace (copy), default (copy), GameSound (copy)
            t5[p7] = nil
            t6[p7] = true

            local v17 = make("Highlight", {
                FillTransparency = 0.8,
                OutlineTransparency = 0,
                FillColor = Color3.fromRGB(248, 71, 0),
                OutlineColor = Color3.fromRGB(248, 71, 0),
                Parent = p7
            })
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7)

            if PlayerFromCharacter ~= nil then
                PlayerFromCharacter = PlayerFromCharacter.UserId
            end

            local v18 = Workspace:FindFirstChild("DisguisedPlayerBlock_" .. tostring(PlayerFromCharacter))
            local clone, clone2

            if v18 then
                clone2 = v17:Clone()
                clone = clone2
                clone2.Parent = v18
            end

            local BEEPING = GameSound.BEEPING
            local t7 = {}
            local n1 = 0

            for _ in t6 do
                n1 += 1
            end

            t7.playbackSpeedMultiplier = n1 / 10 + 0.95
            t7.category = AudioCategory.COSMETICS
            AudioManager:playAudio(BEEPING, t7)

            local t8 = {
                v17
            }

            if clone2 then
                table.insert(t8, clone2)
            end

            local _task = task
            local v19 = p6

            if p6 ~= nil then
                v19 = p6.revealDuration
            end

            if v19 == nil then
                v19 = 3
            end

            _task.delay(v19, function() -- line: 219
                -- upvalues: v17 (copy), clone (ref), t8 (copy), OutQuad (copy), default (copy)
                default(5, OutQuad, function(p8) -- line: 220
                    -- upvalues: t8 (copy)
                    for _, v20 in t8 do
                        v20.FillTransparency = (1 - p8) * 0.8 + p8 * 1
                        v20.OutlineTransparency = p8
                    end
                end):Wait()
                v17:Destroy()

                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end)
        end

        while true do
            local v21 = task.wait(0.05)

            if v21 ~= 0 and v21 == v21 and v21 then
                if os.clock() - elapsed > v8 + 0.05 then
                    break
                end

                local v23 = math.clamp(os.clock() - elapsed, 0, v8) / v8
                local v24 = v7 * v23

                for v25 in t5 do
                    if (v25:GetPivot().Position - p5).Magnitude < v24 then
                        v16(v25)
                        task.wait(0)
                    end
                end

                continue
            end

            break
        end

        for v26 in t5 do
            v16(v26)
            task.wait(0)
        end
    end)
end

function self.playBubbleEffect(_, p10, p11, p12) -- line: 264
    -- upvalues: Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), PlaceUtil (copy)
    local v27 = Vector3.new(1, 1, 1) * p11
    local clone = ReplicatedStorage.Assets.Misc.HawkeyeSphere:Clone()

    clone.Size = Vector3.new(0, 0, 0)
    clone.Position = p10
    clone.Parent = Workspace

    if PlaceUtil.isLobbyServer() then
        clone.Color = Color3.new(0.6, 0.8, 0.95)
        clone.Transparency = 0.75
    end

    local v28 = default(p12, Linear, function(p13) -- line: 276
        -- upvalues: v27 (copy), clone (copy)
        clone.Size = (Vector3.new(0, 0, 0)):Lerp(v27, p13)
    end)

    task.spawn(function() -- line: 279
        -- upvalues: clone (copy), v28 (copy)
        v28:Wait()
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
