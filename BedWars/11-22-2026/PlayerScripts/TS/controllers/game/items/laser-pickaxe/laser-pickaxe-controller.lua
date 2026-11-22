-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, BreakBlockDamageType = out.BlockEngine, out.BreakBlockDamageType
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, RandomUtil, AudioManager = out2.DeviceUtil, out2.GameQueryUtil, out2.RandomUtil, out2.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "LaserPickaxeController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "LaserPickaxe"
    p1.laserMaidMap = {}
    p1.laserOnMap = {}
    p1.laserOriginMap = {}
    p1.laserEndMap = {}
    p1.lastBlockDamageTimeMap = {}
    p1.damageBlockPositionMap = {}
    p1.shouldEmitPulseMap = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: BlockEngine (copy), BreakBlockDamageType (copy), MapUtil (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), SharedSyncEvents (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.LASER_PICKAXE, {
        sounds = {
            GameSound.LASER_PICKAXE_LOOP,
            GameSound.LASER_PICKAXE_CONTACT_LOOP,
            GameSound.LASER_PICKAXE_STONE_BREAK_1,
            GameSound.LASER_PICKAXE_STONE_BREAK_2,
            GameSound.LASER_PICKAXE_STONE_BREAK_3,
            GameSound.LASER_PICKAXE_STONE_BREAK_4,
            GameSound.LASER_PICKAXE_WOOD_BREAK_1,
            GameSound.LASER_PICKAXE_WOOD_BREAK_2,
            GameSound.LASER_PICKAXE_WOOD_BREAK_3,
            GameSound.LASER_PICKAXE_WOOD_BREAK_4,
            GameSound.LASER_PICKAXE_WOOL_BREAK_1,
            GameSound.LASER_PICKAXE_WOOL_BREAK_2,
            GameSound.LASER_PICKAXE_WOOL_BREAK_3,
            GameSound.LASER_PICKAXE_WOOL_BREAK_4
        }
    })
    SharedSyncEvents.BeforeAnimationPlayEvent:connect(function(p3) -- line: 62
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), ItemType (copy)
        local v3 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.itemType
        end

        if v3 == ItemType.LASER_PICKAXE then
            local t4 = {
                GameAnimationUtil:getAssetId(AnimationType.BREAK_BLOCK),
                GameAnimationUtil:getAssetId(AnimationType.PUNCH),
                GameAnimationUtil:getAssetId(AnimationType.FP_USE_ITEM),
                GameAnimationUtil:getAssetId(AnimationType.FP_WALK)
            }
            local animationAssetId = p3.animationAssetId

            if table.find(t4, animationAssetId) == nil then
                return
            end

            p3:setCancelled(true)
        end

        return nil
    end)
    ClientSyncEvents.DamageBlock:connect(function(p4) -- line: 79
        -- upvalues: p2 (copy), BlockEngine (copy), GameQueryUtil (copy), Players (copy), Workspace (copy), InventoryUtil (copy), getItemMeta (copy), default (copy)
        local v4 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if not (v4 and p2:isRelevantItem(v4)) then
            return nil
        end

        local v5 = getItemMeta(v4.itemType)
        local v6 = not v5

        if not v6 then
            local breakBlockRange = v5.breakBlockRange

            if breakBlockRange == 0 or breakBlockRange ~= breakBlockRange then
                breakBlockRange = false
            end

            v6 = not breakBlockRange
        end

        if v6 then
            return nil
        end

        local v7 = BlockEngine:getWorldPosition(p4.blockPosition)
        local Character = Players.LocalPlayer.Character

        if not Character or not Workspace.CurrentCamera then
            return nil
        end

        local v8 = RaycastParams.new()

        v8.FilterType = Enum.RaycastFilterType.Blacklist
        v8.FilterDescendantsInstances = { Character }

        local breakBlockRange = v5.breakBlockRange
        local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
        local v9 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction * breakBlockRange, v8)
        local LaserPickaxeStartSpinningFromClient = default.Client:Get("LaserPickaxeStartSpinningFromClient")
        local t5 = {
            laserIsOn = true
        }

        if v9 ~= nil then
            v9 = v9.Position
        end

        t5.targetBlockPos = if v9 ~= nil then v9 else v7
        LaserPickaxeStartSpinningFromClient:SendToServer(t5)
    end)
    default.Client:Get("LaserPickaxeStartSpinningFromServer"):Connect(function(p5) -- line: 124
        -- upvalues: p2 (copy), MapUtil (copy), Maid (copy)
        if p5.laserIsOn and p5.laserEndPoint then
            p2.damageBlockPositionMap[p5.player] = p5.laserEndPoint

            local v10 = p2.laserEndMap[p5.player]

            if v10 ~= nil then
                v10:PivotTo(CFrame.new(p5.laserEndPoint))
            end

            p2.lastBlockDamageTimeMap[p5.player] = time()
            p2.shouldEmitPulseMap[p5.player] = true
        end

        if p2.laserOnMap[p5.player] == p5.laserIsOn then
            return
        end

        if p5.laserIsOn then
            p2.laserOnMap[p5.player] = true

            local v11 = MapUtil.getOrCreate(p2.laserMaidMap, p5.player, Maid.new())

            p2.laserMaidMap[p5.player] = v11
            v11:GiveTask(function() -- line: 158
                -- upvalues: p5 (copy), p2 (copy)
                p2.laserOnMap[p5.player] = false
            end)
            p2.lastBlockDamageTimeMap[p5.player] = time()
            p2:startLaser(p5.player)
        else
            local v12 = p2.laserMaidMap[p5.player]

            if v12 ~= nil then
                v12:DoCleaning()
            end
        end
    end)
    ClientSyncEvents.DamageBlockEffect:connect(function(p6) -- line: 178
        -- upvalues: p2 (copy), BreakBlockDamageType (copy), RandomUtil (copy), AudioManager (copy), InventoryUtil (copy), getItemMeta (copy), GameSound (copy)
        if not p6.fromPlayer then
            return nil
        end

        local v13 = InventoryUtil.getHandItem(p6.fromPlayer)

        if not (v13 and p2:isRelevantItem(v13)) then
            return nil
        end

        local v14 = getItemMeta(p6.blockType)

        if v14 ~= nil then
            v14 = v14.block

            if v14 ~= nil then
                v14 = v14.breakType
            end
        end

        if not v14 then
            return nil
        end

        if v14 == BreakBlockDamageType.STONE then
            p6.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.LASER_PICKAXE_STONE_BREAK_1,
                GameSound.LASER_PICKAXE_STONE_BREAK_2,
                GameSound.LASER_PICKAXE_STONE_BREAK_3,
                GameSound.LASER_PICKAXE_STONE_BREAK_4
            })))
        elseif v14 == BreakBlockDamageType.WOOD then
            p6.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.LASER_PICKAXE_WOOD_BREAK_1,
                GameSound.LASER_PICKAXE_WOOD_BREAK_2,
                GameSound.LASER_PICKAXE_WOOD_BREAK_3,
                GameSound.LASER_PICKAXE_WOOD_BREAK_4
            })))
        elseif v14 == BreakBlockDamageType.WOOL then
            p6.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.LASER_PICKAXE_WOOL_BREAK_1,
                GameSound.LASER_PICKAXE_WOOL_BREAK_2,
                GameSound.LASER_PICKAXE_WOOL_BREAK_3,
                GameSound.LASER_PICKAXE_WOOL_BREAK_4
            })))
        end
    end)
