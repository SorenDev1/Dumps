-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local WatchCharacter, WatchCollectionTag = out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SheepState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "sheep-herder", "sheep-state").SheepState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "SheepController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: make (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SHEEP_HERDER)
    p1.Name = "SheepController"
    p1.sheepModelFolder = make("Folder", {
        Name = "SheepModel",
        Parent = Workspace
    })
    p1.untamedSheep = {}
    p1.highlightedSheep = {}
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 54
end

function self.onKitLocalDeactivated(_) -- line: 56
end

function self.onKitReplicationActivated(p6, _) -- line: 58
    -- upvalues: WatchCollectionTag (copy)
    WatchCollectionTag("SheepData", function(p8) -- line: 59
        -- upvalues: p6 (copy)
        p6:createSheepModel(p8)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 63
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 65
end

function self.onAbilityUsed(_, _, _) -- line: 67
end

function self.createSheepModel(p16, p17) -- line: 69
    -- upvalues: GameQueryUtil (copy), Maid (copy), make (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), SheepState (copy)
    if not p17:WaitForChild("SheepModel", 5) then
        default.Warn("Timed out waiting for " .. p17:GetFullName() .. ".SheepModel")

        return nil
    end

    if p17:WaitForChild("Owner", 5) then
        if p17.Parent == nil then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.Sheep.Sheep1:Clone()

        clone.PrimaryPart.Anchored = true

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                GameQueryUtil:setQueryIgnored(descendant, true)

                if descendant.Transparency == 0 then
                    TweenService:Create(descendant, TweenInfo.new(0.3), {
                        Transparency = 0
                    })
                end
            end
        end

        p17.SheepModel.Value = clone
        make("ObjectValue", {
            Name = "SheepData",
            Value = p17,
            Parent = clone
        })
        clone.Parent = p16.sheepModelFolder
        CollectionService:AddTag(clone, "SheepModel")

        local v3 = Maid.new()

        p17.AncestryChanged:Connect(function(_, p19) -- line: 107
            -- upvalues: v3 (copy)
            if p19 == nil then
                v3:DoCleaning()
            end
        end)
        v3:GiveTask(function() -- line: 112
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local v4 = Maid.new()
        local SheepState2 = p17:GetAttribute("SheepState")

        p17:GetAttributeChangedSignal("SheepState"):Connect(function(_) -- line: 125
            -- upvalues: p16 (copy), p17 (copy), clone (copy), v4 (ref), SheepState2 (copy), SheepState (copy)
            local SheepState3 = p17:GetAttribute("SheepState")

            v4:DoCleaning()

            if SheepState3 == SheepState.IDLE then
                v4 = p16:idleSheep(p17, clone)
            elseif SheepState3 == SheepState.TAMED then
                v4 = p16:tameSheep(p17, clone, SheepState2 ~= SheepState.TAMED)
            end
        end)

        local SheepState3 = p17:GetAttribute("SheepState")

        v4:DoCleaning()

        if SheepState3 == SheepState.IDLE then
            v4 = p16:idleSheep(p17, clone)
        elseif SheepState3 == SheepState.TAMED then
            v4 = p16:tameSheep(p17, clone, SheepState2 ~= SheepState.TAMED)
        end

        if p17:GetAttribute("SheepOwnerUserId") == Players.LocalPlayer.UserId then
            p16.untamedSheep[p17] = true
            v3:GiveTask(function() -- line: 133
                -- upvalues: p16 (copy), p17 (copy)
                p16.untamedSheep[p17] = nil
            end)
            p16:highlightRandomUntamedSheeps()
        end

        return clone
    end

    default.Warn("Timed out waiting for " .. p17:GetFullName() .. ".Owner")

    return nil
end

function self.highlightRandomUntamedSheeps(p21) -- line: 142
    -- upvalues: RandomUtil (copy), make (copy), SheepState (copy), self (copy)
    if p21.thread then
        task.cancel(p21.thread)
        p21.thread = nil
    end

    p21.thread = task.delay(20, function() -- line: 147
        -- upvalues: p21 (copy), RandomUtil (copy), make (copy), SheepState (copy), self (copy)
        local n1 = 0

        while true do
            local n2 = 0

            for _ in p21.highlightedSheep do
                n2 += 1
            end

            local v7 = n2 < self.MAX_HIGHLIGHTED_SHEEP

            if v7 then
                local n3 = 0

                for _ in p21.untamedSheep do
                    n3 += 1
                end

                v7 = n3 > 0 and n1 < 2
            end

            if v7 then
                n1 += 1

                local t4 = {}
                local n4 = 0

                for v8 in p21.untamedSheep do
                    n4 += 1
                    t4[n4] = v8
                end

                local v9 = RandomUtil.fromList(unpack(t4))

                p21.untamedSheep[v9] = nil

                local Value = v9.SheepModel.Value

                if Value and v9:GetAttribute("SheepState") ~= SheepState.TAMED then
                    p21.highlightedSheep[v9] = true

                    local v10 = make("Highlight", {
                        Name = "SheepHighlight",
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        Parent = Value,
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    })

                    v9:GetAttributeChangedSignal("SheepState"):Connect(function() -- line: 201
                        -- upvalues: v9 (copy), v10 (copy), p21 (copy), SheepState (copy)
                        if v9:GetAttribute("SheepState") ~= SheepState.TAMED then
                            return
                        end

                        p21.highlightedSheep[v9] = nil
                        v10:Destroy()
                        p21:highlightRandomUntamedSheeps()
                    end)
                    v9.AncestryChanged:Connect(function(_, p23) -- line: 207
                        -- upvalues: v9 (copy), v10 (copy), p21 (copy)
                        if p23 ~= nil then
                            return
                        end

                        p21.highlightedSheep[v9] = nil
                        v10:Destroy()
                        p21:highlightRandomUntamedSheeps()
                    end)
                end

                continue
            end

            break
        end

        p21.thread = nil
    end)
end

function self.idleSheep(_, p25, p26) -- line: 217
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v11 = true
    local v12 = Maid.new()

    v12:GiveTask(function() -- line: 220
        -- upvalues: v11 (ref)
        v11 = false
    end)
    p25.AncestryChanged:Connect(function(_, p28) -- line: 223
        -- upvalues: v12 (copy)
        if p28 == nil then
            v12:DoCleaning()
        end
    end)
    p26:PivotTo(CFrame.new(p25:GetAttribute("SheepIdlePosition")) * CFrame.Angles(0, p25:GetAttribute("RandomFloat") * 3.141592653589793 * 2, 0))

    if Players.LocalPlayer.UserId ~= p25:GetAttribute("SheepOwnerUserId") then
        for _, descendant in p26:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1
            end
        end
    end

    task.spawn(function() -- line: 239
        -- upvalues: p26 (copy), v11 (ref), KnitClient (copy), Players (copy)
        local n5 = 0

        while true do
            local v13 = task.wait(0.2)

            if v13 ~= 0 and v13 == v13 then
                v13 = v13 and v11
            end

            local Character, v14

            if v13 == 0 then
                v14 = true
            elseif v13 == v13 and v13 then
                Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                v14 = false
            else
                v14 = true
            end

            if v14 then
                break
            end

            if Character and p26.PrimaryPart and (Character.Position - p26.PrimaryPart.Position).Magnitude <= 10 and not (tick() < n5 + 2) then
                n5 = tick()
                task.spawn(function() -- line: 267
                    -- upvalues: p26 (copy), KnitClient (copy)
                    KnitClient.Controllers.SheepHerderKitController:tameSheep(p26)
                end)
            end
        end
    end)

    local v15 = GameAnimationUtil:getAnimation(AnimationType.SHEEP_IDLE)
    local track = p26.AnimationController.Animator:LoadAnimation(v15)

    track:Play()
    v12:GiveTask(function() -- line: 276
        -- upvalues: track (copy)
        track:Stop()
        track:Destroy()
    end)

    return v12
end

function self.tameSheep(_, p30, p31, p32) -- line: 282
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), WatchCharacter (copy), Maid (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v16 = tick()
    local PrimaryPartPosition = p31.PrimaryPart.Position
    local v17 = p30:GetAttribute("SheepOwnerUserId") == Players.LocalPlayer.UserId

    if p32 then
        local v18 = RandomUtil.fromList(GameSound.SHEEP_TAME_1, GameSound.SHEEP_TAME_2, GameSound.SHEEP_TAME_3)
        local t5 = {}

        if v17 then
            t5.position = nil
            t5.parent = nil
        else
            t5.position = PrimaryPartPosition
            t5.parent = p31.PrimaryPart
        end

        t5.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v18, t5)

        if v17 then
            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.TAME_SHEEP)
        end
    end

    local v19 = true
    local v20 = Maid.new()

    v20:GiveTask(function() -- line: 298
        -- upvalues: v19 (ref)
        v19 = false
    end)
    p30.AncestryChanged:Connect(function(_, p34) -- line: 301
        -- upvalues: v20 (copy)
        if p34 == nil then
            v20:DoCleaning()
        end
    end)

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v21 = Character

    v20:GiveTask(WatchCharacter(function(p35, p36, _) -- line: 311
        -- upvalues: v21 (ref), Players (copy)
        if p35 ~= Players.LocalPlayer then
            return nil
        end

        if not p36.PrimaryPart then
            p36:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        v21 = p36.PrimaryPart
    end))

    local SheepIndex = p30:GetAttribute("SheepIndex")

    v20:GiveTask(p30:GetAttributeChangedSignal("SheepIndex"):Connect(function() -- line: 321
        -- upvalues: p30 (copy), SheepIndex (ref)
        SheepIndex = p30:GetAttribute("SheepIndex")
    end))

    local RandomFloat = p30:GetAttribute("RandomFloat")
    local Y = PrimaryPartPosition.Y
    local n6 = 0

    v20:GiveTask(RunService.Heartbeat:Connect(function(p38) -- line: 327
        -- upvalues: p31 (copy), v16 (copy), PrimaryPartPosition (copy), v21 (ref), SheepIndex (ref), RandomFloat (copy), Y (ref), n6 (ref), GameQueryUtil (copy)
        n6 += p38

        if v21 == nil then
            return nil
        end

        local v23 = SheepIndex % 2 == 0

        if SheepIndex == 0 then
            v23 = false
        end

        local v24 = if SheepIndex > 0 then Vector3.new(0, -0.5, 3) + Vector3.new(math.floor((SheepIndex + 1) / 2) * 2.1 * (if v23 then 1 else -1), 0, 0) + Vector3.new(0, 0, math.floor((SheepIndex + 1) / 2) * 2.7) else Vector3.new(0, -0.5, 3)
        local v30 = v21.CFrame * v24
        local v31 = RaycastParams.new()

        v31.CollisionGroup = "Players"

        local v32 = GameQueryUtil:raycast(v30 + Vector3.new(0, 9, 0), Vector3.new(0, -60, 0), v31)
        local Y2 = v30.Y

        if if v32 == nil then v32 else v32.Position then
            Y2 = v32.Position.Y + 2
        end

        local v33 = Y2 - Y
        local v35 = math.max(math.abs(v33) / 3, 1)
        local v38 = math.clamp(v33, p38 * -40 * v35, p38 * 40 * v35)
        local v40 = Vector3.new(v30.X, Y + v38, v30.Z)

        Y = v40.Y

        local v43 = v40 + Vector3.new(0, math.sin(n6 * 2 + 6.283185307179586 * RandomFloat) * 0.8, 0)
        local LookVector = v21.CFrame.LookVector
        local v44 = CFrame.new(v43, v43 + LookVector)

        if tick() - v16 < 1 then
            local LookVector = v21.CFrame.LookVector
            local v45 = CFrame.new(PrimaryPartPosition, PrimaryPartPosition + LookVector)
            local Position = v44.Position
            local v46 = v45:Lerp(v44, (tick() - v16) / 1)

            v44 = CFrame.new(v46.Position, Position)
        end

        p31:PivotTo(v44)
    end))

    local v47 = GameAnimationUtil:getAnimation(AnimationType.SHEEP_WALK)
    local track = p31.AnimationController.Animator:LoadAnimation(v47)

    track:Play()
    track:AdjustSpeed(0.5)
    track.TimePosition = RandomFloat * track.Length
    v20:GiveTask(function() -- line: 393
        -- upvalues: track (copy)
        track:Stop()
        track:Destroy()
    end)

    return v20
end

self.MAX_HIGHLIGHTED_SHEEP = 2
KnitClient.CreateController(self.new())

return nil
