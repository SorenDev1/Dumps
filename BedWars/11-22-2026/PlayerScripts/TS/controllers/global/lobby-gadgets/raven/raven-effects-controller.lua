-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioCategory, AudioManager, GameQueryUtil = out.AnimationUtil, out.AudioCategory, out.AudioManager, out.GameQueryUtil
local RandomUtil, WatchCharacter, WatchCollectionTag = out.RandomUtil, out.WatchCharacter, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "RavenEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 40
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "RavenEffectsController"
    p1.ravenEffectsFolder = make("Folder", {
        Name = "RavenEffects",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), RandomUtil (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitClient2 (copy), default (copy), make (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.RAVEN_SPAWN,
            AnimationType.RAVEN_LOOP
        }
    })
    WatchCharacter(function(p3, p4, p5) -- line: 54
        -- upvalues: RuntimeLib (copy), KnitClient2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy)
        if p3 == Players.LocalPlayer then
            return nil
        end

        local v3, clone

        local function handlePoison(p6) -- line: 60
            -- upvalues: p3 (copy), p4 (copy), p5 (copy), v3 (ref), clone (ref), RuntimeLib (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy)
            if p6 == 0 or p6 ~= p6 or not p6 or p6 < os.time() then
                local v4 = clone

                if v4 ~= nil then
                    v4 = v4.Parent
                end

                if v4 then
                    clone:Destroy()
                end

                return nil
            end

            local Head = p4:FindFirstChild("Head")

            if not Head then
                return nil
            end

            local v5 = clone

            if v5 ~= nil then
                v5 = v5.Parent
            end

            if not v5 then
                local Raven = ReplicatedStorage.Assets.Effects.Raven
                local Character = p3.Character

                if Character then
                    local raven = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)].raven

                    if raven ~= nil then
                        raven = raven.ravenFolder
                    end

                    Raven = raven or Raven
                end

                if Raven ~= nil then
                    Raven = Raven:WaitForChild("PoisonParticle", 3)

                    if Raven ~= nil then
                        Raven = Raven:FindFirstChildWhichIsA("Attachment")
                    end
                end

                if not Raven then
                    default.Warn("[RavenEffectsController] PoisonParticle attachment was not available.")

                    return nil
                end

                clone = Raven:Clone()
                clone.Parent = Head
            end

            if v3 then
                v3:cancel()
            end

            v3 = RuntimeLib.Promise.delay(p6 - os.time()):andThen(function() -- line: 112
                -- upvalues: clone (ref)
                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end)
            p5:GiveTask(function() -- line: 119
                -- upvalues: v3 (ref), clone (ref)
                local v7 = v3

                if v7 ~= nil then
                    v7:cancel()
                end

                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end)
        end

        handlePoison(p3:GetAttribute("RavenPoisonEndTime"))
        p5:GiveTask(p3:GetAttributeChangedSignal("RavenPoisonEndTime"):Connect(function() -- line: 131
            -- upvalues: p3 (copy), handlePoison (copy)
            handlePoison(p3:GetAttribute("RavenPoisonEndTime"))
        end))
    end)
    default2.Client:WaitFor("DetonateRaven"):andThen(function(p7) -- line: 136
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        return p7:Connect(function(p8) -- line: 137
            -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
            local position, user = p8.position, p8.user

            AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                position = position,
                category = AudioCategory.COSMETICS
            })

            local Raven = ReplicatedStorage.Assets.Effects.Raven
            local Character = user.Character

            if Character then
                local raven = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)].raven

                if raven ~= nil then
                    raven = raven.ravenFolder
                end

                Raven = raven or Raven
            end

            if Raven ~= nil then
                Raven = Raven:WaitForChild("Explosion", 3)
            end

            if not (if Raven == nil then Raven else Raven:IsA("BasePart")) then
                default.Warn("[RavenEffectsController] Explosion effect was not available.")

                return nil
            end

            local clone = Raven:Clone()

            GameQueryUtil:setQueryIgnored(clone, true)
            clone.Position = position
            clone.Parent = p2.ravenEffectsFolder

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant.Rate)
                end
            end

            RuntimeLib.Promise.delay(5):andThen(function() -- line: 180
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
    end)
    WatchCollectionTag("raven", function(p9) -- line: 187
        -- upvalues: AnimationUtil (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), make (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v9 = p9:WaitForChild("AnimationController", 3)

        if v9 ~= nil then
            v9 = v9:WaitForChild("Animator", 5)
        end

        if not v9 then
            return nil
        end

        AudioManager:playAudio(GameSound.RAVEN_CAW, {
            position = if p9:GetAttribute("PlayerUserId") == Players.LocalPlayer.UserId then nil else p9:GetPrimaryPartCFrame().Position
        })

        if p9:GetAttribute("FromKillEffect") == false or p9:GetAttribute("FromKillEffect") == nil then
            local v10 = AnimationUtil:playAnimation(v9, GameAnimationUtil:getAssetId(AnimationType.RAVEN_SPAWN))

            if v10 then
                v10.Stopped:Wait()
            end
        end

        if v9.Parent and p9.Parent then
            local v11 = AnimationUtil:playAnimation(v9, GameAnimationUtil:getAssetId(AnimationType.RAVEN_LOOP), {
                fadeInTime = 0.01
            })

            if v11 ~= nil then
                v11:GetMarkerReachedSignal("flap"):Connect(function() -- line: 212
                    -- upvalues: p9 (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), GameSound (copy)
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.RAVEN_WING_FLAP_1, GameSound.RAVEN_WING_FLAP_2, GameSound.RAVEN_WING_FLAP_3), {
                        position = if p9:GetAttribute("PlayerUserId") == Players.LocalPlayer.UserId then nil else p9:GetPivot().Position,
                        category = AudioCategory.COSMETICS
                    })
                end)
            end

            p9:PivotTo(p9:GetPivot() * CFrame.new((Vector3.new(-0.33429432, 7.173812, -2.5612288))))
            make("BoolValue", {
                Name = "Flying",
                Value = true,
                Parent = p9
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
