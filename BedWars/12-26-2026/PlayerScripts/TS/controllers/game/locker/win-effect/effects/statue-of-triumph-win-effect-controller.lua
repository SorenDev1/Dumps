-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager, WatchCharacter = out.AnimationUtil, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local t1 = {
    CFrame.Angles(0, 0, 0),
    CFrame.Angles(0, 1.5707963267948966, 0),
    CFrame.Angles(0, 3.141592653589793, 0),
    CFrame.Angles(0, 4.71238898038469, 0)
}
local t2 = {
    AnimationType.TRIUMPH_STATUE_1_FRAME,
    AnimationType.TRIUMPH_STATUE_2_FRAME,
    AnimationType.TRIUMPH_STATUE_3_FRAME,
    AnimationType.TRIUMPH_STATUE_4_FRAME
}
local t3 = {
    AnimationType.TRIUMPH_STATUE_1,
    AnimationType.TRIUMPH_STATUE_2,
    AnimationType.TRIUMPH_STATUE_3,
    AnimationType.TRIUMPH_STATUE_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "StatueOfTriumphWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.STATUE_OF_TRIUMPH)
    p1.Name = "StatueOfTriumphWinEffectController"
    p1.characterClones = {}
    p1.statuePositions = {}
    p1.statuePrimaryParts = {}
    p1.statueHighlightMaids = {}
    p1.playersThatHaveWinEffect = {}
    p1.statueAnimMap = {}
    p1.playersCheckedForPreload = {}
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), AnimationType (copy), WinEffectType (copy), default (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    Players.LocalPlayer.CharacterAdded:Connect(function(p3) -- line: 57
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), AnimationType (copy), WinEffectType (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3)

        if PlayerFromCharacter and p2.playersThatHaveWinEffect[PlayerFromCharacter] == nil then
            p2.playersCheckedForPreload[PlayerFromCharacter] = true

            if p3:GetAttribute("WinEffect") == WinEffectType.STATUE_OF_TRIUMPH and not p2.isPreloaded then
                KnitClient.Controllers.PreloadController:runPreload({
                    animations = {
                        AnimationType.TRIUMPH_STATUE_1,
                        AnimationType.TRIUMPH_STATUE_2,
                        AnimationType.TRIUMPH_STATUE_3,
                        AnimationType.TRIUMPH_STATUE_4,
                        AnimationType.TRIUMPH_STATUE_1_FRAME,
                        AnimationType.TRIUMPH_STATUE_2_FRAME,
                        AnimationType.TRIUMPH_STATUE_3_FRAME,
                        AnimationType.TRIUMPH_STATUE_4_FRAME
                    }
                })
                p2.isPreloaded = true
            end
        end
    end)
    WatchCharacter(function(p4, _) -- line: 69
        -- upvalues: p2 (copy)
        if p2.playersThatHaveWinEffect[p4] ~= nil then
            p2:createGoldCrownOnDeath(p4)
            p2:createStatueHitbox(p4)
        end
    end)
    default.Client:Get("GetStatueWinEffectClone"):Connect(function(p6) -- line: 77
        -- upvalues: p2 (copy)
        for v4, v5 in p6.clones do
            local _ = v4 - 1

            table.insert(p2.characterClones, v5)
        end

        p2:createStatues()
    end)
    default.Client:Get("GetStatueWinEffectPositions"):Connect(function(p7) -- line: 89
        -- upvalues: p2 (copy)
        table.insert(p2.statuePositions, p7.statuePosition)
    end)
end

