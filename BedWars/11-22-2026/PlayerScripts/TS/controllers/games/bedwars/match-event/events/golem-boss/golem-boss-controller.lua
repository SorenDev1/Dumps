-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, WatchCollectionTag = out.AudioCategory, out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_DISLODGE_SOUNDS, GOLEM_DISLODGE_SOUND_CHANCE, GOLEM_PILLAR_BLOCK_TAG, GOLEM_PLATFORM_SIZE_BLOCKS = v2.GOLEM_DISLODGE_SOUNDS, v2.GOLEM_DISLODGE_SOUND_CHANCE, v2.GOLEM_PILLAR_BLOCK_TAG, v2.GOLEM_PLATFORM_SIZE_BLOCKS
local GROUND_Y_OFFSET, SHOCKWAVE_INTERVAL, SpiritGolemBossConstants, VoidGolemBossConstants = v2.GROUND_Y_OFFSET, v2.SHOCKWAVE_INTERVAL, v2.SpiritGolemBossConstants, v2.VoidGolemBossConstants
local GolemBossUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-util").GolemBossUtil
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local BhaaBossClient = RuntimeLib.import(script, script.Parent, "bhaa-boss-client").BhaaBossClient
local GolemBossClient = RuntimeLib.import(script, script.Parent, "golem-boss-client").GolemBossClient
local SpiritGolemBossClient = RuntimeLib.import(script, script.Parent, "spirit-golem-boss-client").SpiritGolemBossClient
local VoidGolemBossClient = RuntimeLib.import(script, script.Parent, "void-golem-boss-client").VoidGolemBossClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "GolemBossController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GolemBossController"
    p1.hasbossSpawned = false
    p1.positionToDummyBlock = {}
    p1.positionToDangerIndicator = {}
    p1.shockwaveTweenCache = {}
    p1.bossPlatformBlockTypes = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: WatchCollectionTag (copy), KnitController (copy), GOLEM_PILLAR_BLOCK_TAG (copy), GROUND_Y_OFFSET (copy), StatefulEntityTag (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(StatefulEntityTag.GOLEM_BOSS, function(p3) -- line: 60
        -- upvalues: p2 (copy), GROUND_Y_OFFSET (copy)
        local v5 = p2:spawnBoss(p3) + GROUND_Y_OFFSET

        if not p2.hasbossSpawned then
            p2.hasbossSpawned = true
            p2:createDummyBlocks(v5.Position)
        end
    end)
    WatchCollectionTag(GOLEM_PILLAR_BLOCK_TAG, function(p4) -- line: 69
        -- upvalues: p2 (copy)
        p2:animatePillarBlock(p4)
    end)
end

function self.animatePillarBlock(_, p6) -- line: 73
    -- upvalues: TweenService (copy), BLOCK_SIZE (copy)
    TweenService:Create(p6, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1, true), {
        Size = Vector3.new(p6.Size.X + math.random() * (BLOCK_SIZE / 2), p6.Size.Y + math.random() * (BLOCK_SIZE / 2), p6.Size.Z + math.random() * (BLOCK_SIZE / 2))
    }):Play()
end

function self.spawnBoss(p7, p8) -- line: 78
    -- upvalues: StatefulEntityUtil (copy), BhaaBossClient (copy), GolemBossClient (copy), SpiritGolemBossClient (copy), VoidGolemBossClient (copy)
    local v10 = StatefulEntityUtil:getGameEntityCFrame(p8)
    local EntityUUID = p8:GetAttribute("EntityUUID")
    local BossType = p8:GetAttribute("BossType")

    if BossType == "SpiritGolem" then
        SpiritGolemBossClient.new(v10, EntityUUID, p8)
    elseif BossType == "VoidGolem" then
        VoidGolemBossClient.new(v10, EntityUUID, p8)
    elseif BossType == "Bhaa" then
        BhaaBossClient.new(v10, EntityUUID, p8)
    else
        p7.bossClient = GolemBossClient.new(v10, EntityUUID, p8)
    end

    return v10
end

