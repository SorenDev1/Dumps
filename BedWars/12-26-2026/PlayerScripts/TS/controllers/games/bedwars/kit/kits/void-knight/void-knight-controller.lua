-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ConstantManager, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.ConstantManager, out.GameQueryUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-knight-balance")
local getVoidKnightDefinitionForTier, VoidKnightBalance = v2.getVoidKnightDefinitionForTier, v2.VoidKnightBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local VoidKnightNotification = RuntimeLib.import(script, script.Parent, "ui", "void-knight-notification").VoidKnightNotification
local VoidKnightSidebar = RuntimeLib.import(script, script.Parent, "ui", "void-knight-progression-ui").VoidKnightSidebar
local v3 = ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(-15, 15),
    P1ZRange = NumberRange.new(0, 0)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "VoidKnightController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 53
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 57
    -- upvalues: VoidKnightBalance (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.VOID_KNIGHT)
    p1.Name = "VoidKnightController"
    p1.random = Random.new()
    p1.currentProgress = 0
    p1.currentKills = 0
    p1.currentTier = VoidKnightBalance.ProgressTiers.BASE
end

function self.KnitStart(p2) -- line: 65
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 68
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
    p3:mountSidebarUI(p4)
    p4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.TierAttribute):Connect(function() -- line: 70
        -- upvalues: p3 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)
        local v6, v7

        if Attribute == VoidKnightBalance.ProgressTiers.BASE then
            v7 = true
        elseif Players.LocalPlayer.Character then
            local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer.Character)].void_knight

            if void_knight then
                v6 = void_knight.levelUpSounds
            else
                v6 = {
                    GameSound.VOID_KNIGHT_LEVEL_UP_1,
                    GameSound.VOID_KNIGHT_LEVEL_UP_2,
                    GameSound.VOID_KNIGHT_LEVEL_UP_3,
                    GameSound.VOID_KNIGHT_LEVEL_UP_4
                }
            end

            v7 = false
        else
            v7 = true
        end

        if v7 then
            return nil
        end

        AudioManager:playAudio(v6[Attribute - 1 + 1], {
            position = nil,
            volumeMultiplier = 1.2,
            category = AudioCategory.EFFECTS
        })
        p3:sendTierNotifications(getVoidKnightDefinitionForTier(Attribute), Attribute)

        local progressionRequirements = getVoidKnightDefinitionForTier(Attribute).progressionRequirements

        if progressionRequirements and progressionRequirements.resourceType == ItemType.EMERALD then
            local consumeIronRef = p3.consumeIronRef

            if consumeIronRef ~= nil then
                consumeIronRef.Destroy()
            end

            if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()[AbilityId.VOID_KNIGHT_CONSUME_EMERALD] ~= nil then
                return nil
            end

            local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local VOID_KNIGHT_CONSUME_EMERALD = AbilityId.VOID_KNIGHT_CONSUME_EMERALD
            local t4 = {}

            for v10, v11 in AbilityMeta[AbilityId.VOID_KNIGHT_CONSUME_EMERALD].triggerConfig do
                t4[v10] = v11
            end

            v9:enableAbility(VOID_KNIGHT_CONSUME_EMERALD, t4):andThen(function(p5) -- line: 104
                -- upvalues: p3 (copy)
                p3.consumeEmeraldRef = p5
            end)
        end

        if getVoidKnightDefinitionForTier(p3.currentTier).unlocksAscendancy then
            local consumeIronRef = p3.consumeIronRef

            if consumeIronRef ~= nil then
                consumeIronRef.Destroy()
            end

            local consumeEmeraldRef = p3.consumeEmeraldRef

            if consumeEmeraldRef ~= nil then
                consumeEmeraldRef.Destroy()
            end

            local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local VOID_KNIGHT_ASCEND = AbilityId.VOID_KNIGHT_ASCEND
            local t5 = {}

            for v13, v14 in AbilityMeta[AbilityId.VOID_KNIGHT_ASCEND].triggerConfig do
                t5[v13] = v14
            end

            v12:enableAbility(VOID_KNIGHT_ASCEND, t5)
        end
    end))
end

