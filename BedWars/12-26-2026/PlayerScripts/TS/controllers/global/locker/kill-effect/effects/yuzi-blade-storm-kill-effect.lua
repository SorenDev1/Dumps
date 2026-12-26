-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutExpo = v1.Linear, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "YuziBladeStormKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: Maid (copy), KillEffect (copy)
    KillEffect.constructor(p1, p2)
    p1.maid = Maid.new()
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 36
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v4 = p3:createClone(p5, p6)

    if v4 then
        p3:scheduleKillEffectCleanUp(5)
        p3:hideNametag(v4)
        p3:turnCharacterIntoJadeStatue(v4)

        local v5 = p3:createDaoModels()
        local v6 = p3:getPositionAboveClone(v4, 5)
        local v7 = p3:getCircularPositionAroundCenter(p3:getPositionBehindClone(v4, 4), #v5)
        local v8 = task.spawn(function() -- line: 54
            -- upvalues: p3 (copy), p6 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), AudioManager (copy), GameSound (copy)
            p3:stabDaosBehindPlayer(v7, v5, 0.3, 0.4)
            task.wait(0.7)

            local v9 = p3:createDaoParentModel(v5)

            p3:moveDaosUp(v9, 5, 0.5)
            task.wait(0.5)
            p3:moveDaosAbovePlayerHead(v9, v6, 0.5)
            task.wait(0.5)
            p3:turnDaosInward(v5, 0.5)
            task.wait(0.5)
            AudioManager:playAudio(GameSound.KILL_EFFECT_SLASH, {
                volumeMultiplier = 0.9,
                position = p6.Position
            })
            p3:stabPlayerWithDaos(v5, v4, 0.3)
            task.wait(0.3)
            AudioManager:playAudio(GameSound.SHATTER_STRIKE_BREAK_1, {
                volumeMultiplier = 0.9,
                position = p6.Position
            })
            p3:shatterCharacter(p6)
            p3:tossCharacter(v4, (Vector3.new(1, 0, 0)))
            p3:fadeOutDaos(v5)
            task.wait(0.5)
            p3.maid:DoCleaning()
        end)

        p3.maid:GiveTask(v8)
    end

    return p3.maid
end

function self.fadeOutDaos(_, p8) -- line: 83
    -- upvalues: OutExpo (copy), default (copy)
    local function v10(p9) -- line: 85
        -- upvalues: OutExpo (copy), default (copy)
        local Descendants = p9:GetDescendants()

        local function v11(p10) -- line: 87
            -- upvalues: OutExpo (copy), default (copy)
            if p10:IsA("BasePart") then
                default(0.5, OutExpo, function(p11) -- line: 89
                    -- upvalues: p10 (copy)
                    p10.Transparency = p11
                end, 0, 1):Play()
            end
        end

        for v12, v13 in Descendants do
            local _ = v12 - 1

            if v13:IsA("BasePart") then
                default(0.5, OutExpo, function(p12) -- line: 89
                    -- upvalues: v13 (copy)
                    v13.Transparency = p12
                end, 0, 1):Play()
            end
        end
    end

    for v14, v15 in p8 do
        v10(v15, v14 - 1, p8)
    end
end

function self.shatterCharacter(_, p14) -- line: 102
    -- upvalues: KnitClient (copy)
    local n1 = 0
    local v16 = false

    while true do
        if v16 then
            n1 += 1
        else
            v16 = true
        end

        if n1 < 8 then
            KnitClient.Controllers.BlockDebrisController:createDebris(p14.Position, Color3.fromRGB(56, 199, 153), Vector3.new(math.random() * 0.5, 1, math.random() * 0.5), {
                burnDebris = false,
                transparency = 0.35,
                material = Enum.Material.Glass,
                size = Vector3.new(0.5, 0.75 + math.random() * 0.4, 0.5 + math.random() * 0.4)
            })
            continue
        end

        break
    end
end

