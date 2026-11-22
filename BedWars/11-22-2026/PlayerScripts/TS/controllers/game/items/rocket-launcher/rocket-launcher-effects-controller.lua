-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacterAnimation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "RocketLauncherEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "RocketLauncherEffectsController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: default (copy), WatchCharacterAnimation (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy), default2 (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("RocketLauncherMissileExplode"):andThen(function(p3) -- line: 39
        -- upvalues: KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy)
        return p3:Connect(function(p4) -- line: 40
            -- upvalues: KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy)
            task.spawn(function() -- line: 46
                -- upvalues: p4 (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy)
                local clone = ReplicatedStorage.Assets.Effects.RocketLauncherExplode:Clone()

                clone.Parent = Workspace
                clone:PivotTo(CFrame.new(p4.position))
                KnitClient2.Controllers.FancyExplosionController:createExplosion({
                    radius = 15,
                    randomSizeOffset = 10,
                    randomPositionOffset = 1,
                    rotationSpeed = 15,
                    inDuration = 0.3,
                    outDuration = 0.3,
                    position = p4.position,
                    model = clone
                }):await()
                clone:Destroy()
            end)

            local n1 = 0
            local v3 = false

            while true do
                if v3 then
                    n1 += 1
                else
                    v3 = true
                end

                if n1 < math.random() * 2 + 2 then
                    task.spawn(function() -- line: 74
                        -- upvalues: p4 (copy), ReplicatedStorage (copy), Workspace (copy)
                        local clone = ReplicatedStorage.Assets.Effects.RocketLauncherDebris:Clone()

                        clone.Parent = Workspace
                        clone.Position = p4.position

                        local v4 = math.random() * 3.141592653589793 * 2

                        clone:ApplyImpulse(Vector3.new(math.cos(v4) * 40, 70, math.sin(v4) * 40) * clone.Mass)
                        task.wait(1)
                        clone:Destroy()
                    end)
                    continue
                end

                break
            end
        end)
    end)
    WatchCharacterAnimation({
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT),
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD)
    }, function(p5, p6) -- line: 91
        -- upvalues: default (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy), WeldUtil (copy)
        local Character = p5.Character

        if not Character then
            return nil
        end

        local Animation = p6.Animation

        if Animation ~= nil then
            Animation = Animation.AnimationId
        end

        if Animation == GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT) then
            local v7 = EntityUtil:getEntity(p5)

            if v7 ~= nil then
                v7 = v7:getHandItemInstanceFromCharacter()
            end

            if v7 and v7.Name == ItemType.ROCKET_LAUNCHER then
                v7.Handle.Missile.Transparency = 1

                local Descendants = v7:GetDescendants()

                local function v8(p7) -- line: 111
                    if p7:IsA("ParticleEmitter") then
                        p7:Emit(5)
                    end
                end

                for v9, v10 in Descendants do
                    local _ = v9 - 1

                    if v10:IsA("ParticleEmitter") then
                        v10:Emit(5)
                    end
                end
            end
        end

        if Animation ~= GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD) then
            return
        end

        local v11 = EntityUtil:getEntity(p5)

        if v11 ~= nil then
            v11 = v11:getHandItemInstanceFromCharacter()
        end

        if not v11 or v11.Name ~= ItemType.ROCKET_LAUNCHER then
            return
        end

        p6:GetMarkerReachedSignal("grab_missile"):Connect(function() -- line: 129
            -- upvalues: p6 (copy), Character (copy), v11 (ref), default (copy), ReplicatedStorage (copy), WeldUtil (copy)
            local v12 = ReplicatedStorage:WaitForChild("Items", 10)

            if not v12 then
                default.Warn("RocketLauncherEffectsController: \"Items\" did not appear under " .. ReplicatedStorage:GetFullName())

                return nil
            end

            local v13 = v12:WaitForChild("rocket_launcher_missile", 5)

            if v13 then
                local clone = v13:Clone()

                p6:GetMarkerReachedSignal("insert_missile"):Connect(function() -- line: 141
                    -- upvalues: clone (copy), v11 (ref)
                    clone:Destroy()

                    if v11.Parent and v11:FindFirstChild("Handle") then
                        v11.Handle.Missile.Transparency = 0
                    end
                end)

                local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

                if Humanoid ~= nil then
                    Humanoid:AddAccessory(clone)
                end

                WeldUtil:weldCharacterAccessories(Character)

                return
            end

            default.Warn("RocketLauncherEffectsController: \"rocket_launcher_missile\" did not appear under " .. v12:GetFullName())

            return nil
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
