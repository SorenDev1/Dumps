-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager, WatchComponent = out.GameQueryUtil, out.RandomUtil, out.AudioManager, out.WatchComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local RewardCrateComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "crate", "reward-crate-component").RewardCrateComponent
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CrateConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-constants").CrateConstants
local getCrateItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-meta").getCrateItemMeta
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local CrateRewardTitle = RuntimeLib.import(script, script.Parent, "crate-reward-title").CrateRewardTitle
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "CrateController"
    end
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    p1.crateMaids = {}
end

function self.onStart(p2) -- line: 49
    -- upvalues: GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), WatchComponent (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), RewardCrateComponent (copy), getItemSkinMeta (copy), ItemUtil (copy), default (copy), CrateConstants (copy), getCrateItemMeta (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), CrateMeta (copy), GameSound (copy), EffectUtil (copy), CrateRewardTitle (copy), images (copy)
    WatchComponent(RewardCrateComponent, function(p3) -- line: 56
        -- upvalues: p2 (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), default (copy), CrateConstants (copy), CrateMeta (copy)
        local crateType = p3.attributes.crateType

        if not crateType then
            return nil
        end

        local v3 = CrateMeta[crateType]
        local v4 = Maid.new()

        p2.crateMaids[p3.instance] = v4

        if p3.attributes.owner == nil or p3.attributes.owner == Players.LocalPlayer.UserId then
            local v5 = make("Part", {
                Name = "PromptPart",
                Transparency = 1,
                CanCollide = false,
                CanQuery = false,
                Anchored = true,
                Size = Vector3.new(1, 1, 1),
                Position = p3.instance:GetPivot().Position + Vector3.new(0, 5, 0),
                Parent = p3.instance
            })
            local ProximityPromptController = KnitClient.Controllers.ProximityPromptController
            local t5 = {
                Name = "OpenCratePrompt"
            }
            local promptObjectLabel = p3.attributes.promptObjectLabel

            t5.ObjectText = if promptObjectLabel == nil then v3.displayName else promptObjectLabel

            local promptActionText = p3.attributes.promptActionText

            t5.ActionText = if promptActionText == nil then "Open Crate" else promptActionText
            t5.HoldDuration = 1.2
            t5.RequiresLineOfSight = false
            t5.MaxActivationDistance = CrateConstants.CRATE_MAX_ACTIVATION_DISTANCE
            t5.Parent = v5

            local v6 = ProximityPromptController:createProximityPrompt(t5)

            p3:setOpenCratePrompt(v6)
            v6.Triggered:Connect(function(_) -- line: 104
                -- upvalues: p3 (copy), v6 (copy), KnitClient (copy), default (copy), CrateConstants (copy)
                local altarId = p3.attributes.altarId

                if altarId ~= 0 and altarId == altarId and altarId then
                    KnitClient.Controllers.CrateAltarController:requestOpenCrate(p3.attributes.crateId, p3.attributes.altarId)
                else
                    default.Client:GetNamespace("RewardCrate"):Get("OpenRewardCrate"):SendToServer({
                        crateId = p3.attributes.crateId
                    })
                    v6.Enabled = false
                    task.delay(CrateConstants.CRATE_OPEN_DECAY_SECONDS, function() -- line: 115
                        -- upvalues: v6 (copy)
                        v6.Enabled = true
                    end)
                end
            end)
        end

        local connection

        connection = p3.instance.Destroying:Connect(function() -- line: 122
            -- upvalues: p3 (copy), connection (ref), p2 (copy)
            p2:cleanupCrate(p3.instance)
            connection:Disconnect()
        end)
    end)
    default.Client:GetNamespace("RewardCrate"):Get("CrateOpened"):Connect(function(p5) -- line: 128
        -- upvalues: p2 (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), make (copy), src (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), getItemSkinMeta (copy), ItemUtil (copy), CrateConstants (copy), getCrateItemMeta (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), GameSound (copy), EffectUtil (copy), CrateRewardTitle (copy), images (copy)
        local _, crateModel, reward, visualOverrides = p5.openingPlayer, p5.crateModel, p5.reward, p5.visualOverrides
        local rarity = reward.rarity

        if rarity == nil then
            rarity = CrateItemRarity.ONE_STAR
        end

        if if crateModel == nil then crateModel else crateModel.Parent then
            local v7 = Maid.new()

            task.delay(CrateConstants.CRATE_OPEN_DECAY_SECONDS, function() -- line: 147
                -- upvalues: v7 (copy)
                v7:DoCleaning()
            end)

            local v8 = getCrateItemMeta(reward.itemType)
            local t6 = {}

            for v9, v10 in v8.itemDisplay do
                t6[v9] = v10
            end

            local v11 = if visualOverrides == nil then visualOverrides else visualOverrides.itemDisplay

            if type(v11) == "table" then
                for v12, v13 in v11 do
                    t6[v12] = v13
                end
            end

            local v14 = p2.crateMaids[crateModel]

            if v14 ~= nil then
                v14:GiveTask(v7)
            end

            local v15 = GameAnimationUtil:playAnimation(crateModel, AnimationType.LUCKY_BOX_OPEN)

            if v15 then
                local v16 = AudioManager:playAudio(GameSound.LUCKY_BOX_OPEN, {
                    rollOffMinDistance = 30,
                    rollOffMaxDistance = 45,
                    position = crateModel:GetPivot().Position
                })

                v7:GiveTask(function() -- line: 180
                    -- upvalues: crateModel (copy), v16 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.LUCKY_BOX_CLOSE, {
                        rollOffMinDistance = 30,
                        rollOffMaxDistance = 45,
                        position = crateModel:GetPivot().Position
                    })

                    if v16 ~= nil then
                        v16:Stop()
                    end
                end)

                local PrimaryPart = crateModel.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart:FindFirstChild("neon")
                end

                if PrimaryPart then
                    PrimaryPart.Color = getCrateItemRarityMeta(rarity).gradient.colorTop
                    PrimaryPart.Transparency = 0

                    local PrimaryPart2 = PrimaryPart

                    v7:GiveTask(function() -- line: 200
                        -- upvalues: PrimaryPart2 (copy)
                        PrimaryPart2.Transparency = 1
                    end)
                end

                v7:GiveTask(function() -- line: 204
                    -- upvalues: v15 (copy)
                    return v15:Stop(0.75)
                end)
                v7:GiveTask(v15:GetMarkerReachedSignal("pause"):Connect(function() -- line: 207
                    -- upvalues: v15 (copy)
                    v15:AdjustSpeed(0)
                end))

                local glow_begin = v15:GetMarkerReachedSignal("glow_begin")
                local rarity2 = rarity

                v7:GiveTask(glow_begin:Connect(function() -- line: 210
                    -- upvalues: crateModel (copy), rarity2 (copy), AudioManager (copy), GameSound (copy)
                    local v17 = ({
                        GameSound.LUCKY_BOX_PREVIEW_COMMON,
                        GameSound.LUCKY_BOX_PREVIEW_UNCOMMON,
                        GameSound.LUCKY_BOX_PREVIEW_RARE,
                        GameSound.LUCKY_BOX_PREVIEW_EPIC,
                        GameSound.LUCKY_BOX_PREVIEW_LEGENDARY,
                        GameSound.LUCKY_BOX_PREVIEW_MYTHIC
                    })[rarity2 + 1]

                    if v17 ~= "" and v17 then
                        AudioManager:playAudio(v17, {
                            volumeMultiplier = 1.3,
                            rollOffMinDistance = 30,
                            rollOffMaxDistance = 45,
                            position = crateModel:GetPivot().Position
                        })
                    end
                end))
                v7:GiveTask(v15:GetMarkerReachedSignal("reveal_item"):Connect(function() -- line: 222
                    -- upvalues: crateModel (copy), visualOverrides (copy), v7 (copy), v8 (copy), t6 (copy), rarity2 (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), src (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), getItemSkinMeta (copy), ItemUtil (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), GameSound (copy), EffectUtil (copy), CrateRewardTitle (copy), images (copy)
                    local v18
                    local image = t6.image
                    local v19

                    if image == "" or not image then
                        if t6.itemType or t6.itemSkin then
                            local itemType = t6.itemType or getItemSkinMeta(t6.itemSkin).itemType
                            local clone = ItemUtil.createItemInstance(itemType, 1, t6.itemSkin):Clone()
                            local Descendants = clone:GetDescendants()

                            local function v20(p6) -- line: 259
                                -- upvalues: GameQueryUtil (copy)
                                return GameQueryUtil:setQueryIgnored(p6, true)
                            end

                            for v21, v22 in Descendants do
                                local _ = v21 - 1

                                GameQueryUtil:setQueryIgnored(v22, true)
                            end

                            v19 = clone:FindFirstChild("Handle")
                            v18 = v19
                            v19.Parent = Workspace

                            if rarity2 ~= CrateItemRarity.ONE_STAR then
                                for _, descendant in clone:GetDescendants() do
                                    if descendant:IsA("BasePart") and descendant.Transparency ~= 1 then
                                        for _, v23 in Enum.NormalId:GetEnumItems() do
                                            make("Texture", {
                                                Transparency = 0.7,
                                                Color3 = getCrateItemRarityMeta(rarity2).gradient.colorTop,
                                                Texture = images.ui.rewards.reward_crate_rarity_texture,
                                                Parent = descendant,
                                                Face = v23
                                            })
                                        end
                                    end
                                end
                            end
                        elseif t6.text then
                            v19 = make("Part", {
                                Transparency = 1,
                                CanCollide = false,
                                CanQuery = false,
                                Anchored = true,
                                Size = Vector3.new(1, 1, 1),
                                Position = crateModel:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0),
                                Parent = crateModel
                            })
                            v18 = v19

                            local t8 = {
                                MaxDistance = 60,
                                AlwaysOnTop = true,
                                DistanceLowerLimit = 25,
                                DistanceUpperLimit = 10,
                                Parent = v19,
                                Size = UDim2.fromOffset(40, 40)
                            }
                            local t9 = {
                                Size = UDim2.fromScale(1, 1)
                            }
                            local text = t6.text

                            t9.Text = if text ~= nil then text.richText else text

                            local text2 = t6.text

                            if text2 ~= nil then
                                text2 = text2.color
                            end

                            t9.TextColor3 = if text2 == nil then Color3.fromRGB(255, 255, 255) else text2

                            local text3 = t6.text

                            if text3 ~= nil then
                                text3 = text3.font
                            end

                            t9.Font = if text3 == nil then Enum.Font.LuckiestGuy else text3
                            t9.TextScaled = true
                            t9.RichText = true
                            t9.TextXAlignment = Enum.TextXAlignment.Center
                            t9.BackgroundTransparency = 1
                            t8.Children = { make("TextLabel", t9) }
                            make("BillboardGui", t8)
                        end
                    else
                        v19 = make("Part", {
                            Transparency = 1,
                            CanCollide = false,
                            CanQuery = false,
                            Anchored = true,
                            Size = Vector3.new(1, 1, 1),
                            Position = crateModel:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0),
                            Parent = crateModel
                        })
                        v18 = v19
                        make("BillboardGui", {
                            MaxDistance = 60,
                            AlwaysOnTop = true,
                            DistanceLowerLimit = 25,
                            DistanceUpperLimit = 25,
                            Parent = v19,
                            Size = UDim2.fromOffset(50, 50),
                            Children = {
                                make("ImageLabel", {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    ScaleType = Enum.ScaleType.Fit,
                                    Image = t6.image
                                })
                            }
                        })
                    end

                    v7:GiveTask(v19)

                    local v25 = ({
                        GameSound.LUCKY_BOX_REVEAL_COMMON,
                        GameSound.LUCKY_BOX_REVEAL_UNCOMMON,
                        GameSound.LUCKY_BOX_REVEAL_RARE,
                        GameSound.LUCKY_BOX_REVEAL_EPIC,
                        GameSound.LUCKY_BOX_REVEAL_LEGENDARY,
                        GameSound.LUCKY_BOX_REVEAL_MYTHIC
                    })[rarity2 + 1]

                    if v25 ~= "" and v25 then
                        AudioManager:playAudio(v25, {
                            rollOffMinDistance = 30,
                            rollOffMaxDistance = 45,
                            position = crateModel:GetPivot().Position
                        })
                    end

                    local v26 = AudioManager:playAudio(GameSound.LUCKY_BOX_SHIMMER, {
                        rollOffMinDistance = 30,
                        rollOffMaxDistance = 45,
                        looped = true,
                        position = crateModel:GetPivot().Position
                    })

                    v7:GiveTask(function() -- line: 359
                        -- upvalues: v26 (copy)
                        local v27 = v26

                        if v26 ~= nil then
                            v27 = v26:Stop()
                        end

                        return v27
                    end)

                    local v28 = make("Part", {
                        Transparency = 1,
                        CanCollide = false,
                        CanQuery = false,
                        Anchored = true,
                        Size = Vector3.new(1, 1, 1),
                        Position = crateModel:GetPrimaryPartCFrame().Position + Vector3.new(0, 7.5, 0),
                        Parent = crateModel
                    })

                    v7:GiveTask(v28)

                    local t12 = {
                        AlwaysOnTop = true,
                        MaxDistance = 60,
                        Size = UDim2.fromScale(6, 3)
                    }
                    local t13 = {}
                    local v29 = #t13
                    local v30 = visualOverrides

                    if visualOverrides ~= nil then
                        v30 = visualOverrides.displayName
                    end

                    if v30 == nil then
                        v30 = v8.displayName
                    end

                    local t14 = {
                        itemDisplayName = v30,
                        itemRarity = rarity2
                    }

                    t13[v29 + 1] = src.createElement(CrateRewardTitle, t14)
                    src.mount(src.createElement("BillboardGui", t12, t13), v28, "CrateRewardTitle")

                    local id = getCrateItemRarityMeta(rarity2).id
                    local v31 = ReplicatedStorage.Assets.Effects.CrateItemParticles:FindFirstChild(id)

                    if v31 ~= nil then
                        v31 = v31:Clone()
                    end

                    if v31 ~= nil then
                        v31 = v31:GetChildren()
                    end

                    if v31 ~= nil and #v31 ~= 0 then
                        for _, v32 in v31 do
                            v32.Parent = v19
                            v7:GiveTask(EffectUtil:enableInstanceEffect(v32))
                        end
                    end

                    local PrimaryPartCFrame = crateModel:GetPrimaryPartCFrame()
                    local v33 = CFrame.Angles(-0.5235987755982988, 0, 0.7853981633974483)
                    local v34 = (PrimaryPartCFrame + Vector3.new(0, 5, 0)) * v33

                    v19.CFrame = v34
                    v19.Anchored = true

                    local effects = crateModel:FindFirstChild("effects")

                    if effects ~= nil then
                        effects = effects:FindFirstChild(id)
                    end

                    if effects then
                        v7:GiveTask(EffectUtil:enableInstanceEffect(effects))
                    end

                    local v35 = false
                    local n1 = 0

                    while true do
                        if v35 then
                            n1 += 1
                        else
                            v35 = true
                        end

                        if n1 < 1 then
                            task.delay(n1 * 0.4, function() -- line: 449
                                -- upvalues: id (copy), crateModel (copy), v7 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
                                local effects = crateModel:FindFirstChild("effects")

                                if effects ~= nil then
                                    effects = effects:FindFirstChild("firework")

                                    if effects ~= nil then
                                        effects = effects:FindFirstChild(id)
                                    end
                                end

                                if not effects then
                                    return nil
                                end

                                local clone = effects:Clone()

                                clone.Name = "PlayingEffect"
                                clone.Parent = effects.Parent
                                v7:GiveTask(clone)
                                task.delay(3, function() -- line: 466
                                    -- upvalues: clone (copy)
                                    clone:Destroy()
                                end)
                                EffectUtil:playInstanceEffects({
                                    clone
                                })

                                local t15 = {}

                                for _, descendant in clone:GetDescendants() do
                                    if descendant:IsA("ParticleEmitter") then
                                        table.insert(t15, descendant)
                                    end
                                end

                                task.delay(0.15, function() -- line: 477
                                    -- upvalues: t15 (copy)
                                    local function v36(p7) -- line: 478
                                        p7.TimeScale = 0.05

                                        local Color = p7.Color
                                        local t16 = {}
                                        local Keypoints = Color.Keypoints

                                        local function v37(p8) -- line: 483
                                            -- upvalues: t16 (copy)
                                            local t17 = { p8.Value:ToHSV() }
                                            local v38 = Color3.fromHSV(t17[1], t17[2] / 1.5, 1 - (1 - t17[3]) / 1.5)

                                            table.insert(t16, (ColorSequenceKeypoint.new(p8.Time, v38)))
                                        end

                                        for v40, v41 in Keypoints do
                                            v37(v41, v40 - 1, Keypoints)
                                        end

                                        p7.Color = ColorSequence.new(t16)
                                        task.delay(0.18, function() -- line: 493
                                            -- upvalues: p7 (copy), Color (copy)
                                            p7.Color = Color
                                            p7.TimeScale = 1
                                        end)
                                    end

                                    for v42, v43 in t15 do
                                        v36(v43, v42 - 1, t15)
                                    end
                                end)
                                task.delay(0.4, function() -- line: 502
                                    -- upvalues: crateModel (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
                                    AudioManager:playAudio(RandomUtil.fromList(GameSound.FIREWORK_CRACKLE_1, GameSound.FIREWORK_CRACKLE_2, GameSound.FIREWORK_CRACKLE_3), {
                                        volumeMultiplier = 0.5,
                                        rollOffMinDistance = 30,
                                        rollOffMaxDistance = 45,
                                        position = crateModel:GetPivot().Position
                                    })
                                end)
                            end)
                            continue
                        end

                        break
                    end

                    if effects then
                        for _, descendant in effects:GetDescendants() do
                            if descendant:IsA("Beam") then
                                if not descendant.Attachment0 then
                                    descendant.Attachment0 = v19:FindFirstChild("A1.1")
                                end

                                if not descendant.Attachment1 then
                                    descendant.Attachment1 = v19:FindFirstChild("A1.1")
                                end
                            end
                        end
                    end

                    local n2 = 0

                    v7:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 528
                        -- upvalues: v18 (ref), v34 (copy), n2 (ref)
                        n2 += p9

                        local v46 = Vector3.new(0, math.sin(n2 * 3.141592653589793 / 2) * 0.75, 0)

                        v18.CFrame = v34 + v46
                    end))
                end))

                return
            end

            v7:DoCleaning()
        end

        return nil
    end)
end

function self.cleanupCrate(p10, p11) -- line: 537
    local v48 = p10.crateMaids[p11]

    if v48 ~= nil then
        v48:DoCleaning()
    end
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/reward-crate/crate-controller@CrateController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    CrateController = self
}
