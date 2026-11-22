-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BerserkerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "berserker", "berserker-kit-balance").BerserkerKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BerserkerKBStacksUI = RuntimeLib.import(script, script.Parent, "ui", "berserker-kb-stacks-ui").BerserkerKBStacksUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "BerserkerKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: ReplicatedStorage (copy), AnimationType (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BERSERKER, {
        sounds = {
            GameSound.BERSERKER_KIT_ACTIVATE,
            GameSound.BERSERKER_KIT_LOOP
        },
        animations = { AnimationType.FROSTY_SHIELD_SUMMON },
        instances = { ReplicatedStorage.Assets.Effects.BerserkerRageEffect },
        imageIds = { BedwarsImageId.BERSERKER_KIT_ABILITY }
    })
    p1.Name = "BerserkerKitController"
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, _) -- line: 55
    -- upvalues: ClientStore (copy), ItemType (copy)
    ClientStore:dispatch({
        type = "BedwarsAddItemPurchased",
        itemType = ItemType.WOOD_AXE
    })
    p3:setUpTree()
end

function self.onKitLocalDeactivated(p5) -- line: 62
    p5:unmountTree()
end

function self.onKitReplicationActivated(_, _) -- line: 65
end

function self.onKitReplicationDeactivated(_) -- line: 67
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 69
end

function self.onAbilityUsed(p12, p13, p14) -- line: 71
    -- upvalues: Players (copy), AbilityId (copy)
    if p14.ability ~= AbilityId.BERSERKER_RAGE then
        return nil
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13)

    if not PlayerFromCharacter then
        return nil
    end

    task.spawn(function() -- line: 79
        -- upvalues: p12 (copy), PlayerFromCharacter (copy)
        p12:activateRageLogic(PlayerFromCharacter)
    end)
    task.spawn(function() -- line: 82
        -- upvalues: p12 (copy), PlayerFromCharacter (copy)
        p12:activateRageEffects(PlayerFromCharacter)
    end)
end

