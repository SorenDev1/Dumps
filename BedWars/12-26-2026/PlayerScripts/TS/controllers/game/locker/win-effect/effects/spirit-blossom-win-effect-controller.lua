-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local OutQuad, OutQuart = v1.OutQuad, v1.OutQuart
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, RunService = services.Lighting, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local isSurfaceBlock = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").isSurfaceBlock
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local t1 = {
    GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_1,
    GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_2,
    GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_3,
    GameSound.FLOWER_PLANT,
    GameSound.FLOWER_BLOOM,
    GameSound.HALLOWEEN_LUCKY_BLOCK_PLANT,
    GameSound.FROSTQUEEN_LYLA_FLOWERBLOOM,
    GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_1,
    GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_2,
    GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_3
}
local t2 = {
    "Flower_Frost_Queen",
    "Flower_Nightmare_Victorious",
    "Flower_Platinum_Victorious",
    "Flower_Diamond_Victorious"
}
local t3 = {
    "SpiritFlower1Small",
    "SpiritFlower2Small",
    "SpiritFlower3Small",
    "SpiritFlowerTall"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "SpiritBlossomWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: make (copy), Workspace (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.SPIRIT_BLOSSOM)
    p1.Name = "SpiritBlossomWinEffectController"
    p1.floweredBlocks = {}
    p1.flowerFolder = make("Folder", {
        Name = "FlowerWinEffectModels",
        Parent = Workspace
    })
    p1.spiritFolder = make("Folder", {
        Name = "SpiritWinEffectModels",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), WinEffect (copy), t1 (copy)
    WinEffect.KnitStart(p2)
    default2.Client:OnEvent("SpiritBlossomWinEffectSetupComplete", function(p3) -- line: 60
        -- upvalues: p2 (copy), AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), t1 (copy)
        local winningPlayer = p3.winningPlayer

        if Players.LocalPlayer == winningPlayer then
            p2:orientCamera()
            KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = false,
                constantSpeedMultiplier = 6
            })
        end

        local n1 = 0
        local n2 = 0

        RunService.Heartbeat:Connect(function() -- line: 71
            -- upvalues: winningPlayer (copy), n1 (ref), n2 (ref), p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), t1 (copy)
            if tick() - n1 < 0.1 then
                return nil
            end

            local Character = winningPlayer.Character

            if not Character then
                return nil
            end

            if p2:addFlowersToBlocksAroundPlayer(winningPlayer, 20) and tick() - n2 > 0.25 + math.random() then
                local v4 = RandomUtil.fromList(unpack(t1))
                local t7 = {
                    volumeMultiplier = 2,
                    rollOffMaxDistance = 150,
                    rollOffMinDistance = 20
                }
                local PrimaryPart = Character.PrimaryPart

                t7.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
                t7.category = AudioCategory.COSMETICS
                AudioManager:playAudio(v4, t7)
                n2 = tick()
            end

            n1 = tick()
        end)
        p2:putTreeInCenter(p3.centerPos)

        if Players.LocalPlayer ~= winningPlayer then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.SpiritBlossomGroundEffect:Clone()

        clone.Parent = Workspace

        local function v5(p4, p5) -- line: 105
            for v6, descendant in (p4:GetDescendants()) do
                local _ = v6 - 1

                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = p5

                    if not p5 then
                        descendant:Clear()
                    end
                end
            end
        end

        RunService.Heartbeat:Connect(function() -- line: 119
            -- upvalues: winningPlayer (copy), clone (copy), v5 (copy), GameQueryUtil (copy)
            local Character = winningPlayer.Character

            if Character ~= nil then
                local v7 = RaycastParams.new()

                v7.FilterType = Enum.RaycastFilterType.Exclude
                v7.FilterDescendantsInstances = { Character }

                local v8 = GameQueryUtil:raycast(Character:GetPivot().Position, Vector3.new(0, -200, 0), v7)

                if if v8 == nil then v8 else v8.Instance then
                    v5(clone, true)
                    clone.Position = v8.Position + Vector3.new(0, 1, 0)

                    return
                end
            end

            v5(clone, false)

            return nil
        end)
    end)
end