end

function self.isRelevantItem(_, p8) -- line: 213
    -- upvalues: ItemType (copy)
    return p8.itemType == ItemType.LASER_PICKAXE
end

function self.onEnable(p9, _, _) -- line: 216
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    p9:setupYield(function() -- line: 218
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v15 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_IDLE, {
            looped = true
        })

        return function() -- line: 222
            -- upvalues: v15 (copy)
            if v15 ~= nil then
                v15:Stop()
            end
        end
    end)
end

function self.onDisable(_) -- line: 230
end

function self.startLaser(p13, p14) -- line: 232
    -- upvalues: MapUtil (copy), DeviceUtil (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), bindFirstPersonAttachment (copy), ItemType (copy), GameSound (copy), images (copy)
    local Character = p14.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v16 = MapUtil.getOrCreate(p13.laserMaidMap, p14, Maid.new())
    local t9 = {
        Transparency = 1,
        CanCollide = false,
        Anchored = false,
        Parent = Workspace
    }

    p13.laserOriginMap[p14] = make("Part", t9)

    local clone = ReplicatedStorage.Assets.Effects.LaserPickaxeHit:Clone()

    clone.Parent = Workspace
    p13.laserEndMap[p14] = clone
    v16:GiveTask(clone)

    local v17 = p13.laserOriginMap[p14]

    if not v17 then
        return nil
    end

    v16:GiveTask(v17)

    local v18 = p13.laserEndMap[p14]

    if not v18 then
        return nil
    end

    local Descendants = p14.Character:GetDescendants()

    local function v19(p15) -- line: 271
        return p15.Name == "LaserPickaxeBeamStartPart"
    end

    local v20

    for v21, v22 in Descendants do
        local _ = v21 - 1

        if v22.Name == "LaserPickaxeBeamStartPart" == true then
            v20 = v22
            break
        end

        v20 = nil
    end

    if v20 == nil then
        v20 = p14.Character.PrimaryPart
    end

    v17:PivotTo(v20:GetPivot())

    local v23 = p13.damageBlockPositionMap[p14]

    if v23 then
        v18:PivotTo(CFrame.new(v23))
    end

    local v24 = make("WeldConstraint", {
        Part0 = v17,
        Part1 = v20,
        Parent = p14.Character
    })

    p13.laserMaidMap[p14] = v16
    v16:GiveTask(v24)
    GameQueryUtil:setQueryIgnored(v17, true)
    GameQueryUtil:setQueryIgnored(v18, true)
    v18.Transparency = 1

    local v25 = make("Attachment", {
        Parent = v17
    })
    local v26 = make("Attachment", {
        Parent = v18
    })
    local v27 = if DeviceUtil.isMobileControls() then 3 else 1
    local v28 = make("Beam", {
        FaceCamera = true,
        Segments = 10,
        Brightness = 5,
        LightEmission = 1,
        TextureSpeed = 5,
        TextureLength = 0.8,
        Attachment0 = v25,
        Attachment1 = v26,
        Color = ColorSequence.new(Color3.fromRGB(255, 107, 38)),
        Transparency = NumberSequence.new(0),
        Width0 = v27 * 0.5,
        Width1 = v27 * 0.5,
        Parent = Workspace,
        Texture = images.weapons.laser_pickaxe.laser_pickaxe_beam_texture
    })

    v16:GiveTask(v28)

    if p14 == Players.LocalPlayer then
        v16:GiveTask(bindFirstPersonAttachment(v25, function(p16, p17) -- line: 332
            -- upvalues: make (copy), ItemType (copy)
            if p16.Name ~= ItemType.LASER_PICKAXE then
                return nil
            end

            local v30 = p16:FindFirstChild("LaserPickaxeBeamStartPart", true)

            if not (if v30 == nil then v30 else v30:IsA("BasePart")) then
                return nil
            end

            local v31 = make("Attachment", {
                CFrame = v30.PivotOffset,
                Parent = v30
            })

            p17:GiveTask(v31)

            return v31
        end, function(p18) -- line: 350
            -- upvalues: v28 (copy)
            v28.Attachment0 = p18

            return v28.Attachment0
        end))
    end

    v16:GiveTask((AudioManager:createAudioPlayer(GameSound.LASER_PICKAXE_LOOP, {
        name = "LaserSound",
        looping = true,
        volume = 0.3,
        rollOffMaxDistance = 25,
        play = true,
        parent = p14.Character.PrimaryPart
    })))
    v16:GiveTask((AudioManager:createAudioPlayer(GameSound.LASER_PICKAXE_LOOP, {
        name = "LaserContactSound",
        looping = true,
        volume = 0.2,
        rollOffMaxDistance = 25,
        play = true,
        parent = clone
    })))
    v16:GiveTask((RunService.Heartbeat:Connect(function() -- line: 373
        -- upvalues: p13 (copy), p14 (copy), v16 (copy), clone (copy), v17 (copy), v18 (copy), v28 (copy)
        local v32 = p13.damageBlockPositionMap[p14]
        local v33 = v17

        if v17 ~= nil then
            v33 = v17.Position
        end

        if not v33 or not v18 or not v32 then
            v28:Destroy()
            clone:Destroy()

            return nil
        end

        if v18 ~= nil then
            v18:PivotTo(CFrame.new(v32))
        end

        if p13.shouldEmitPulseMap[p14] then
            clone.Attachment.Specs:Emit(10)
            p13.shouldEmitPulseMap[p14] = false
        end

        local v34 = p13.lastBlockDamageTimeMap[p14]
        local v35, v36

        if v34 == 0 then
            v36 = false
        elseif v34 == v34 and v34 then
            v35 = v34
            v36 = true
        else
            v36 = false
        end

        if not v36 then
            v35 = 0
        end

        if time() - v35 > 0.25 then
            v16:DoCleaning()
        end
    end)))
end

KnitClient.CreateController(self.new())

return nil
