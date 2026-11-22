-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, AudioCategory, AudioManager, UILayers = out.ComponentUtil, out.AudioCategory, out.AudioManager, out.UILayers
local WatchCollectionTag, WatchComponent = out.WatchCollectionTag, out.WatchComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CrateAltarComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "crate", "crate-altar-component").CrateAltarComponent
local RewardCrateComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "crate", "reward-crate-component").RewardCrateComponent
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local CratePickerApp = RuntimeLib.import(script, script.Parent, "ui", "crate-picker").CratePickerApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "CrateAltarController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CrateAltarController"
    p1.altars = {}
    p1.activeCrates = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: Flamework (copy), ComponentUtil (copy), AudioCategory (copy), AudioManager (copy), UILayers (copy), WatchCollectionTag (copy), WatchComponent (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), CrateAltarComponent (copy), RewardCrateComponent (copy), default (copy), GameSound (copy), EffectUtil (copy), CratePickerApp (copy)
    KnitController.KnitStart(p2)

    local RewardCrate = default.Client:GetNamespace("RewardCrate")

    WatchCollectionTag("CrateAltar", function(p3) -- line: 46
        -- upvalues: p2 (copy), Flamework (copy), ComponentUtil (copy), UILayers (copy), CrateAltarComponent (copy), CratePickerApp (copy)
        local v3 = ComponentUtil:waitForComponent(p3, CrateAltarComponent)

        if not v3 then
            return nil
        end

        p2.altars[v3.attributes.id] = v3
        v3.instance.ProximityPart.ChooseCratePrompt.Triggered:Connect(function(_) -- line: 54
            -- upvalues: v3 (copy), Flamework (copy), UILayers (copy), CratePickerApp (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "CratePicker",
                app = CratePickerApp,
                layer = UILayers.MAIN
            }, {
                AppId = "CratePicker",
                CrateAltarId = v3.attributes.id
            })
        end)
    end)
    WatchComponent(RewardCrateComponent, function(p5) -- line: 65
        -- upvalues: p2 (copy)
        if p5.attributes.altarId == nil then
            return nil
        end

        local v4 = p2.activeCrates[p5.attributes.altarId]

        if v4 then
            table.insert(v4, p5)
            p2.activeCrates[p5.attributes.altarId] = v4
        else
            p2.activeCrates[p5.attributes.altarId] = { p5 }
        end
    end)
    RewardCrate:Get("CrateAltarDeactivated"):Connect(function(p6) -- line: 87
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v5 = p2.altars[p6.altarId]

        if v5 ~= nil then
            v5 = v5:getCratesFolder()

            if v5 ~= nil then
                v5 = v5:GetChildren()
            end
        end

        task.spawn(function() -- line: 100
            -- upvalues: v5 (ref), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            if v5 == nil then
                return
            end

            local function v6(p7, p8) -- line: 103
                -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                if not p7:IsA("Model") then
                    return nil
                end

                task.delay(p8 * 0.5, function() -- line: 107
                    -- upvalues: p7 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                    local clone = ReplicatedStorage.Assets.Effects.DragonEmblemExplode:Clone()

                    clone.Parent = Workspace
                    clone.CFrame = p7:GetPivot()
                    EffectUtil:playEffects({
                        clone
                    }, nil)
                    AudioManager:playAudio(GameSound.KALIYAH_EXPLOSION, {
                        position = p7:GetPivot().Position,
                        category = AudioCategory.COSMETICS
                    })
                    p7:Destroy()
                end)
            end

            for v7, v8 in v5 do
                local v9 = v7 - 1

                if v8:IsA("Model") then
                    task.delay(v9 * 0.5, function() -- line: 107
                        -- upvalues: v8 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                        local clone = ReplicatedStorage.Assets.Effects.DragonEmblemExplode:Clone()

                        clone.Parent = Workspace
                        clone.CFrame = v8:GetPivot()
                        EffectUtil:playEffects({
                            clone
                        }, nil)
                        AudioManager:playAudio(GameSound.KALIYAH_EXPLOSION, {
                            position = v8:GetPivot().Position,
                            category = AudioCategory.COSMETICS
                        })
                        v8:Destroy()
                    end)
                end
            end
        end)
        p2.activeCrates[p6.altarId] = nil
    end)
    RewardCrate:Get("CrateOpened"):Connect(function(p9) -- line: 129
        -- upvalues: p2 (copy), ComponentUtil (copy), RewardCrateComponent (copy)
        local _, crateModel, _ = p9.openingPlayer, p9.crateModel, p9.reward
        local v11 = ComponentUtil:getComponent(crateModel, RewardCrateComponent)

        if v11 then
            local altarId = v11.attributes.altarId

            if altarId ~= 0 and altarId == altarId and altarId then
                p2:onCrateOpened(altarId)
            end
        end
    end)
end

function self.pickCrate(_, p11, p12, p13) -- line: 142
    -- upvalues: default (copy)
    default.Client:GetNamespace("RewardCrate"):Get("SpawnRewardCrate"):SendToServer({
        crateType = p11,
        altarId = p12,
        useAltarUpgrade = p13
    })
end

function self.requestOpenCrate(p14, p15, p16) -- line: 149
    -- upvalues: default (copy)
    default.Client:GetNamespace("RewardCrate"):Get("OpenRewardCrate"):SendToServer({
        crateId = p15,
        altarId = p16
    })
    p14:onCrateOpened(p16)
end

function self.onCrateOpened(p17, p18) -- line: 156
    if p18 == 0 or p18 ~= p18 or not p18 then
        return
    end

    local v12 = p17.activeCrates[p18]

    if v12 ~= nil then
        local function v13(p19) -- line: 164
            local v14 = p19:getOpenCratePrompt()

            if v14 ~= nil then
                v14:Destroy()
            end
        end

        for v15, v16 in v12 do
            local _ = v15 - 1
            local v17 = v16:getOpenCratePrompt()

            if v17 ~= nil then
                v17:Destroy()
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