function self.onAbilityUsed(p6, p7, p8) -- line: 129
    -- upvalues: Players (copy), AbilityId (copy)
    if p8:isCancelled() then
        return nil
    end

    if p7 == Players.LocalPlayer.Character then
        local ability = p8.ability

        if ability == AbilityId.VOID_KNIGHT_CONSUME_IRON then
            p6:onConsumeIron(p7, p8)
        elseif ability == AbilityId.VOID_KNIGHT_CONSUME_EMERALD then
            p6:onConsumeEmerald(p7, p8)
        elseif ability == AbilityId.VOID_KNIGHT_ASCEND then
            p6:onAscend(p7, true)
        end

        return
    end

    p6:onAbilityUsedByNonLocalPlayer(p7, p8.ability)

    return nil
end

function self.onKitLocalDeactivated(_) -- line: 153
end

function self.onKitReplicationActivated(_, _) -- line: 155
end

function self.onKitReplicationDeactivated(_) -- line: 157
end

function self.onInnateAbilityEnabled(p13, _, p15) -- line: 159
    p13.consumeIronRef = p15
end

function self.onAbilityUsedByNonLocalPlayer(p16, p17, p18) -- line: 162
    -- upvalues: AnimationUtil (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p18 ~= AbilityId.VOID_KNIGHT_CONSUME_IRON and p18 ~= AbilityId.VOID_KNIGHT_CONSUME_EMERALD then
        if p18 == AbilityId.VOID_KNIGHT_ASCEND then
            p16:onAscend(p17, false)
        end
    else
        AnimationUtil:playAnimation(p17, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
            looped = false
        })
    end
end

function self.enableAscensionParticles(_, p20, p21) -- line: 180
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p20)
    local v15 = p20:WaitForChild("UpperTorso", 5)

    if not v15 then
        if not ((not PlayerFromCharacter or PlayerFromCharacter.Character == p20) and p20:IsDescendantOf(Workspace)) then
            return nil
        end

        default.Warn("Timed out waiting for " .. p20:GetFullName() .. ".UpperTorso")

        return nil
    end

    local v16 = v15:WaitForChild("AscensionEffect", 3)

    if not v16 then
        return
    end

    local Descendants = v16:GetDescendants()

    local function v17(p22) -- line: 193
        if p22:IsA("ParticleEmitter") then
            return p22
        end
    end

    local t6 = {}
    local n1 = 0

    for v18, v19 in Descendants do
        local _ = v18 - 1
        local v20 = if v19:IsA("ParticleEmitter") then v19 else nil

        if v20 ~= nil then
            n1 += 1
            t6[n1] = v20
        end
    end

    for v21, v22 in t6 do
        local _ = v21 - 1

        v22.Enabled = p21
    end
end

function self.onAscend(_, p24, p25) -- line: 218
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p24)].void_knight

    AudioManager:playAudio(if void_knight then void_knight.ascendSound else GameSound.VOID_KNIGHT_ASCEND, {
        volumeMultiplier = 1.3,
        position = if p25 then nil else p24:GetPivot().Position,
        category = AudioCategory.EFFECTS
    })
end

function self.onConsumeIron(p26, p27, p28) -- line: 228
    -- upvalues: default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
    p26:playConsumeEffectsOnCharacter(p27)

    local Position = p28.userCharacter:GetPivot().Position

    task.spawn(function() -- line: 231
        -- upvalues: p26 (copy), p28 (copy), Position (copy), default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
        local n2 = 0
        local v25 = false

        while true do
            if v25 then
                n2 += 1
            else
                v25 = true
            end

            if not (n2 < VoidKnightBalance.IronPerConsume) then
                break
            end

            local v26 = ReplicatedStorage:WaitForChild("Items", 10)

            if v26 then
                local v27 = v26:WaitForChild(ItemType.IRON, 10)

                if v27 then
                    local v28 = ItemUtil.cloneItemIntoModel(v27)

                    task.spawn(function() -- line: 256
                        -- upvalues: v28 (copy), p26 (copy), p28 (copy), Position (copy)
                        p26:playItemConsumeEffect(v28, Position, function() -- line: 257
                            -- upvalues: p28 (copy)
                            return p28.userCharacter:GetPivot()
                        end, 1)
                    end)
                else
                    default.Warn("Timed out waiting for " .. v26:GetFullName() .. "." .. ItemType.IRON)
                end
            else
                default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")
            end
        end
    end)
end

function self.playConsumeEffectsOnCharacter(_, p30) -- line: 265
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local void_knight = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p30)].void_knight

    AnimationUtil:playAnimation(p30, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
        looped = false
    })
    AudioManager:playAudio(if void_knight then void_knight.consumeSound else GameSound.VOID_KNIGHT_CONSUME, {
        position = nil,
        category = AudioCategory.EFFECTS
    })
