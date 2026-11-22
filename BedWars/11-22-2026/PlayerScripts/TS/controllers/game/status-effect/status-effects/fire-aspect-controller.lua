-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent, "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "FireAspectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FireAspectController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), ClientStatusEffectHandler (copy), KnitController (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)

    local StatusEffectController = KnitClient.Controllers.StatusEffectController
    local BURN = StatusEffectType.BURN
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 41
            return "Anonymous"
        end,
        __index = ClientStatusEffectHandler
    })

    self.__index = self

    function self.new(...) -- line: 47
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 51
        -- upvalues: ClientStatusEffectHandler (copy)
        ClientStatusEffectHandler.constructor(p3, ...)
    end

    function self.onApply(p4, p5, _) -- line: 54
        -- upvalues: AudioManager (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy)
        if p5.PrimaryPart == nil then
            return nil
        end

        local v5 = p5 == Players.LocalPlayer.Character
        local UpperTorso = p5:FindFirstChild("UpperTorso")

        if not UpperTorso then
            return nil
        end

        local BurnStrength = p5:GetAttribute("BurnStrength")

        if BurnStrength == nil then
            BurnStrength = 1
        end

        local BurnStrength2 = BurnStrength
        local t7 = {}

        for _, child in ReplicatedStorage.Assets.Effects.Burn:GetChildren() do
            local clone = child:Clone()

            clone.Parent = UpperTorso

            if clone:IsA("ParticleEmitter") then
                clone.Rate = BurnStrength2 * 15
            end

            p4.maid:GiveTask(p5:GetAttributeChangedSignal("BurnStrength"):Connect(function() -- line: 76
                -- upvalues: p5 (copy), BurnStrength2 (ref), clone (copy)
                if not clone:IsA("ParticleEmitter") then
                    return nil
                end

                local BurnStrength = p5:GetAttribute("BurnStrength")

                if BurnStrength == nil then
                    BurnStrength = 1
                end

                BurnStrength2 = BurnStrength
                clone.Rate = BurnStrength2 * 10
            end))

            if v5 and (clone:IsA("ParticleEmitter") or clone:IsA("Beam")) then
                CollectionService:AddTag(clone, "FirstPersonHidden")
            end

            table.insert(t7, clone)
        end

        local BURN_LOOP = GameSound.BURN_LOOP
        local t8 = {
            looped = true
        }

        if v5 then
            t8.position = nil
            t8.parent = nil
        else
            t8.position = p5.PrimaryPart.Position
            t8.parent = p5.PrimaryPart
        end

        local v6 = AudioManager:playAudio(BURN_LOOP, t8)

        p4.maid:GiveTask(function() -- line: 101
            -- upvalues: t7 (copy), v6 (copy)
            if v6 ~= nil then
                v6:Stop()
            end

            local function v7(p7) -- line: 107
                if p7:IsA("ParticleEmitter") then
                    p7.Enabled = false
                    task.delay(3, function() -- line: 110
                        -- upvalues: p7 (copy)
                        p7:Destroy()
                    end)
                else
                    p7:Destroy()
                end
            end

            for v8, v9 in t7 do
                v7(v9, v8 - 1, t7)
            end
        end)
    end

    function self.onRemove(_, _, _) -- line: 122
    end

    StatusEffectController:setHandler(BURN, self)
    default.Client:OnEvent("FireAspectHit", function(p11, _) -- line: 126
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy)
        if p11.PrimaryPart == nil then
            return nil
        end

        local v10 = p11 == Players.LocalPlayer.Character
        local BURN_HIT = GameSound.BURN_HIT
        local t9 = {}

        if v10 then
            t9.position = nil
            t9.parent = nil
        else
            t9.position = p11.PrimaryPart.Position
            t9.parent = p11.PrimaryPart
        end

        AudioManager:playAudio(BURN_HIT, t9)

        local UpperTorso = p11:FindFirstChild("UpperTorso")

        if not UpperTorso then
            return nil
        end

        AudioManager:playAudio(GameSound.BURN_HIT, {
            position = if v10 then nil else UpperTorso.Position
        })

        local t11 = {}

        for _, child in ReplicatedStorage.Assets.Effects.FireHit:Clone():GetChildren() do
            child.Parent = UpperTorso
            table.insert(t11, child)
        end

        task.delay(5, function() -- line: 150
            -- upvalues: t11 (copy)
            local function v11(p13) -- line: 151
                p13:Destroy()
            end

            for v12, v13 in t11 do
                local _ = v12 - 1

                v13:Destroy()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