function self.turnCharacterIntoJadeStatue(_, p16) -- line: 125
    -- upvalues: make (copy), TweenService (copy)
    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Material = Enum.Material.Glass
            TweenService:Create(descendant, TweenInfo.new(0.55), {
                LocalTransparencyModifier = 0.35,
                Color = Color3.fromRGB(56, 199, 153)
            }):Play()

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end
        elseif descendant:IsA("Texture") then
            descendant:Destroy()
        elseif descendant:IsA("Shirt") then
            descendant:Destroy()
        elseif descendant:IsA("Clothing") then
            descendant:Destroy()
        elseif descendant:IsA("Highlight") then
            descendant:Destroy()
        end
    end

    make("PointLight", {
        Brightness = 0.3,
        Range = 5,
        Shadows = false,
        Enabled = true,
        Color = Color3.fromRGB(59, 214, 156),
        Parent = p16
    })
end

function self.tossCharacter(_, p18, p19) -- line: 149
    p18:BreakJoints()

    local Descendants = p18:GetDescendants()

    local function v23(p20) -- line: 152
        -- upvalues: p19 (copy)
        if not p20:IsA("BasePart") then
            return
        end

        p20.CanCollide = false
        p20.AssemblyLinearVelocity = (p19 + Vector3.new(0, 1, 0)).Unit * Vector3.new(math.random(10, 20), math.random(30, 40), math.random(10, 20))
    end

    for v26, v27 in Descendants do
        v23(v27, v26 - 1, Descendants)
    end
end

function self.turnDaosInward(_, p22, p23) -- line: 166
    -- upvalues: Linear (copy), default (copy)
    for v28, v29 in p22 do
        local _ = v28 - 1

        task.spawn(function() -- line: 169
            -- upvalues: p23 (copy), v29 (copy), Linear (copy), default (copy)
            local Pivot = v29:GetPivot()
            local v30 = Pivot * CFrame.Angles(-1.0471975511965976, 0, 0)

            default(p23, Linear, function(p24) -- line: 173
                -- upvalues: Pivot (copy), v30 (copy), v29 (copy)
                v29:PivotTo(Pivot:Lerp(v30, p24) * CFrame.Angles(0, p24 * 2 * 3.141592653589793, 0))
            end, 0, 1):Play()
        end)
    end
end

function self.stabPlayerWithDaos(_, p26, p27, p28) -- line: 185
    -- upvalues: OutExpo (copy), default (copy)
    for v31, v32 in p26 do
        local v33 = v31 - 1

        task.spawn(function() -- line: 188
            -- upvalues: p27 (copy), p28 (copy), v33 (copy), v32 (copy), OutExpo (copy), default (copy)
            task.wait(0.075 * v33)

            local Pivot = v32:GetPivot()
            local v34 = CFrame.new(p27:GetPivot().Position) * v32:GetPivot().Rotation

            default(p28, OutExpo, function(p29) -- line: 194
                -- upvalues: Pivot (copy), v34 (copy), v32 (copy)
                v32:PivotTo(Pivot:Lerp(v34, p29))
            end, 0, 1):Play()
        end)
    end
end

function self.moveDaosAbovePlayerHead(_, p31, p32, p33) -- line: 203
    -- upvalues: Linear (copy), default (copy)
    local Pivot = p31:GetPivot()

    default(p33, Linear, function(p34) -- line: 205
        -- upvalues: p31 (copy), p32 (copy), Pivot (copy)
        p31:PivotTo(Pivot:Lerp(p32, p34) * CFrame.Angles(0, 0, p34 * 3.141592653589793))
    end, 0, 1):Play()
end

function self.moveDaosUp(_, p36, p37, p38) -- line: 212
    -- upvalues: Linear (copy), default (copy)
    local Pivot = p36:GetPivot()
    local v35 = Pivot + Vector3.new(0, p37, 0)

    default(p38, Linear, function(p39) -- line: 217
        -- upvalues: p36 (copy), Pivot (copy), v35 (copy)
        p36:PivotTo(Pivot:Lerp(v35, p39) * CFrame.Angles(0, 0, p39 * 3.141592653589793))
    end, 0, 1):Play()
end