end

function self.onConsumeEmerald(p31, p32, p33) -- line: 276
    -- upvalues: default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
    p31:playConsumeEffectsOnCharacter(p32)

    local Position = p33.userCharacter:GetPivot().Position

    task.spawn(function() -- line: 279
        -- upvalues: p31 (copy), p33 (copy), Position (copy), default (copy), ReplicatedStorage (copy), VoidKnightBalance (copy), ItemType (copy), ItemUtil (copy)
        local n3 = 0
        local v31 = false

        while true do
            if v31 then
                n3 += 1
            else
                v31 = true
            end

            if not (n3 < VoidKnightBalance.EmeraldPerConsume) then
                break
            end

            local v32 = ReplicatedStorage:WaitForChild("Items", 10)

            if v32 then
                local v33 = v32:WaitForChild(ItemType.EMERALD, 10)

                if v33 then
                    local v34 = ItemUtil.cloneItemIntoModel(v33)

                    task.spawn(function() -- line: 304
                        -- upvalues: v34 (copy), p31 (copy), p33 (copy), Position (copy)
                        p31:playItemConsumeEffect(v34, Position, function() -- line: 305
                            -- upvalues: p33 (copy)
                            return p33.userCharacter:GetPivot()
                        end, 1)
                    end)
                else
                    default.Warn("Timed out waiting for " .. v32:GetFullName() .. "." .. ItemType.EMERALD)
                end
            else
                default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")
            end
        end
    end)
end

function self.sendTierNotifications(_, p35, p36) -- line: 313
    -- upvalues: Flamework (copy), v1 (copy), src2 (copy), VoidKnightBalance (copy), VoidKnightNotification (copy)
    for _, v35 in v1.entries(p35) do
        local v36 = v35[1]

        if v35[2] ~= false then
            local v37 = Color3.fromRGB(181, 89, 237)
            local v38 = Color3.fromRGB(140, 23, 237)

            if p36 == VoidKnightBalance.ProgressTiers.CHOSEN then
                v37 = Color3.fromRGB(240, 148, 82)
                v38 = Color3.fromRGB(237, 143, 23)
            end

            local v39

            if v36 == "armorValues" then
                v39 = "- Increased Armor Strength"
            elseif v36 == "swordItem" then
                if p36 ~= VoidKnightBalance.ProgressTiers.CHOSEN then
                    v39 = "- Increased Sword Damage"
                end
            elseif v36 == "unlocksDecay" then
                if p36 == VoidKnightBalance.ProgressTiers.EMPOWERED then
                    v39 = "- Unlocked Void Decay"
                end
            elseif v36 == "unlocksShield" then
                if p36 == VoidKnightBalance.ProgressTiers.CORRUPTED then
                    v39 = "- Unlocked Void Shield"
                end
            elseif v36 == "unlocksAscendancy" and p36 == VoidKnightBalance.ProgressTiers.CHOSEN then
                v39 = "- Unlocked Void Ascendance"
            end

            if v39 ~= "" and v39 then
                local v40 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(VoidKnightNotification, {
                    fadeTime = 1.25,
                    duration = 3,
                    text = v39,
                    textColor3 = v37,
                    textStrokeColor3 = v38
                }))

                task.delay(6, function() -- line: 370
                    -- upvalues: v40 (copy)
                    v40:DoCleaning()
                end)
                task.wait(0.5)
            end
        end
    end
end