function self.onWin(_, _) -- line: 145
    -- upvalues: AudioCategory (copy), AudioManager (copy), Lighting (copy), TweenService (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.SPIRIT_ISLAND, {
        fadeInTime = 2,
        fadeOutTime = 2,
        category = AudioCategory.COSMETICS
    })

    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere then
        TweenService:Create(Atmosphere, TweenInfo.new(1), {
            Glare = 0.3,
            Haze = 10,
            Color = Color3.fromRGB(231, 195, 197),
            Decay = Color3.fromRGB(135, 70, 156)
        }):Play()
    end
end

function self.spawnSpirit(p8, p9) -- line: 162
    -- upvalues: RandomUtil (copy), ReplicatedStorage (copy), RunService (copy)
    local v9 = RandomUtil.fromList(unpack({
        "PinkSpirit",
        "BlueSpirit",
        "PurpleSpirit"
    }))
    local v10 = ReplicatedStorage.Assets.Effects:FindFirstChild(v9)

    if v10 ~= nil then
        v10 = v10:Clone()
    end

    if v10 == nil then
        return nil
    end

    v10:PivotTo(CFrame.new(p9))
    v10.Parent = p8.spiritFolder

    local n3 = 0

    RunService.Heartbeat:Connect(function(p10) -- line: 176
        -- upvalues: p9 (copy), v10 (ref), n3 (ref)
        if not v10.Parent then
            return nil
        end

        n3 += p10

        local v12 = math.sin(p10 * 2) * 5
        local v13 = CFrame.new(p9)
        local v15 = CFrame.Angles(0, math.rad(n3 * 50), 0)
        local v16 = Vector3.new(0, v12, 0)

        v10:PivotTo(v13 * v15 + v16)
    end)
end

function self.putTreeInCenter(_, p12) -- line: 189
    -- upvalues: GameQueryUtil (copy), OutQuart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
    local clone = ReplicatedStorage.Assets.Effects.SpiritTree:Clone()

    if clone == nil then
        return nil
    end

    local v17 = RaycastParams.new()

    v17.FilterType = Enum.RaycastFilterType.Include
    v17.FilterDescendantsInstances = { Workspace.Map }

    local v18 = GameQueryUtil:raycast(p12, Vector3.new(0, -200, 0), v17)
    local v19 = if if v18 == nil then v18 else v18.Position then v18.Position else p12

    clone:ScaleTo(0.2)
    clone:PivotTo(CFrame.new(v19))
    clone.Parent = Workspace
    default(5, OutQuart, function(p13) -- line: 210
        -- upvalues: clone (copy)
        clone:ScaleTo(p13)
    end, 0.2, 3):Play()
end

function self.addFlowersToBlocksAroundPlayer(p14, p15, p16) -- line: 215
    local v20 = p14:getSurroundingBlocks(p15, p16)

    if next(v20) == nil then
        return false
    end

    local n4 = 0

    for v21 in v20 do
        if p14.floweredBlocks[v21] == nil then
            p14:addFlowersToBlock(v21)
            p14.floweredBlocks[v21] = true
            n4 += 1
        end
    end

    return n4 > 0
end