function self.stabDaosBehindPlayer(_, p41, p42, p43, p44) -- line: 224
    -- upvalues: OutExpo (copy), default (copy)
    for v36, v37 in p42 do
        local v38 = v36 - 1

        task.spawn(function() -- line: 227
            -- upvalues: p41 (copy), p42 (copy), p43 (copy), p44 (copy), v38 (copy), v37 (copy), OutExpo (copy), default (copy)
            local v39 = p41[v38 + 1]
            local v40 = v39[1]
            local v41 = v39[2]

            task.wait(v38 * (p43 / #p42))
            v37:PivotTo(v40)
            default(p44, OutExpo, function(p45) -- line: 233
                -- upvalues: v40 (copy), v41 (copy), v37 (copy)
                v37:PivotTo(v40:Lerp(v41 * CFrame.Angles(0, p45 * 3.141592653589793, 0), p45))
            end, 0, 1):Play()
        end)
    end
end

function self.getCircularPositionAroundCenter(_, p47, p48) -- line: 245
    local t5 = {}
    local v43 = select(2, p47:ToOrientation())
    local n2 = 0
    local v44 = false

    while true do
        if v44 then
            n2 += 1
        else
            v44 = true
        end

        if n2 < p48 then
            local v45 = n2 % p48 / p48 * 6.283185307179586 - v43
            local v48 = p47 + Vector3.new(math.cos(v45) * 4, math.sin(v45) * 4, 0)
            local v49 = CFrame.lookAt(v48.Position, p47.Position, (Vector3.new(0, 0, 1))) * CFrame.Angles(-1.5707963267948966, 0, 0)
            local v52 = p47 + Vector3.new(math.cos(v45) * 12, math.sin(v45) * 12, 0)

            table.insert(t5, {
                CFrame.lookAt(v52.Position, p47.Position, (Vector3.new(0, 0, 1))) * CFrame.Angles(-1.5707963267948966, 0, 0),
                v49
            })
            continue
        end

        break
    end

    return t5
end

function self.getPositionBehindClone(_, p50, p51) -- line: 282
    local Unit = (p50:GetPivot().LookVector * -1).Unit

    return p50:GetPivot() + Unit * p51
end

function self.getPositionAboveClone(_, p53, p54) -- line: 290
    local v53 = CFrame.Angles(-1.5707963267948966, 0, 0)

    return (p53:GetPivot() + Vector3.new(0, p54, 0)) * v53
end

function self.createDaoParentModel(p55, p56) -- line: 297
    -- upvalues: make (copy), Workspace (copy)
    local v54 = make("Model", {
        Name = "DaoParentModel",
        Parent = Workspace
    })

    for v55, v56 in p56 do
        local _ = v55 - 1

        v56.Parent = v54
        p55.maid:GiveTask(v56)
    end

    p55.maid:GiveTask(v54)

    return v54
end

function self.createDaoModels(p57) -- line: 313
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local Children = ReplicatedStorage.Assets.Effects.DaoBladeStorm:Clone():GetChildren()

    for v57, v58 in Children do
        local _ = v57 - 1

        v58.Parent = Workspace
        p57.maid:GiveTask(v58)
    end

    return Children
end

function self.createClone(p58, p59, p60) -- line: 324
    -- upvalues: Workspace (copy), KillEffect (copy)
    p59.Archivable = true

    local clone = p59:Clone()

    if not (clone:FindFirstChild("Humanoid") and clone:FindFirstChild("HumanoidRootPart")) then
        return nil
    end

    clone.Name = "KillEffectCloneBladeStorm"
    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p60)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p58, p59)
    p58.maid:GiveTask(clone)

    return clone
end

function self.hideNametag(_, p62) -- line: 339
    local Descendants = p62:GetDescendants()

    local function v59(p63) -- line: 341
        if p63:IsA("BillboardGui") and p63.Name == "Nametag" then
            p63:Destroy()
        end
    end

    for v60, v61 in Descendants do
        local _ = v60 - 1

        if v61:IsA("BillboardGui") and v61.Name == "Nametag" then
            v61:Destroy()
        end
    end
end

function self.scheduleKillEffectCleanUp(p64, p65) -- line: 350
    task.delay(p65, function() -- line: 351
        -- upvalues: p64 (copy)
        p64.maid:DoCleaning()
    end)
end

function self.createDebugPart(p66, p67, p68) -- line: 355
    -- upvalues: make (copy), Workspace (copy)
    local v62 = make("Part", {
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = Workspace,
        CFrame = p67,
        Color = p68
    })

    p66.maid:GiveTask(v62)

    return v62
end

return self