self.playItemConsumeEffect = RuntimeLib.async(function(p37, p38, p39, p40, p41, p42) -- line: 377
    -- upvalues: GameQueryUtil (copy), InOutQuad (copy), TweenService (copy), Workspace (copy), default2 (copy), v3 (copy)
    local v42 = p38
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v43, v44

    if p42 == 0 then
        v44 = false
    elseif p42 == p42 and p42 then
        v43 = p42
        v44 = true
    else
        v44 = false
    end

    if not v44 then
        v43 = ServerTimeNow
    end

    local v45 = ServerTimeNow - v43
    local v46 = p40()

    if not v46 then
        return false
    end

    local Position = (v46 * CFrame.new(p37.random:NextNumber(v3.P1XRange.Min, v3.P1XRange.Max), p37.random:NextNumber(v3.P1YRange.Min, v3.P1YRange.Max), p37.random:NextNumber(v3.P1ZRange.Min, v3.P1ZRange.Max))):Lerp(v46, 0.5).Position

    v42 = p38:Clone()
    task.delay(0.2, function() -- line: 390
        -- upvalues: v42 (ref), TweenService (copy)
        local Descendants = v42:GetDescendants()

        local function v47(p43) -- line: 392
            return p43:IsA("BasePart")
        end

        local t8 = {}
        local n4 = 0

        for v48, v49 in Descendants do
            local _ = v48 - 1

            if v49:IsA("BasePart") == true then
                n4 += 1
                t8[n4] = v49
            end
        end

        local function v50(p44) -- line: 406
            -- upvalues: TweenService (copy)
            TweenService:Create(p44, TweenInfo.new(0.5), {
                Color = Color3.fromRGB(0, 0, 0)
            }):Play()
        end

        for v51, v52 in t8 do
            v50(v52, v51 - 1, t8)
        end
    end)

    local Descendants = v42:GetDescendants()

    local function v53(p45) -- line: 416
        -- upvalues: GameQueryUtil (copy)
        return GameQueryUtil:setQueryIgnored(p45, true)
    end

    for v54, v55 in Descendants do
        local _ = v54 - 1

        GameQueryUtil:setQueryIgnored(v55, true)
    end

    v42.Parent = Workspace
    default2(p41 - v45, InOutQuad, function(p46) -- line: 423
        -- upvalues: v42 (ref), p39 (copy), p40 (copy), Position (copy)
        local v57 = p40()

        if v57 ~= nil then
            v57 = v57.Position
        end

        if not v57 then
            return nil
        end

        local v58 = p39:Lerp(Position, p46):Lerp(Position:Lerp(v57, p46), p46)
        local v59 = v42

        v59:PivotTo(CFrame.new(v58) * CFrame.Angles(0, 6.283185307179586 * p46, 0))
    end, v45, 1):Wait()
    v42:Destroy()

    return true
end)

function self.mountSidebarUI(p47, p48) -- line: 444
    -- upvalues: src2 (copy), default (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(VoidKnightBalance.ProgressAttribute)

    p47.currentProgress = if Attribute == nil then 0 else Attribute

    local Attribute2 = Players.LocalPlayer:GetAttribute(VoidKnightBalance.KillsAttribute)

    p47.currentKills = if Attribute2 == nil then 0 else Attribute2

    local Attribute3 = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)

    p47.currentTier = if Attribute3 == nil then 0 else Attribute3

    local v60 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v60 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v61 = src2.mount(src2.createElement(VoidKnightSidebar, {
        progress = p47.currentProgress,
        kills = p47.currentKills,
        tier = p47.currentTier
    }), v60)

    p48:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.ProgressAttribute):Connect(function() -- line: 470
        -- upvalues: p47 (copy), v61 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p47.currentProgress = Players.LocalPlayer:GetAttribute(VoidKnightBalance.ProgressAttribute)
        src2.update(v61, src2.createElement(VoidKnightSidebar, {
            progress = p47.currentProgress,
            kills = p47.currentKills,
            tier = p47.currentTier
        }))
    end))
    p48:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.KillsAttribute):Connect(function() -- line: 479
        -- upvalues: p47 (copy), v61 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p47.currentKills = Players.LocalPlayer:GetAttribute(VoidKnightBalance.KillsAttribute)
        src2.update(v61, src2.createElement(VoidKnightSidebar, {
            progress = p47.currentProgress,
            kills = p47.currentKills,
            tier = p47.currentTier
        }))
    end))
    p48:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(VoidKnightBalance.TierAttribute):Connect(function() -- line: 488
        -- upvalues: p47 (copy), v61 (copy), src2 (copy), Players (copy), VoidKnightBalance (copy), VoidKnightSidebar (copy)
        p47.currentTier = Players.LocalPlayer:GetAttribute(VoidKnightBalance.TierAttribute)
        src2.update(v61, src2.createElement(VoidKnightSidebar, {
            progress = p47.currentProgress,
            kills = p47.currentKills,
            tier = p47.currentTier
        }))
    end))
    p48:GiveTask(function() -- line: 497
        -- upvalues: v61 (copy), src2 (copy)
        src2.unmount(v61)
    end)
end

KnitClient.CreateController(self.new())

return nil
