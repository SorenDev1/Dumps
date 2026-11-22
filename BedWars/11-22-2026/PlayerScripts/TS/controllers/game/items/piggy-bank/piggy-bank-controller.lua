-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, RandomUtil = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.RandomUtil
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "util", "get-team-for-block").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PiggyBankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "piggy-bank", "piggy-bank-util").PiggyBankUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local PiggyBankTitle = RuntimeLib.import(script, script.Parent, "piggy-bank-title").PiggyBankTitle
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "PiggyBankController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PiggyBankController"
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: BlockEngineClientEvents (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), PiggyBankUtil (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy), PiggyBankTitle (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.DamageBlock:connect(function(p3) -- line: 53
        -- upvalues: RandomUtil (copy), make (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy)
        task.spawn(function() -- line: 54
            -- upvalues: p3 (copy), RandomUtil (copy), make (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy)
            if p3.blockType ~= ItemType.PINATA then
                return nil
            end

            local blockInstance = p3.blockInstance

            if blockInstance ~= nil then
                blockInstance = blockInstance:FindFirstChild("Rig")

                if blockInstance ~= nil then
                    blockInstance = blockInstance:FindFirstChild("AnimationController")
                end
            end

            if not blockInstance then
                return nil
            end

            GameAnimationUtil:playAnimation((if blockInstance == nil then blockInstance else blockInstance:FindFirstChild("Animator")) or make("Animator", {
                Parent = blockInstance
            }), RandomUtil.fromList(AnimationType.PINATA_HIT_1, AnimationType.PINATA_HIT_2))
        end)
    end)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.PINATA, {
        sounds = {
            GameSound.PINATA_POP_1,
            GameSound.PINATA_POP_2,
            GameSound.PINATA_POP_3,
            GameSound.PINATA_POP_4,
            GameSound.PINATA_HIT_1,
            GameSound.PINATA_HIT_2,
            GameSound.PINATA_HIT_3,
            GameSound.PINATA_STAGE_INCREASE
        }
    })
    WatchCollectionTag("piggy-bank", function(p4) -- line: 85
        -- upvalues: ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), src2 (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), PiggyBankUtil (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), PiggyBankTitle (copy)
        local Coin = p4:GetAttribute("Coin")
        local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Add Candy",
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            Parent = p4,
            ObjectText = "Holding " .. tostring(Coin) .. " Candy",
            ClickablePrompt = DeviceUtil.isMobileControls()
        })
        local v5 = Maid.new()

        p4.AncestryChanged:Connect(function() -- line: 96
            -- upvalues: p4 (copy), v5 (copy)
            if p4.Parent then
                return nil
            end

            v5:DoCleaning()
        end)

        local v6 = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            Anchored = true,
            Size = Vector3.new(1, 1, 1),
            Position = p4.Position + Vector3.new(0, 3.5, 0),
            Parent = Workspace,
            Name = "PiggyBankTitle"
        })

        v5:GiveTask(v6)

        local function v7() -- line: 118
            -- upvalues: p4 (copy), make (copy)
            local v8 = p4

            if p4 ~= nil then
                v8 = p4:FindFirstChild("Rig")

                if v8 ~= nil then
                    v8 = v8:FindFirstChild("AnimationController")
                end
            end

            return if v8 then (if v8 == nil then v8 else v8:FindFirstChild("Animator")) or make("Animator", {
                Parent = v8
            }) else nil
        end

        local v9 = Maid.new()

        v5:GiveTask(v9)

        local n1 = 0

        local function v10() -- line: 145
            -- upvalues: p4 (copy), v4 (copy), v6 (copy), v7 (copy), v9 (copy), n1 (ref), ColorUtil (copy), AudioManager (copy), src2 (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), PiggyBankUtil (copy), GameSound (copy), PiggyBankTitle (copy)
            local Coin = p4:GetAttribute("Coin")

            v4.ObjectText = "Holding " .. tostring(Coin) .. " Candy"

            if Coin ~= nil then
                v9:DoCleaning()

                local t5 = {
                    AlwaysOnTop = true,
                    MaxDistance = 40,
                    Size = UDim2.fromScale(5, 2.5)
                }
                local t6 = {}
                local v11 = #t6
                local t7 = {
                    coins = Coin
                }
                local v12 = default(p4)

                if v12 ~= nil then
                    v12 = v12.color
                end

                t7.color = if v12 == nil then ColorUtil.WHITE else v12
                t6[v11 + 1] = src2.createElement(PiggyBankTitle, t7)

                local PiggyBankTitle2 = src2.mount(src2.createElement("BillboardGui", t5, t6), v6, "PiggyBankTitle")

                v9:GiveTask(function() -- line: 172
                    -- upvalues: PiggyBankTitle2 (copy), src2 (copy)
                    src2.unmount(PiggyBankTitle2)
                end)
            end

            if Coin == nil then
                Coin = 0
            end

            local v13 = PiggyBankUtil:getStageFromCoins(Coin)

            if n1 ~= v13 then
                AudioManager:playAudio(GameSound.PINATA_STAGE_INCREASE, {
                    position = p4.Position
                })
            end

            n1 = v13

            local Rig = p4:FindFirstChild("Rig")

            if Rig ~= nil then
                Rig = Rig:FindFirstChild("RootPart")
            end

            if if Rig == nil then Rig else Rig:IsA("BasePart") then
                local IdleSound = Rig:FindFirstChild("IdleSound")

                if not IdleSound and v13 > 0 then
                    IdleSound = AudioManager:playAudioPlayer(GameSound.PINATA_AMBIENT_LOOP, {
                        looped = true,
                        parent = Rig
                    })
                end

                if IdleSound then
                    IdleSound.Name = "IdleSound"
                    IdleSound.Volume = 0.2 + v13 * 0.15
                    AudioManager:setSpatialAttenuation(IdleSound, {
                        minDistance = 3,
                        maxDistance = v13 * 4 * 3
                    })
                end
            end

            local v14 = p4

            if p4 ~= nil then
                v14 = p4:FindFirstChild("Rig")

                if v14 ~= nil then
                    v14 = v14:FindFirstChild("torso_mesh")

                    if v14 ~= nil then
                        v14 = v14:FindFirstChild("Glow")
                    end
                end
            end

            if v14 and v13 > 0 then
                for _, child in v14:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = true
                        child.Rate = v13
                    end
                end
            end

            local v15 = v7()
            local t8 = {
                AnimationType.PINATA_IDLE_1,
                AnimationType.PINATA_IDLE_2,
                AnimationType.PINATA_IDLE_3
            }

            if not v15 then
                return
            end

            local v16 = t8[v13]
            local v17 = true

            for _, v18 in v15:GetPlayingAnimationTracks() do
                for _, v20 in {
                        AnimationType.PINATA_IDLE_1,
                        AnimationType.PINATA_IDLE_2,
                        AnimationType.PINATA_IDLE_3
                    } do
                    local v21 = GameAnimationUtil:getAssetId(v20)
                    local Animation = v18.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    if v21 == Animation then
                        if v20 == v16 then
                            v17 = false
                        else
                            v18:Stop()
                        end
                    end
                end
            end

            local v22 = v17 and v16

            if v22 ~= 0 and v22 == v22 and v22 then
                GameAnimationUtil:playAnimation(v15, v16)
            end
        end

        p4:GetAttributeChangedSignal("Coin"):Connect(function() -- line: 270
            -- upvalues: v10 (copy)
            v10()
        end)
        v10()
        v4.Triggered:Connect(function(p5) -- line: 274
            -- upvalues: p4 (copy), v7 (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy)
            if not InventoryUtil.hasEnough(p5, ItemType.CANDY, 1) then
                return nil
            end

            local v23 = v7()

            if v23 then
                GameAnimationUtil:playAnimation(v23, AnimationType.PINATA_FEED)
            end

            AudioManager:playAudio(GameSound.PINATA_DEPOSIT_CANDY)
            default2.Client:Get("DepositCoins"):CallServer(p4)
        end)
    end)
    default2.Client:Get("PiggyBankIncrement"):Connect(function(p6) -- line: 286
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "KitPigsyIncrementResource",
            progress = {
                coin = p6.coin
            }
        })
    end)
    default2.Client:Get("PiggyBankPop"):Connect(function(p7) -- line: 294
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), PiggyBankUtil (copy), GameSound (copy), EffectUtil (copy)
        local v24 = PiggyBankUtil:getStageFromCoins(p7.coins)
        local v26 = math.clamp(v24 - 1, 0, 2)
        local v27 = ReplicatedStorage.Assets.Effects.Pinata:FindFirstChild("PopStage" .. tostring(v26))

        if v27 ~= nil then
            v27 = v27:Clone()
        end

        if if v27 == nil then v27 else v27:IsA("BasePart") then
            v27.Position = p7.position
            v27.Parent = Workspace
            EffectUtil:playEffects({
                v27
            }, nil, {
                destroyAfterSec = 4
            })
        end

        AudioManager:playAudio(({
            GameSound.PINATA_POP_1,
            GameSound.PINATA_POP_2,
            GameSound.PINATA_POP_3,
            GameSound.PINATA_POP_4
        })[v24 + 1], {
            position = p7.position,
            category = AudioCategory.EFFECTS
        })

        local awardedPlayer = p7.awardedPlayer

        if awardedPlayer ~= nil then
            awardedPlayer = awardedPlayer.Character
        end

        local v28 = PiggyBankUtil:getRewardsFromCoins(p7.coins)

        KnitClient.Controllers.ReceiveItemEffectController:playEffectForItems(v28, p7.position, function() -- line: 324
            -- upvalues: p7 (copy), awardedPlayer (ref)
            local awardedPlayer2 = p7.awardedPlayer

            if awardedPlayer2 ~= nil then
                awardedPlayer2 = awardedPlayer2.Character
            end

            if awardedPlayer2 ~= awardedPlayer then
                return nil
            end

            if awardedPlayer2 ~= nil then
                awardedPlayer2 = awardedPlayer2.PrimaryPart

                if awardedPlayer2 ~= nil then
                    awardedPlayer2 = awardedPlayer2.CFrame
                end
            end

            return awardedPlayer2
        end, p7.awardedPlayer == Players.LocalPlayer and "PlayLocally" or "PlayGlobally")
    end)
end

KnitClient.CreateController(self.new())

return nil