function self.activateRageLogic(_, p16) -- line: 86
    -- upvalues: BlockEngine (copy), KnitClient (copy), Maid (copy), ClientSyncEvents (copy), BedwarsKit (copy), BerserkerKitBalance (copy)
    local v3 = Maid.new()

    v3:GiveTask(BlockEngine:getBlockDamageHook():connect(function(p17) -- line: 89
        -- upvalues: KnitClient (copy), BedwarsKit (copy), BerserkerKitBalance (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(p17.player, BedwarsKit.BERSERKER) then
            return nil
        end

        p17.damage *= BerserkerKitBalance.RageBlockDamageBuff
    end))

    local duration = ClientSyncEvents.BuffDurationModifierCheck:fire(BerserkerKitBalance.RageDuration).duration

    task.delay(duration, function() -- line: 96
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    local Character = p16.Character

    if Character ~= nil then
        Character.Destroying:Connect(function() -- line: 101
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end
end

self.highlightBeds = RuntimeLib.async(function(p18) -- line: 106
    -- upvalues: KnitClient2 (copy), Maid (copy), make (copy), Players (copy)
    local v5 = Maid.new()
    local v6 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if not v6 then
        p18.logger:Info("No local player team")

        return v5
    end

    local v7 = KnitClient2.Controllers.BedwarsController:getAllBeds()
    local t4 = {}
    local n1 = 0

    for v8, v9 in v7 do
        local _ = v8 - 1

        if not v9:HasTag("bed:" .. v6.id) == true then
            n1 += 1
            t4[n1] = v9
        end
    end

    local function v10(p19) -- line: 127
        return p19:WaitForChild("Bed", 3)
    end

    local t5 = {}
    local n2 = 0

    for v11, v12 in t4 do
        local _ = v11 - 1
        local v13 = v12:WaitForChild("Bed", 3)

        if v13 ~= nil then
            n2 += 1
            t5[n2] = v13
        end
    end

    if #t5 == 0 then
        p18.logger:Info("No enemy team beds")
    else
        local function v14(p20) -- line: 146
            -- upvalues: v5 (copy), make (copy)
            v5:GiveTask((make("Highlight", {
                FillTransparency = 0.5,
                OutlineTransparency = 0,
                Parent = p20,
                OutlineColor = Color3.fromRGB(255, 69, 105),
                FillColor = Color3.fromRGB(255, 69, 105),
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            })))
        end

        for v16, v17 in t5 do
            v14(v17, v16 - 1, t5)
        end
    end

    return v5
end)

function self.activateRageEffects(p21, p22) -- line: 162
    -- upvalues: RuntimeLib (copy), AudioManager (copy), OutExpo (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), default (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), BerserkerKitBalance (copy), GameSound (copy), WeldUtil (copy)
    if not p22.Character then
        return nil
    end

    local v18 = Maid.new()

    if p22 == Players.LocalPlayer then
        task.spawn(RuntimeLib.async(function() -- line: 169
            -- upvalues: p21 (copy), v18 (copy), RuntimeLib (copy)
            local v19 = RuntimeLib.await(p21:highlightBeds())

            if v18 then
                v18:GiveTask(v19)
            else
                v19:DoCleaning()
            end
        end))
    end

    local clone = ReplicatedStorage.Assets.Effects.BerserkerRageEffect:Clone()

    v18:GiveTask(clone)
    clone.Parent = p22.Character
    WeldUtil:weldAccessory(p22.Character, clone)

    local Descendants = clone:GetDescendants()

    local function v20(p23) -- line: 183
        -- upvalues: p22 (copy), v18 (copy), BerserkerKitBalance (copy)
        if p23:IsA("MeshPart") then
            v18:GiveTask(p22:GetAttributeChangedSignal(BerserkerKitBalance.KBStacksAttribute):Connect(function() -- line: 185
                -- upvalues: p23 (copy), p22 (copy), BerserkerKitBalance (copy)
                local Attribute = p22:GetAttribute(BerserkerKitBalance.KBStacksAttribute)

                if (Attribute == 0 or Attribute ~= Attribute or Attribute == "" or not Attribute) and p23.Parent ~= nil then
                    p23.Transparency = 1
                end
            end))
        end
    end

    for v21, v22 in Descendants do
        v20(v22, v21 - 1, Descendants)
    end

    local v23 = GameAnimationUtil:playAnimation(p22.Character, AnimationType.FROSTY_SHIELD_SUMMON, {
        speed = 2
    })

    v18:GiveTask(function() -- line: 200
        -- upvalues: v23 (copy)
        if v23 then
            v23:Destroy()
        end
    end)

    local v24 = AudioManager:playAudio(GameSound.BERSERKER_KIT_ACTIVATE, {
        position = if p22 == Players.LocalPlayer then nil else p22.Character:GetPivot().Position
    })

    v18:GiveTask(function() -- line: 209
        -- upvalues: v24 (copy)
        v24:Destroy()
    end)

    if p22 == Players.LocalPlayer then
        v18:GiveTask((AudioManager:playAudio(GameSound.BERSERKER_KIT_LOOP, {
            position = nil,
            volumeMultiplier = 0.7,
            looped = true
        })))
    end

    local function v25() -- line: 220
        -- upvalues: v18 (copy), clone (copy), OutExpo (copy), default (copy)
        local Descendants = clone:GetDescendants()

        local function v26(p24) -- line: 222
            -- upvalues: OutExpo (copy), default (copy)
            if not (p24:IsA("ParticleEmitter") or p24:IsA("MeshPart")) then
                return
            end

            task.spawn(function() -- line: 224
                -- upvalues: p24 (copy), OutExpo (copy), default (copy)
                default(1, OutExpo, function(p25) -- line: 225
                    -- upvalues: p24 (copy)
                    p24.LocalTransparencyModifier = p25
                end, 0, 1):Play()
            end)

            if p24:IsA("ParticleEmitter") then
                p24.Enabled = false
            end
        end

        for v27, v28 in Descendants do
            v26(v28, v27 - 1, Descendants)
        end

        task.wait(1)
        v18:DoCleaning()
    end

    local duration = ClientSyncEvents.BuffDurationModifierCheck:fire(BerserkerKitBalance.RageDuration).duration

    task.delay(duration, function() -- line: 241
        -- upvalues: v25 (copy)
        v25()
    end)
    p22.Character.Destroying:Connect(function() -- line: 244
        -- upvalues: v25 (copy)
        v25()
    end)
end

function self.setUpTree(p26) -- line: 248
    -- upvalues: KnitClient (copy), src2 (copy), Players (copy), BerserkerKitBalance (copy), BerserkerKBStacksUI (copy)
    p26:unmountTree()

    if not p26.stackTree then
        local Attribute = Players.LocalPlayer:GetAttribute(BerserkerKitBalance.KBStacksAttribute)

        p26.stackTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src2.createElement(BerserkerKBStacksUI, {
            stacks = Attribute
        }))
    end

    Players.LocalPlayer:GetAttributeChangedSignal(BerserkerKitBalance.KBStacksAttribute):Connect(function() -- line: 256
        -- upvalues: p26 (copy)
        p26:updateTree()
    end)
end

function self.updateTree(p27) -- line: 260
    -- upvalues: src2 (copy), Players (copy), BerserkerKitBalance (copy), BerserkerKBStacksUI (copy)
    if p27.stackTree then
        local Attribute = Players.LocalPlayer:GetAttribute(BerserkerKitBalance.KBStacksAttribute)

        src2.update(p27.stackTree, src2.createElement(BerserkerKBStacksUI, {
            stacks = Attribute
        }))
    end
end

function self.unmountTree(p28) -- line: 268
    -- upvalues: src2 (copy)
    if p28.stackTree then
        src2.unmount(p28.stackTree)
        p28.stackTree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