function self.onWin(p8, p9) -- line: 95
    -- upvalues: AudioManager (copy), RunService (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy), WeldUtil (copy)
    p8.playersThatHaveWinEffect[p9] = true

    local Character = p9.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v6 = p8:createGoldCrown(p9)
    local v7 = p8:createSpotLight(p9)
    local v8 = false
    local v9 = TweenService:Create(v7.Root.LightBeam, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0.9
    })

    v9:Play()
    v9.Completed:Connect(function() -- line: 113
        -- upvalues: p8 (copy), p9 (copy), v8 (ref), default (copy)
        v8 = true
        default.Client:Get("StatueWinEffectAddClone"):SendToServer({})
        p8:createStatueHitbox(p9)
    end)
    task.delay(1, function() -- line: 118
        -- upvalues: p9 (copy), AudioManager (copy), GameSound (copy)
        local Character = p9.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            AudioManager:playAudio(GameSound.TRIUMPH_WIN_EFFECT_LIGHT, {
                parent = p9.Character.PrimaryPart,
                position = p9.Character.PrimaryPart.Position
            })
        end
    end)
    TweenService:Create(v7.Root.LightPart.LightAttachment.PointLight, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Brightness = 2.5
    }):Play()
    TweenService:Create(v7.Root.LightSource, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Transparency = 0
    }):Play()
    task.delay(1.75, function() -- line: 136
        -- upvalues: v7 (copy), TweenService (copy)
        v7.Root.LightBeam.WeldConstraint.Enabled = true
        TweenService:Create(v7.Root.Ground.TopSurfaceGui.ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            ImageTransparency = 0.5
        }):Play()
        TweenService:Create(v7.Root.Ground.BottomSurfaceGui.ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            ImageTransparency = 0.5
        }):Play()
    end)

    local n1 = 0
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local n2 = 0
    local Y = v6.Handle.Position.Y
    local v10 = false

    RunService.Heartbeat:Connect(function() -- line: 152
        -- upvalues: p9 (copy), v6 (copy), v7 (copy), v8 (ref), n1 (ref), ServerTimeNow (copy), n2 (ref), Y (copy), v10 (ref), Workspace (copy), WeldUtil (copy)
        if p9.Character then
            local PrimaryPart = p9.Character.PrimaryPart

            if not PrimaryPart then
                return nil
            end

            v7:PivotTo(PrimaryPart.CFrame)

            if not v8 then
                n1 = Workspace:GetServerTimeNow() - ServerTimeNow

                local v12 = math.clamp(n1 / 2, 0, 1)
                local v13 = v7.Root.LightBeam.Position:Lerp(v7.Root.Ground.Position, v12)

                v7.Root.LightBeam.CFrame = CFrame.new(v7.Root.Ground.CFrame.Position.X, v13.Y + 56.5, v7.Root.Ground.CFrame.Position.Z)
            elseif v8 and not v10 then
                if n2 > 4 then
                    v10 = true
                    v6.Handle.CanCollide = true
                    v6.Handle.CanTouch = true
                    WeldUtil:weldAccessory(p9.Character, v6)
                end

                n2 = Workspace:GetServerTimeNow() - ServerTimeNow

                local v16 = 1 - math.pow(1 - math.clamp(n2 / 4, 0, 1), 2)
                local v18 = Y + (p9.Character.PrimaryPart.Position.Y + 2.5 - Y) * v16
                local X, Z = p9.Character.PrimaryPart.Position.X, p9.Character.PrimaryPart.Position.Z

                v6.Handle.CFrame = CFrame.new(X, v18, Z)
            end
        end
    end)
end

function self.createGoldCrown(_, p11) -- line: 183
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Misc.GoldCrownWearable:Clone()

    clone.Parent = Workspace
    clone.Handle:PivotTo(p11.Character.PrimaryPart.CFrame + Vector3.new(0, 115, 0))
    clone.Handle.CanCollide = false
    clone.Handle.CanTouch = false

    return clone
end

function self.createSpotLight(_, p13) -- line: 194
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.TriumphLight:Clone()

    clone.Parent = Workspace
    clone:PivotTo(p13.Character.PrimaryPart.CFrame)

    return clone
end

function self.createGoldCrownOnDeath(_, p15) -- line: 200
    -- upvalues: ReplicatedStorage (copy), WeldUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.GoldCrownWearable:Clone()

    if not p15.Character then
        return nil
    end

    clone.Parent = p15.Character
    clone.Handle.CanCollide = true
    clone.Handle.CanTouch = true
    WeldUtil:weldAccessory(p15.Character, clone)
end