function self.createDummyBlocks(p9, p10) -- line: 99
    -- upvalues: BlockEngine (copy), ItemType (copy), GOLEM_PLATFORM_SIZE_BLOCKS (copy), GolemBossUtil (copy)
    local v12 = GolemBossUtil:getBlocksAroundOrigin(BlockEngine:getBlockPosition(p10), GOLEM_PLATFORM_SIZE_BLOCKS)

    if v12 ~= nil then
        v12:andThen(function(p11) -- line: 104
            -- upvalues: p9 (copy), BlockEngine (copy), ItemType (copy), GolemBossUtil (copy)
            local function v13(p12) -- line: 106
                -- upvalues: p9 (copy), BlockEngine (copy), ItemType (copy), GolemBossUtil (copy)
                local n1 = 0

                for v14 in p12 do
                    task.spawn(function() -- line: 110
                        -- upvalues: n1 (ref), v14 (copy), p9 (copy), BlockEngine (copy), ItemType (copy), GolemBossUtil (copy)
                        task.wait(n1 * 0.125)

                        local v15 = BlockEngine:getStore():getBlockAt(v14)
                        local v16 = if v15 == nil then v15 else v15.Name

                        if v16 == nil then
                            v16 = ItemType.STONE
                        end

                        local v17 = (if v15 == nil then v15 else v15.Name) == ItemType.LADDER

                        if not v17 then
                            v17 = (if v15 == nil then v15 else v15.Name) == ItemType.VINE_LADDER
                        end

                        if v17 then
                            v16 = ItemType.STONE
                        end

                        local v18 = GolemBossUtil:createDummyBlockAt(v14, v16)

                        v18.Name = "DummyBlock"
                        GolemBossUtil:toggleDummyBlockVisibility(v18, false)
                        p9.positionToDummyBlock[v14] = v18
                        p9.bossPlatformBlockTypes[v16] = true

                        local v19 = GolemBossUtil:createBlockDangerIndicatorAt(v14, (Vector3.new(0, 0.15, 0)))

                        GolemBossUtil:toggleBlockDangerIndicatorVisibility(v19, false)
                        p9.positionToDangerIndicator[v14] = v19
                    end)
                    n1 += 1
                end
            end

            for v20, v21 in p11 do
                v13(v21, v20 - 1, p11)
            end
        end)
    end
end

function self.showDangerIndicators(p13, p14) -- line: 170
    -- upvalues: GolemBossUtil (copy)
    task.spawn(function() -- line: 171
        -- upvalues: p13 (copy), p14 (copy), GolemBossUtil (copy)
        for v22, v23 in p14 do
            local _ = v22 - 1
            local v24 = p13.positionToDangerIndicator[v23]

            if v24 then
                GolemBossUtil:toggleBlockDangerIndicatorVisibility(v24, true)
            end
        end
    end)
end

