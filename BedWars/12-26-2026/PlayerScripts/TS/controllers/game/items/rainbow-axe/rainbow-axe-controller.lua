-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, AudioManager = out.AbilityState, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Red = 0
t1[0] = "Red"
self.Orange = 1
t1[1] = "Orange"
self.Yellow = 2
t1[2] = "Yellow"
self.Green = 3
t1[3] = "Green"
self.Blue = 4
t1[4] = "Blue"
self.Indigo = 5
t1[5] = "Indigo"
self.Violet = 6
t1[6] = "Violet"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "RainbowAxeController"
    end,
    __index = HandKnitController
})

self2.__index = self2

function self2.new(...) -- line: 57
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 61
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "RainbowAxeController"
    p1.axeTargetMap = {}
    p1.prismModelMap = {}
    p1.prismCountMap = {}
end

function self2.KnitStart(p2) -- line: 68
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), default2 (copy), GameSound (copy), WeldUtil (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 70
        -- upvalues: p2 (copy), default (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), TweenService (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), GameSound (copy)
        if p3.ability ~= AbilityId.RAINBOW_AXE then
            return
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.userCharacter)

        if not PlayerFromCharacter then
            return nil
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WINTER_BOSS_RAISE_AXE))
            AudioManager:playAudio(GameSound.RAINBOW_AXE_ABILITY)
        end

        local v4 = p2.axeTargetMap[PlayerFromCharacter]

        if not v4 then
            return nil
        end

        for _, v5 in v4 do
            task.spawn(function() -- line: 85
                -- upvalues: v5 (copy), p2 (copy), default (copy), TweenService (copy), BalanceFile (copy)
                local v6 = p2.prismModelMap[v5]

                if v6 then
                    local v7 = p2.prismCountMap[v5]

                    if v7 ~= 0 and v7 == v7 and v7 then
                        local v8 = v6:WaitForChild("Handle", 5)

                        if v8 then
                            local v9 = p2:returnPrismColorNames(v7)
                            local n1 = 0
                            local v10 = false

                            while true do
                                if v10 then
                                    n1 += 1
                                else
                                    v10 = true
                                end

                                if n1 < #v9 then
                                    for _, descendant in v8:GetDescendants() do
                                        if descendant:IsA("MeshPart") and descendant.Name == v9[n1 + 1] then
                                            TweenService:Create(descendant, TweenInfo.new(BalanceFile.RAINBOW_AXE_PRISM_INTERVAL - 0.05), {
                                                Transparency = 1
                                            }):Play()

                                            local v11 = descendant:WaitForChild("Beam", 3)

                                            if v11 then
                                                v11.Enabled = false
                                            end

                                            task.wait(BalanceFile.RAINBOW_AXE_PRISM_INTERVAL - 0.05)
                                        end
                                    end

                                    continue
                                end

                                break
                            end

                            v6:Destroy()
                            p2.prismModelMap[v5] = nil
                            p2.prismCountMap[v5] = nil

                            return
                        end

                        default.Warn("RainbowAxeController: \"Handle\" did not appear under " .. v6:GetFullName())

                        return nil
                    end
                end

                return nil
            end)
        end

        p2.axeTargetMap[PlayerFromCharacter] = nil
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 134
        -- upvalues: p2 (copy)
        if p2.prismCountMap[p4.entityInstance] ~= nil then
            p2.prismCountMap[p4.entityInstance] = nil
        end

        if p2.prismModelMap[p4.entityInstance] ~= nil then
            p2.prismModelMap[p4.entityInstance] = nil
        end

        for _, v12 in p2.axeTargetMap do
            local entityInstance = p4.entityInstance

            if table.find(v12, entityInstance) ~= nil then
                local entityInstance = p4.entityInstance
                local v13 = (table.find(v12, entityInstance) or 0) - 1

                table.remove(v12, v13 + 1)
            end
        end
    end)
    default2.Client:OnEvent("AddRainbowPrism", function(p5) -- line: 164
        -- upvalues: p2 (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), WeldUtil (copy)
        p2.prismCountMap[p5.targetEntity] = p5.prismCount

        local v14 = p2.prismModelMap[p5.targetEntity]

        if v14 == nil then
            v14 = ReplicatedStorage.Assets.Misc.RainbowAxePrisms:Clone()
            p2.prismModelMap[p5.targetEntity] = v14

            local v15 = v14:WaitForChild("Handle", 5)

            if not v15 then
                default.Warn("RainbowAxeController: \"Handle\" did not appear under " .. v14:GetFullName())
                p2.prismModelMap[p5.targetEntity] = nil
                v14:Destroy()

                return nil
            end

            local Descendants = v15:GetDescendants()

            local function v16(p6) -- line: 188
                if p6:IsA("BasePart") then
                    p6.Transparency = 1
                elseif p6:IsA("Beam") then
                    p6.Enabled = false
                end
            end

            for v17, v18 in Descendants do
                local _ = v17 - 1

                if v18:IsA("BasePart") then
                    v18.Transparency = 1
                elseif v18:IsA("Beam") then
                    v18.Enabled = false
                end
            end

            p5.targetEntity.Humanoid:AddAccessory(v14)
            v14.Parent = p5.targetEntity
            WeldUtil:weldCharacterAccessories(p5.targetEntity)

            if p5.targetEntity == Players.LocalPlayer.Character then
                CollectionService:AddTag(v14, "FirstPersonHidden")
            end
        end

        local v19 = v14:WaitForChild("Handle", 5)

        if not v19 then
            default.Warn("RainbowAxeController: \"Handle\" did not appear under " .. v14:GetFullName())

            return nil
        end

        local v20 = p2:returnPrismColorNames(p5.prismCount)
        local v21 = #v20
        local v22 = v20[v21]

        v20[v21] = nil

        local Descendants = v19:GetDescendants()

        local function v23(p7) -- line: 219
            -- upvalues: v22 (copy), TweenService (copy)
            if not p7:IsA("MeshPart") or p7.Name ~= v22 then
                return
            end

            TweenService:Create(p7, TweenInfo.new(0.6), {
                Transparency = 0.25
            }):Play()

            local v24 = p7:WaitForChild("Beam", 3)

            if v24 then
                v24.Enabled = true
            end
        end

        for v25, v26 in Descendants do
            v23(v26, v25 - 1, Descendants)
        end

        local v27 = p2.axeTargetMap[p5.fromPlayer]

        if v27 == nil then
            v27 = {}
        end

        local targetEntity = p5.targetEntity

        if table.find(v27, targetEntity) ~= nil then
            return
        end

        table.insert(v27, p5.targetEntity)
        p2.axeTargetMap[p5.fromPlayer] = v27
    end)
end

function self2.returnPrismColorNames(_, p9) -- line: 253
    -- upvalues: self (copy)
    local t7 = {}
    local n2 = 0
    local v28 = false

    while true do
        if v28 then
            n2 += 1
        else
            v28 = true
        end

        if n2 < p9 then
            table.insert(t7, self[n2])
            continue
        end

        break
    end

    return t7
end

function self2.isRelevantItem(_, p11) -- line: 273
    -- upvalues: ItemType (copy)
    return p11.itemType == ItemType.RAINBOW_AXE
end

function self2.onEnable(p12, _, _) -- line: 276
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), BedwarsImageId (copy)
    p12:setupDestroyableYield(function() -- line: 277
        -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), BedwarsImageId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.RAINBOW_AXE, {
            abilityType = "ItemPrimary",
            abilityButton = {
                icon = BedwarsImageId.CLOUD_ENCHANT,
                stateColors = {
                    [AbilityState.READY] = Color3.fromRGB(247, 133, 212)
                }
            }
        }):expect()
    end)
end

function self2.onDisable(_) -- line: 289
end

KnitClient.CreateController(self2.new())

return nil