function self.addFlowersToBlock(p17, p18) -- line: 231
    -- upvalues: BlockEngine (copy), RandomUtil (copy), OutQuad (copy), OutQuart (copy), ReplicatedStorage (copy), default (copy), t2 (copy), t3 (copy)
    local v22 = BlockEngine:getWorldPosition(p18)

    if math.random() < 0.03 then
        p17:spawnSpirit(v22 + Vector3.new(math.random(-1, 1), 4 + math.random(0, 8), math.random(-1, 1)))
    end

    if math.random() < 0.3 then
        return nil
    end

    local v25 = if math.random() < 0.85 then "Flower" else "Spirit"
    local v26, v27

    if v25 == "Flower" then
        local v28 = RandomUtil.fromList(unpack(t2))
        local v29 = ReplicatedStorage.Assets.Effects.Lyla:FindFirstChild(v28)

        if v29 ~= nil then
            v29 = v29:Clone()
        end

        v27 = v29
        v26 = v29
    elseif v25 == "Spirit" then
        local v30 = RandomUtil.fromList(unpack(t3))
        local v31 = ReplicatedStorage.Assets.Effects:FindFirstChild(v30)

        if v31 ~= nil then
            v31 = v31:Clone()
        end

        v27 = v31
        v26 = v31
    end

    if v27 == nil then
        return nil
    end

    local Descendants = v27:GetDescendants()

    local function v32(p19) -- line: 262
        if p19:IsA("ParticleEmitter") then
            p19:Destroy()
        elseif p19:IsA("Trail") then
            p19:Destroy()
        elseif p19:IsA("Beam") then
            p19:Destroy()
        end
    end

    for v33, v34 in Descendants do
        local _ = v33 - 1

        if v34:IsA("ParticleEmitter") then
            v34:Destroy()
        elseif v34:IsA("Trail") then
            v34:Destroy()
        elseif v34:IsA("Beam") then
            v34:Destroy()
        end
    end

    local v35 = CFrame.new(v22)
    local v37 = Vector3.new(math.random(-1, 1), -1, math.random(-1, 1))
    local v39 = CFrame.Angles(0, math.rad((math.random(0, 360))), 0)

    v27:PivotTo((v35 + v37) * v39)
    v27:ScaleTo(0.25)
    v27.Parent = p17.flowerFolder

    local Position = v27:GetPivot().Position
    local v40 = v27:GetPivot().Position + Vector3.new(0, 1, 0)

    default(0.9 + math.random() * 0.2, OutQuad, function(p20) -- line: 281
        -- upvalues: v26 (ref), Position (copy), v40 (copy)
        local v42 = v26

        if v42 ~= nil then
            v42:PivotTo(CFrame.new(Position:Lerp(v40, p20)))
        end
    end, 0, 1):Play()
    default(0.9 + math.random() * 0.2, OutQuart, function(p21) -- line: 288
        -- upvalues: v26 (ref)
        local v43 = v26

        if v43 ~= nil then
            v43:ScaleTo(p21)
        end
    end, 0.25, 1):Play()
end

function self.getSurroundingBlocks(p22, p23, p24) -- line: 296
    -- upvalues: BlockEngine (copy), BLOCK_SIZE (copy)
    local Character = p23.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return {}
    end

    local v44 = p23.Character.PrimaryPart.CFrame.LookVector * -1
    local v45 = p23.Character.PrimaryPart.CFrame + v44 * (p24 / 2)
    local v47 = Vector3.new(p24, p24 * 6, p24)
    local t9 = {}
    local n5 = 0
    local v48 = false

    while true do
        if v48 then
            n5 += BLOCK_SIZE
        else
            v48 = true
        end

        if n5 < v47.X then
            local n6 = 0
            local v49 = false

            while true do
                if v49 then
                    n6 += BLOCK_SIZE
                else
                    v49 = true
                end

                if n6 < v47.Y then
                    local n7 = 0
                    local v50 = false

                    while true do
                        if v50 then
                            n7 += BLOCK_SIZE
                        else
                            v50 = true
                        end

                        if not (n7 < v47.Z) then
                            break
                        end

                        local v51 = v45 * (Vector3.new(n5, n6, n7) - v47 / 2)
                        local v52 = BlockEngine:getBlockPosition(v51)

                        if p22:validatePosition(p23, v51, p24) then
                            t9[v52] = true
                        end
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t9
end

function self.makeDebugPart(_, p26, p27) -- line: 363
    -- upvalues: Workspace (copy)
    local Part = Instance.new("Part")

    Part.Size = Vector3.new(1, 1, 1)
    Part.Position = p26
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Color = p27
    Part.Parent = Workspace
    Part.Transparency = 0.6
    task.delay(1, function() -- line: 374
        -- upvalues: Part (copy)
        Part:Destroy()
    end)
end

function self.validatePosition(_, p29, p30, p31) -- line: 378
    -- upvalues: BlockEngine (copy), BLOCK_SIZE (copy), isSurfaceBlock (copy)
    local Character = p29.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return false
    end

    local PrimaryPartPosition = p29.Character.PrimaryPart.Position

    if p30.Y > PrimaryPartPosition.Y or p30.Y < PrimaryPartPosition.Y - BLOCK_SIZE * 30 then
        return false
    end

    local v53 = Vector3.new(PrimaryPartPosition.X, 0, PrimaryPartPosition.Z)
    local v54 = Vector3.new(p30.X, 0, p30.Z)
    local v55 = BlockEngine:getBlockPosition(p30)

    return (v54 - v53).Magnitude <= p31 and isSurfaceBlock(v55)
end

function self.orientCamera(_) -- line: 402
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

KnitClient.CreateController(self.new())

return nil