function self.playShockwaveEffect(p15, p16, p17, p18, p19) -- line: 186
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), BLOCK_SIZE (copy), GOLEM_DISLODGE_SOUNDS (copy), GOLEM_DISLODGE_SOUND_CHANCE (copy), SHOCKWAVE_INTERVAL (copy), SpiritGolemBossConstants (copy), VoidGolemBossConstants (copy), GolemBossUtil (copy)
    local v25 = p17
    local v26 = p18

    if p17 == nil then
        v25 = SHOCKWAVE_INTERVAL
    end

    if p18 == nil then
        v26 = true
    end

    task.spawn(function() -- line: 193
        -- upvalues: v25 (ref), v26 (ref), p15 (copy), p16 (copy), p19 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), BLOCK_SIZE (copy), GOLEM_DISLODGE_SOUNDS (copy), GOLEM_DISLODGE_SOUND_CHANCE (copy), SpiritGolemBossConstants (copy), VoidGolemBossConstants (copy), GolemBossUtil (copy)
        local function v27(p20) -- line: 195
            -- upvalues: v25 (ref), v26 (ref), p15 (copy), p19 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), BLOCK_SIZE (copy), GOLEM_DISLODGE_SOUNDS (copy), GOLEM_DISLODGE_SOUND_CHANCE (copy), SpiritGolemBossConstants (copy), VoidGolemBossConstants (copy), GolemBossUtil (copy)
            local function v28(p21) -- line: 197
                -- upvalues: v25 (ref), v26 (ref), p15 (copy), p19 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), BLOCK_SIZE (copy), GOLEM_DISLODGE_SOUNDS (copy), GOLEM_DISLODGE_SOUND_CHANCE (copy), SpiritGolemBossConstants (copy), VoidGolemBossConstants (copy), GolemBossUtil (copy)
                local v29 = p15.positionToDummyBlock[p21]

                if not v29 then
                    return
                end

                local v30 = p15.shockwaveTweenCache[p21]
                local v31

                if v30 then
                    v31 = v30
                else
                    v31 = TweenService:Create(v29, TweenInfo.new(v25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
                        Position = Vector3.new(v29.Position.X + math.random() * (BLOCK_SIZE / 2), v29.Position.Y + BLOCK_SIZE / 1.5, v29.Position.Z + math.random() * (BLOCK_SIZE / 2)),
                        Size = Vector3.new(v29.Size.X, v29.Size.Y + math.random() * (BLOCK_SIZE / 2), v29.Size.Z)
                    })
                    p15.shockwaveTweenCache[p21] = v31
                end

                local connection

                connection = v31.Completed:Connect(function() -- line: 217
                    -- upvalues: v29 (copy), connection (ref), GolemBossUtil (copy)
                    connection:Disconnect()
                    GolemBossUtil:toggleDummyBlockVisibility(v29, false)
                end)
                GolemBossUtil:toggleDummyBlockVisibility(v29, true)
                v31:Play()

                if math.random(0, 100) <= GOLEM_DISLODGE_SOUND_CHANCE then
                    local v37 = p19

                    if p19 ~= nil then
                        v37 = p19:GetAttribute("BossType")
                    end

                    local v38 = if v37 == "SpiritGolem" then RandomUtil.fromList(unpack(SpiritGolemBossConstants.SPIRIT_GOLEM_DISLODGE_SOUNDS))
                        elseif v37 == "VoidGolem" then RandomUtil.fromList(unpack(VoidGolemBossConstants.VOID_GOLEM_DISLODGE_SOUNDS))
                        elseif v37 ~= "Bhaa" then RandomUtil.fromList(unpack(GOLEM_DISLODGE_SOUNDS))
                        else nil

                    if v38 ~= "" and v38 then
                        AudioManager:playAudio(v38, {
                            position = v29.Position,
                            category = AudioCategory.GAMEPLAY
                        })
                    end
                end

                if v26 then
                    local v39 = p15.positionToDangerIndicator[p21]

                    if v39 then
                        task.delay(0.175, function() -- line: 258
                            -- upvalues: v39 (copy), GolemBossUtil (copy)
                            return GolemBossUtil:toggleBlockDangerIndicatorVisibility(v39, false)
                        end)
                    end
                end
            end

            for v40, v41 in p20 do
                v28(v41, v40 - 1, p20)
            end

            task.wait(v25 / 2)
        end

        for v42, v43 in p16 do
            v27(v43, v42 - 1, p16)
        end
    end)
end

function self.hideAllBlockDangerIndicators(p22) -- line: 275
    -- upvalues: v1 (copy), GolemBossUtil (copy)
    local v44 = v1.values(p22.positionToDangerIndicator)

    local function v45(p23) -- line: 277
        -- upvalues: GolemBossUtil (copy)
        GolemBossUtil:toggleBlockDangerIndicatorVisibility(p23, false)
    end

    for v46, v47 in v44 do
        local _ = v46 - 1

        GolemBossUtil:toggleBlockDangerIndicatorVisibility(v47, false)
    end
end

function self.vectorToRemoteFormat(_, p25) -- line: 284
    return "<Vector3> (" .. tostring(p25.X) .. ", " .. tostring(p25.Y) .. ", " .. tostring(p25.Z) .. ")"
end

function self.getBossClient(p26) -- line: 287
    return p26.bossClient
end

KnitClient.CreateController(self.new())

return nil
