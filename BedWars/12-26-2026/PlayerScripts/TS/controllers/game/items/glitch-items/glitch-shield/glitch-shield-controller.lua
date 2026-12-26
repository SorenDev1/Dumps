-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out")
local scaleModel, scalePart = out2.scaleModel, out2.scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, ReplicatedStorage, RunService = services.Debris, services.Players, services.ReplicatedStorage, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ShieldMobileUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "shielder", "shield-mobile-ui").ShieldMobileUI
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "GlitchShieldController"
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
    -- upvalues: Maid (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GlitchShieldController"
    p1.infernalShieldState = default2.Client:Get("UseGlitchShield")
    p1.maid = Maid.new()
    p1.raisedMaid = Maid.new()
    p1.lastShieldRaised = 0
    p1.shieldRaised = false
end

function self.isRelevantItem(_, p3) -- line: 55
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.GLITCH_INFERNAL_SHIELD
end

function self.onEnable(p4, _, _) -- line: 58
    -- upvalues: Flamework (copy), default (copy), src (copy), Players (copy), UserInputService (copy), ShieldMobileUI (copy)
    if UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled then
        local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            action = "Attack",
            actionId = "glitch-infernal-shield-click",
            boundFunction = function(_, p8, _) -- boundFunction | line: 64
                -- upvalues: p4 (copy)
                if p8 == Enum.UserInputState.Begin then
                    p4:raiseShield()
                elseif p8 == Enum.UserInputState.End or p8 == Enum.UserInputState.Cancel then
                    p4:lowerShield()
                end
            end
        })

        p4.maid:GiveTask(v4)
    end

    if UserInputService.TouchEnabled then
        p4:setupYield(function() -- line: 75
            -- upvalues: p4 (copy), default (copy), src (copy), Players (copy), ShieldMobileUI (copy)
            local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v5 then
                local v6 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(ShieldMobileUI, {
                        OnChange = function(p10) -- OnChange | line: 85
                            -- upvalues: p4 (copy)
                            if p10 then
                                p4:raiseShield()
                            else
                                p4:lowerShield()
                            end
                        end
                    })
                }), v5)

                return function() -- line: 94
                    -- upvalues: v6 (copy), src (copy)
                    src.unmount(v6)
                end
            end

            default.Warn("GlitchShieldController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 79
            end
        end)
    end
end

function self.onDisable(p11) -- line: 100
    p11:lowerShield()
    p11.maid:DoCleaning()
end

function self.KnitStart(p12) -- line: 104
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), scalePart (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), HandKnitController (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p12)
    default2.Client:OnEvent("ReflectGlitchProjectileEffects", function(p13) -- line: 106
        -- upvalues: p12 (copy)
        p12:playEffects(p13.player)
    end)
    default2.Client:OnEvent("GlitchProjectileDeflected", function(p14) -- line: 109
        -- upvalues: GameQueryUtil (copy), AudioManager (copy), scalePart (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.GlitchExplosion:Clone()

        clone.Position = p14.position
        clone.Parent = Workspace
        GameQueryUtil:setQueryIgnored(clone, true)
        scalePart(clone, 0.2)

        local Descendants = clone:GetDescendants()

        local function v7(p15) -- line: 116
            if p15:IsA("ParticleEmitter") then
                p15:Emit(30)
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("ParticleEmitter") then
                v9:Emit(30)
            end
        end

        Debris:AddItem(clone, 1)
        AudioManager:playAudio(GameSound.SHIELD_BLOCKED, {
            position = if p14.deflector == Players.LocalPlayer then nil else p14.position
        })
    end)
end

function self.raiseShield(p16) -- line: 130
    -- upvalues: KnitClient (copy), make (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p16.shieldRaised or os.clock() - p16.lastShieldRaised < 0.2 then
        return nil
    end

    p16.shieldRaised = true
    p16.lastShieldRaised = os.clock()
    p16.infernalShieldState:SendToServer({
        raised = true
    })
    p16.raisedMaid:GiveTask(function() -- line: 139
        -- upvalues: p16 (copy)
        p16.shieldRaised = false
        p16.infernalShieldState:SendToServer({
            raised = false
        })
    end)

    local v10 = make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.KNIGHT_SHIELD_RAISE_SHIELD)
    })
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Humanoid")
    end

    local v11 = if Character == nil then Character else Character:FindFirstChild("Animator")

    if Character and v11 then
        local track = v11:LoadAnimation(v10)

        track.Looped = true
        track:Play()
        p16.raisedMaid:GiveTask(function() -- line: 162
            -- upvalues: track (copy)
            track:Stop()
            track:Destroy()
        end)

        local v12 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SHIELD_USE, {
            looped = true
        })

        p16.raisedMaid:GiveTask(function() -- line: 169
            -- upvalues: v12 (copy)
            if v12 ~= nil then
                v12:Stop()
            end
        end)
        p16.raisedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0.9
        }))
    end
end

function self.lowerShield(p17) -- line: 180
    p17.raisedMaid:DoCleaning()
end

function self.playEffects(p18, p19) -- line: 183
    -- upvalues: GameQueryUtil (copy), InOutExpo (copy), default (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), ModelUtil (copy)
    local v13 = EntityUtil:getEntity(p19)

    if v13 == nil then
        return nil
    end

    local v14 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.GlitchInfernalShields:Clone()

    clone:PivotTo(v13:getInstance():GetPrimaryPartCFrame())
    scaleModel(clone, 0.06)
    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    ModelUtil.tweenModelSize(clone, 0, InOutExpo, 10)

    local n1 = 0
    local connection = RunService.Heartbeat:Connect(function(p20) -- line: 200
        -- upvalues: p18 (copy), v13 (copy), v14 (copy), clone (copy), n1 (ref), default (copy)
        local PrimaryPartCFrame = v13:getInstance():GetPrimaryPartCFrame()
        local v15 = CFrame.new(PrimaryPartCFrame.Position)
        local v16 = CFrame.Angles(0, n1 * 0.8, 0)

        clone.Shields.CFrame = (v15 + Vector3.new(0, -0.25, 0)) * v16

        if not p18:validPlayerConditions(v13) then
            v14:DoCleaning()

            return nil
        end

        n1 += p20

        if clone.PrimaryPart == nil then
            default.Error("Shield effect has no primary part")

            return nil
        end
    end)

    v14:GiveTask(function() -- line: 216
        -- upvalues: clone (copy), connection (copy)
        connection:Disconnect()
        clone:Destroy()
    end)
end

function self.validPlayerConditions(_, p22) -- line: 221
    -- upvalues: ItemType (copy)
    if not p22:isAlive() or p22:getInstance():GetAttribute("GlitchShieldRaised") ~= true then
        return false
    end

    local v17 = p22:getItemInHand()

    if v17 ~= nil then
        v17 = v17.Name
    end

    if v17 == ItemType.GLITCH_INFERNAL_SHIELD then
        return p22:getInstance().PrimaryPart ~= nil
    end

    return false
end

KnitClient.CreateController(self.new())

return nil
