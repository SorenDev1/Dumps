-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local FlyingLuckyBlockUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "flying-lucky-block", "flying-lucky-block-util").FlyingLuckyBlockUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "FlyingLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyingLuckyBlockController"
    p1.partMap = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), getItemMeta (copy), ItemUtil (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("FlyingLuckyBlockDestroy"):Connect(function(p3) -- line: 48
        -- upvalues: p2 (copy), Flamework (copy)
        local v3 = p2.partMap[p3.uuid]

        if v3 ~= nil then
            v3:Destroy()
        end

        p2.partMap[p3.uuid] = nil
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. p3.uuid)
    end)
    default.Client:Get("FlyingLuckyBlockCreate"):Connect(function(p4) -- line: 61
        -- upvalues: p2 (copy)
        p2:initializeFlyingLuckyBlock(p4.uuid, p4.serverInstance, p4.spawnPosition, p4.endPosition, p4.perchPosition, p4.height, p4.spawning, p4.direction)
    end)
    default.Client:Get("FlyingLuckyBlockBreak"):Connect(function() -- line: 65
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.LUCKY_BLOCK_BREAK)
    end)
    default.Client:Get("FlyingLuckyBlockReceiveItem"):Connect(function(p5) -- line: 69
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), GameSound (copy)
        local Character = p5.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        for _, v4 in p5.drops do
            local _math = math
            local amount = v4.amount

            if amount == nil then
                amount = 1
            end

            local v6 = math.min(_math.floor(amount), 4)
            local v7 = ReplicatedStorage:WaitForChild("Items", 10)

            if v7 then
                local v8 = v7:WaitForChild(v4.item, 10)

                if v8 then
                    local v9 = ItemUtil.cloneItemIntoModel(v8)
                    local blockWorldPos = p5.blockWorldPos
                    local n1 = 0
                    local n2 = 0
                    local v10 = false

                    while true do
                        if v10 then
                            n2 += 1
                        else
                            v10 = true
                        end

                        if n2 < v6 then
                            local spawn = task.spawn
                            local Character2 = Character

                            spawn(function() -- line: 110
                                -- upvalues: p5 (copy), v4 (copy), v9 (copy), blockWorldPos (copy), n1 (ref), Character2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), getItemMeta (copy), GameSound (copy)
                                RuntimeLib.Promise.delay(math.random() * 0.2):await()
                                KnitClient2.Controllers.ReceiveItemEffectController:playEffect(v9, blockWorldPos, function() -- line: 112
                                    -- upvalues: Character2 (copy)
                                    return Character2.CFrame
                                end, 0.5 + math.random() * 0.2):andThen(function(p6) -- line: 115
                                    -- upvalues: p5 (copy), v4 (copy), n1 (ref), Character2 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), getItemMeta (copy), GameSound (copy)
                                    if not p6 then
                                        return
                                    end

                                    local v11 = AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP, {
                                        volumeMultiplier = 0.8,
                                        position = if p5.player == Players.LocalPlayer then nil else Character2.Position
                                    })

                                    if v11 then
                                        local v12 = n1

                                        n1 += 1
                                        v11:setProperty("PlaybackSpeed", v12 / 50 + 1)
                                    end

                                    local pickUpOverlaySound = getItemMeta(v4.item).pickUpOverlaySound
                                    local AudioManager2, t5, Position, v13

                                    if pickUpOverlaySound == "" then
                                        v13 = true
                                    elseif pickUpOverlaySound then
                                        AudioManager2 = AudioManager
                                        t5 = {
                                            volumeMultiplier = 0.9
                                        }

                                        if p5.player ~= Players.LocalPlayer then
                                            Position = Character2.Position
                                        end

                                        v13 = false
                                    else
                                        v13 = true
                                    end

                                    if v13 then
                                        return
                                    end

                                    t5.position = Position
                                    t5.category = AudioCategory.GAMEPLAY

                                    local v14 = AudioManager2:playAudio(pickUpOverlaySound, t5)

                                    if v14 then
                                        local v15 = n1

                                        n1 += 1
                                        v14:setProperty("PlaybackSpeed", v15 / 50 + 1)
                                    end
                                end)
                            end)
                            continue
                        end

                        break
                    end
                end
            end
        end
    end)
end

self.initializeFlyingLuckyBlock = RuntimeLib.async(function(p7, p8, p9, p10, p11, p12, p13, p14, _) -- line: 150
    -- upvalues: FlyingLuckyBlockUtil (copy)
    local v17 = Vector3.new(p12.X, p13, p12.Z)

    if p14 then
        local v18 = p7:createFlyingLuckyBlockModel(p10, p10, p11, p9, p8)

        p7.partMap[p8] = v18
        FlyingLuckyBlockUtil.moveFlyingLuckyBlock(v18, v17, false)
        FlyingLuckyBlockUtil.moveFlyingLuckyBlock(v18, p12, true)
        v18:Destroy()
    else
        local v19 = p7:createFlyingLuckyBlockModel(p12, p10, p11, p9, p8)

        p7.partMap[p8] = v19
        FlyingLuckyBlockUtil.moveFlyingLuckyBlock(v19, v17, true)
        FlyingLuckyBlockUtil.moveFlyingLuckyBlock(v19, p11, false)
        v19:Destroy()
    end
end)

function self.createFlyingLuckyBlockModel(p16, p17, p18, p19, p20, p21) -- line: 176
    -- upvalues: RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
    local v20 = ReplicatedStorage.Assets.Blocks:FindFirstChild(ItemType.FLYING_LUCKY_BLOCK)

    if v20 ~= nil then
        v20 = v20:Clone()
    end

    v20.Parent = Workspace
    v20:SetAttribute("NoNametag", true)
    v20:PivotTo(CFrame.new(p18, p19))

    local Rotation = v20:GetPivot().Rotation

    v20:PivotTo(CFrame.new(p17) * Rotation)

    local Root = v20:FindFirstChild("Root")

    if Root ~= nil then
        Root = Root:FindFirstChild("Wings")
    end

    if Root ~= nil then
        Root = Root:WaitForChild("AnimationController", 3)
    end

    if Root ~= nil then
        Root = Root:WaitForChild("Animator", 3)
    end

    if not (if Root == nil then Root else Root:IsA("Animator")) then
        Root = nil
    end

    if Root then
        local v21 = GameAnimationUtil:playAnimation(Root, AnimationType.FLYING_LUCKY_BLOCK_FLAP)

        if v21 ~= nil then
            v21:AdjustSpeed(0.5)
        end

        if v21 ~= nil then
            local DidLoop = v21.DidLoop
            local v22 = v20

            DidLoop:Connect(function() -- line: 220
                -- upvalues: v22 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(RandomUtil.fromList(GameSound.FLYING_LUCKY_BLOCK_WING_FLAP_1, GameSound.FLYING_LUCKY_BLOCK_WING_FLAP_2), {
                    volumeMultiplier = 0.5,
                    position = v22:GetPivot().Position
                })
            end)
        end
    end

    p16:createEntityHealthbar(p21, v20, p20, nil, 60)

    return v20
end

function self.createEntityHealthbar(_, p23, p24, p25, p26, p27) -- line: 232
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. p23
    }, {
        hpBarOffset = Vector3.new(0, 3.5, 0),
        gameEntity = p24,
        serverInstance = p25,
        barColor = p26,
        maxDistance = p27
    }, nil, p24)
end

KnitClient.CreateController(self.new())

return nil