function self.createStatues(p16) -- line: 210
    -- upvalues: AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), v1 (copy), ArmorSlot (copy), GameSound (copy), EffectUtil (copy), t1 (copy)
    local characterClones = p16.characterClones

    local function v19(p17) -- line: 212
        -- upvalues: KnitClient2 (copy), ArmorSlot (copy)
        local Descendants = p17:GetDescendants()

        local function v20(p18) -- line: 214
            if not p18:IsA("BasePart") or p18.Name == "HumanoidRootPart" then
                if p18:IsA("Decal") then
                    p18.Transparency = 0
                end
            else
                p18.Transparency = 0
                p18.Material = Enum.Material.Concrete
            end
        end

        for v21, v22 in Descendants do
            local _ = v21 - 1

            if not v22:IsA("BasePart") or v22.Name == "HumanoidRootPart" then
                if v22:IsA("Decal") then
                    v22.Transparency = 0
                end
            else
                v22.Transparency = 0
                v22.Material = Enum.Material.Concrete
            end
        end

        KnitClient2.Controllers.EntityHighlightController:highlight(p17, {
            transparency = 0,
            lastsForever = true,
            color = Color3.fromRGB(120, 120, 120),
            shouldApplyToPart = function(p19) -- shouldApplyToPart | line: 229
                -- upvalues: ArmorSlot (copy)
                local Accessory = p19:FindFirstAncestorWhichIsA("Accessory")

                if not Accessory or Accessory:GetAttribute("ArmorSlot") ~= ArmorSlot.HELMET then
                    return p19.Name ~= "StatuePodium"
                end

                local Descendants = Accessory:GetDescendants()

                local function v23(p20) -- line: 234
                    if p20:IsA("Texture") then
                        p20.Transparency = 1
                    end
                end

                for v24, v25 in Descendants do
                    local _ = v24 - 1

                    if v25:IsA("Texture") then
                        v25.Transparency = 1
                    end
                end

                return false
            end
        })
    end

    for v26, v27 in characterClones do
        v19(v27, v26 - 1, characterClones)
    end

    local v28 = false
    local n3 = 0

    while true do
        if v28 then
            n3 += 1
        else
            v28 = true
        end

        if n3 < #p16.statuePositions then
            local v29 = n3 % #p16.characterClones
            local v30 = p16.characterClones[v29 + 1]

            if v30 then
                local clone = v30:Clone()

                clone.Parent = Workspace
                p16:playFreezeAnimation(clone)

                if clone.PrimaryPart then
                    clone.PrimaryPart.CollisionGroup = "Statue"
                    p16.statuePrimaryParts[clone.PrimaryPart] = clone
                end

                local v32 = t1[math.floor(math.random() * #t1) + 1]

                AudioManager:playAudio(GameSound.TRIUMPH_WIN_EFFECT_STATUE, {
                    position = p16.statuePositions[n3 + 1]
                })

                local v33 = p16.statuePositions[n3 + 1]

                clone:PivotTo(CFrame.new(v33 + Vector3.new(0, -8, 0)) * v32)

                local HumanoidRootPart = clone.HumanoidRootPart
                local v34 = TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
                local v35 = p16.statuePositions[n3 + 1]

                TweenService:Create(HumanoidRootPart, v34, {
                    CFrame = CFrame.new(v35 + Vector3.new(0, 7.7, 0)) * v32
                }):Play()

                local t8 = {}

                for v36, descendant in (clone:GetDescendants()) do
                    local _ = v36 - 1

                    if not descendant:IsA("BasePart") or descendant.Name == "HolyRays" then
                        if descendant:IsA("Texture") and v1.startsWith(descendant.Name, "entity-highlight-texture:") then
                            table.insert(t8, descendant)
                        end
                    else
                        descendant.CanCollide = true
                    end
                end

                p16.statueHighlightMaids[clone] = t8

                local clone2 = ReplicatedStorage.Assets.Effects.StatueSummon:Clone()

                clone2.Parent = clone
                clone2.Position = p16.statuePositions[n3 + 1] + Vector3.new(0, -5, 0)
                EffectUtil:enableInstanceEffect(clone2)
                task.delay(6, function() -- line: 322
                    -- upvalues: clone2 (copy)
                    clone2:Destroy()
                end)
                task.wait(0.5)
            end

            continue
        end

        break
    end

    local characterClones2 = p16.characterClones

    local function v37(p21) -- line: 329
        return p21:Destroy()
    end

    for v38, v39 in characterClones2 do
        local _ = v38 - 1

        v39:Destroy()
    end
end

function self.createStatueHitbox(p22, p23) -- line: 336
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.StatueHitbox:Clone()

    if not p23.Character then
        return nil
    end

    WeldUtil:weldAccessory(p23.Character, clone)
    clone.Handle.Touched:Connect(function(p24) -- line: 342
        -- upvalues: p22 (copy), AudioManager (copy), TweenService (copy), GameSound (copy), EffectUtil (copy)
        if p22.statuePrimaryParts[p24] == nil then
            return
        end

        local v40 = p22.statuePrimaryParts[p24]

        p22.statuePrimaryParts[p24] = nil

        local StatuePodium

        if v40 ~= nil then
            StatuePodium = v40:FindFirstChild("StatuePodium")

            if StatuePodium ~= nil then
                StatuePodium = StatuePodium:FindFirstChild("HolyRays")
            end
        else
            StatuePodium = v40
        end

        if not v40 or not StatuePodium then
            return nil
        end

        EffectUtil:enableInstanceEffect(StatuePodium)

        local v41 = p22.statueHighlightMaids[v40]

        if v41 ~= nil then
            local function v42(p25) -- line: 366
                -- upvalues: TweenService (copy)
                TweenService:Create(p25, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Transparency = 1
                }):Play()
            end

            for v43, v44 in v41 do
                v42(v44, v43 - 1, v41)
            end
        end

        AudioManager:playAudio(GameSound.TRIUMPH_WIN_EFFECT_PURIFY, {
            position = StatuePodium.Position
        })
        task.delay(2, function() -- line: 378
            -- upvalues: v40 (copy), StatuePodium (ref), p22 (copy)
            local Descendants = StatuePodium:GetDescendants()

            local function v45(p26) -- line: 380
                if p26:IsA("ParticleEmitter") then
                    p26.Enabled = false
                end
            end

            for v46, v47 in Descendants do
                local _ = v46 - 1

                if v47:IsA("ParticleEmitter") then
                    v47.Enabled = false
                end
            end

            p22:playStatueAnimation(v40)
        end)
    end)
end

function self.playFreezeAnimation(p27, p28) -- line: 393
    -- upvalues: AnimationUtil (copy), GameAnimationUtil (copy), t2 (copy)
    local v49 = math.floor(math.random() * #t2)
    local v50 = t2[v49 + 1]
    local Humanoid = p28:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    local v51 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(v50), {
        looped = true
    })

    p27.statueAnimMap[p28] = v49

    return v51
end

function self.playStatueAnimation(p29, p30) -- line: 409
    -- upvalues: AnimationUtil (copy), TweenService (copy), GameAnimationUtil (copy), t3 (copy)
    local v52 = p29.statueAnimMap[p30]

    if v52 == nil then
        return nil
    end

    local v53 = t3[v52 + 1]
    local Humanoid = p30:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    local v54 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(v53), {
        looped = false
    })

    if not v54 then
        return nil
    end

    v54:GetMarkerReachedSignal("end"):Connect(function() -- line: 428
        -- upvalues: p30 (copy), v54 (copy), TweenService (copy)
        v54:AdjustSpeed(0)

        local Descendants = p30:GetDescendants()

        local function v55(p31) -- line: 431
            -- upvalues: TweenService (copy)
            if p31:IsA("BasePart") and p31.Name ~= "HumanoidRootPart" and p31.Name ~= "StatuePodium" then
                TweenService:Create(p31, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Transparency = 1,
                    CanCollide = false
                }):Play()
            elseif p31:IsA("Decal") then
                TweenService:Create(p31, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Transparency = 1
                }):Play()
            end
        end

        for v56, v57 in Descendants do
            v55(v57, v56 - 1, Descendants)
        end
    end)

    return v54
end

KnitClient.CreateController(self.new())

return nil
