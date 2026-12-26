-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, GreedyBlockHandler = out.BlockEngine, out.GreedyBlockHandler
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameQueryUtil, AudioManager = out2.ColorUtil, out2.GameQueryUtil, out2.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local Shuffle = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tableutil").Shuffle
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local getItemTypeFromId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type-id").getItemTypeFromId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "BlockDebrisController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlockDebrisController"
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: KnitController (copy), getItemTypeFromId (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("BlockDebris"):Connect(function(p3, p4, p5, p6, p7, p8) -- line: 48
        -- upvalues: p2 (copy)
        local v4 = if p8 == nil then 1 else p8

        local function v5(p9) -- line: 54
            return {
                blockPosition = p9.blockPosition,
                blockType = p9.blockType,
                blockData = p9.blockData
            }
        end

        local v7 = table.create(#p3)

        for v8, v9 in p3 do
            local _ = v8 - 1

            v7[v8] = {
                blockPosition = v9.blockPosition,
                blockType = v9.blockType,
                blockData = v9.blockData
            }
        end

        p2:processDebrisRequest(v7, p4, p5, p6, p7, v4)
    end)
    default2.Client:Get("BlockDecayDebris"):Connect(function(p10) -- line: 69
        -- upvalues: p2 (copy), getItemTypeFromId (copy)
        local function v10() -- line: 70
            -- upvalues: p10 (copy), p2 (copy), getItemTypeFromId (copy)
            local function v11(p11) -- line: 73
                -- upvalues: getItemTypeFromId (copy)
                return {
                    blockPosition = p11.p,
                    blockType = getItemTypeFromId(p11.b),
                    blockData = p11.d
                }
            end

            local v13 = table.create(#p10)

            for v14, v15 in p10 do
                local _ = v14 - 1

                v13[v14] = {
                    blockPosition = v15.p,
                    blockType = getItemTypeFromId(v15.b),
                    blockData = v15.d
                }
            end

            p2:processDebrisRequest(v13, Vector3.new(0, -1, 0), nil, nil, true)
        end

        local ok, result = pcall(v10)

        if not ok then
            warn(result)
        end
    end)
end

function self.processDebrisRequest(p12, p13, p14, p15, p16, p17, p18) -- line: 93
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), OutQuad (copy), Workspace (copy), Shuffle (copy), default (copy)
    local n1 = 0
    local v16 = Shuffle(p13)
    local n2 = 0

    for _, v17 in v16 do
        local v18 = p18 == nil or n2 / #v16 < p18
        local v19 = BlockEngine:getHandlerRegistry():getHandler(v17.blockType)

        if RuntimeLib.instanceof(v19, GreedyBlockHandler) then
            local v20 = v19:createNewInstance(v17.blockData)

            v20.Anchored = true
            v20.CanCollide = false
            v20.CanQuery = false

            local v21 = CFrame.new(BlockEngine:getWorldPosition(v17.blockPosition))

            v20.CFrame = v21
            v20.Parent = Workspace
            default(0.06, OutQuad, function(p19) -- line: 109
                -- upvalues: p14 (copy), v20 (copy), v21 (copy)
                local v23 = v21 * CFrame.Angles((math.random() - 0.5) * 0.13962634015954636, (math.random() - 0.5) * 0.5235987755982988, 0)

                if p14 and p14.Magnitude ~= 0 then
                    v23 += p14.Unit * 0.8
                end

                v20.CFrame = v21:Lerp(v23, p19)
            end)
            task.delay(0.06, function() -- line: 120
                -- upvalues: p12 (copy), p14 (copy), p15 (copy), p16 (copy), p17 (copy), n1 (ref), v20 (copy), v17 (copy), v18 (copy)
                if v18 then
                    if p17 then
                        p12:convertBlockToDebris(v20, v17.blockType, v17.blockPosition, p14 or Vector3.new(0, 0, 0), n1, p15, p16, nil, p17)
                    else
                        local n3 = 0
                        local v26 = false

                        while true do
                            if v26 then
                                n3 += 1
                            else
                                v26 = true
                            end

                            if n3 < 0.8 + math.random() * 1 then
                                local v27 = n1

                                n1 += 1

                                if v27 > 30 then
                                    break
                                end

                                p12:convertBlockToDebris(v20, v17.blockType, v17.blockPosition, p14 or Vector3.new(0, 0, 0), n1, p15, p16)
                                continue
                            end

                            break
                        end
                    end
                end

                v20:Destroy()
            end)
        end

        n2 += 1
    end
end

function self.createDebris(p20, p21, p22, p23, p24) -- line: 153
    -- upvalues: Maid (copy), make (copy), Workspace (copy)
    local v30 = Maid.new()
    local t4 = {
        Name = "DebrisPart"
    }
    local v31 = if p24 == nil then p24 else p24.material

    t4.Material = if v31 == nil then Enum.Material.SmoothPlastic else v31
    t4.CanQuery = false
    t4.CanTouch = false
    t4.Color = p22

    local v32 = if p24 == nil then p24 else p24.transparency

    t4.Transparency = if v32 == nil then 0 else v32

    local v33 = if p24 == nil then p24 else p24.size

    t4.Size = if v33 == nil then Vector3.new(0.6, 0.9 + math.random() * 0.5, 0.9 + math.random() * 0.5) else v33
    t4.Anchored = false
    t4.CanCollide = true
    t4.Parent = Workspace

    local v36 = make("WedgePart", t4)

    v30:GiveTask(v36)
    p20:setupAndThrowDebris(v36, p21, p23, if p24 == nil then p24 else p24.debrisId, if p24 == nil then p24 else p24.burnDebris, if p24 == nil then p24 else p24.burnColors)

    return v30
end

function self.setupAndThrowDebris(_, p26, p27, p28, p29, p30, p31, p32) -- line: 214
    -- upvalues: ColorUtil (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), default (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
    p26.CollisionGroup = "Players"
    GameQueryUtil:setQueryIgnored(p26, true)

    local v37 = math.random() * 3.141592653589793 * 2
    local v38 = math.random() * 10 + 5
    local Unit = p28.Unit
    local v39 = 5 + math.random() * 5
    local v43 = Vector3.new(v38 * math.cos(v37), 5 + 5 * math.random(), v38 * math.sin(v37))
    local Mass = p26.Mass

    p26:ApplyImpulse(Unit * v39 + v43 * Mass)
    p26.Position = p27 + Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * (BLOCK_SIZE * 0.8)
    p26.CFrame = CFrame.new(p26.Position) * CFrame.Angles(math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2)

    local Name = p26.Name

    if Name == "" or not Name then
        local Descendants = p26:GetDescendants()

        local function v47(p33) -- line: 235
            if p33:IsA("Texture") then
                p33.StudsPerTileU = 1.4
                p33.StudsPerTileV = 1.4
            end
        end

        for v48, v49 in Descendants do
            local _ = v48 - 1

            if v49:IsA("Texture") then
                v49.StudsPerTileU = 1.4
                v49.StudsPerTileV = 1.4
            end
        end
    end

    if math.random() < 0.8 and p30 then
        local Children = ReplicatedStorage.Assets.Effects.Burn:GetChildren()

        local function v50(p34) -- line: 248
            return p34:Clone()
        end

        local v52 = table.create(#Children)

        for v53, v54 in Children do
            local _ = v53 - 1

            v52[v53] = v54:Clone()
        end

        for _, v55 in v52 do
            v55.Parent = p26
        end

        local Descendants = p26:GetDescendants()

        local function v56(p35) -- line: 261
            -- upvalues: p31 (copy), ColorUtil (copy)
            if not p35:IsA("ParticleEmitter") then
                return
            end

            p35.Rate = p35.Rate * 0.5 * math.random()
            p35.VelocityInheritance = 0.5
            p35.Acceleration = Vector3.new(0, 20, 0)
            p35.Speed = NumberRange.new(0, 0)

            local v57 = if p31 then p31[1] else ColorUtil.hexColor(15903638)
            local v58 = if p31 then p31[2] else ColorUtil.hexColor(14631746)

            if not (math.random() < 0.5) then
                return
            end

            local Keypoints = p35.Color.Keypoints
            local v60 = table.create(#Keypoints)

            for v61, v62 in Keypoints do
                local v63 = v61 - 1
                local Value = v62.Value

                if v63 == 0 then
                    Value = v57
                end

                if v63 == 1 then
                    Value = v58
                end

                v60[v61] = ColorSequenceKeypoint.new(v62.Time, Value)
            end

            p35.Color = ColorSequence.new(v60)
        end

        for v64, v65 in Descendants do
            v56(v65, v64 - 1, Descendants)
        end

        EffectUtil:scaleEffect({
            p26
        }, 0.3)

        if p29 == nil or p29 < 5 then
            AudioManager:playAudio(GameSound.BURN_LOOP, {
                volumeMultiplier = 0.5,
                rollOffMinDistance = 9,
                rollOffMaxDistance = 25,
                looped = true,
                parent = p26
            })
        end
    end

    task.delay(math.random() * 5, function() -- line: 306
        -- upvalues: p26 (copy)
        if not p26.Parent then
            return nil
        end

        local Descendants = p26:GetDescendants()

        local function v66(p36) -- line: 311
            if p36:IsA("ParticleEmitter") then
                p36.Enabled = false
            end
        end

        for v67, v68 in Descendants do
            local _ = v67 - 1

            if v68:IsA("ParticleEmitter") then
                v68.Enabled = false
            end
        end
    end)

    local _task = task
    local v69 = if p32 == nil then 6 else p32

    _task.delay(v69 + math.random() * 3, function() -- line: 326
        -- upvalues: p26 (copy), Linear (copy), default (copy)
        if not p26.Parent then
            return nil
        end

        local Size = p26.Size

        default(0.22, Linear, function(p37) -- line: 331
            -- upvalues: Size (copy), p26 (copy)
            if not p26.Parent then
                return nil
            end

            p26.Transparency = p37
            p26.Size = Size * (1 - p37)
        end)
        task.delay(0.5, function() -- line: 339
            -- upvalues: p26 (copy)
            p26:Destroy()
        end)
    end)
end

function self.convertBlockToDebris(p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50) -- line: 344
    -- upvalues: BlockEngine (copy), Maid (copy), make (copy), Workspace (copy), getItemMeta (copy)
    local v71 = Maid.new()
    local v72 = if p48 == nil then p39.MaterialVariant else ""
    local v73

    if p47 then
        v73 = make("Part", {
            Name = "blockDebris",
            Size = Vector3.new(3, 3, 3),
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = false,
            Position = p41,
            Material = p48 or p39.Material,
            MaterialVariant = v72,
            Color = p49 or p39.Color,
            Transparency = p39.Transparency,
            Parent = Workspace
        })
    else
        local t6 = {
            Material = p48 or p39.Material,
            MaterialVariant = v72,
            Color = p49 or p39.Color,
            Transparency = p39.Transparency
        }
        local v74 = if p50 == nil then p50 else p50.X

        if v74 == nil then
            v74 = 0.6
        end

        local v75 = if p50 == nil then p50 else p50.Y

        if v75 == nil then
            v75 = 0.9
        end

        local v76 = v75 + math.random() * 0.5
        local v77 = if p50 == nil then p50 else p50.Z

        if v77 == nil then
            v77 = 0.9
        end

        t6.Size = Vector3.new(v74, v76, v77 + math.random() * 0.5)
        t6.Anchored = false
        t6.CanCollide = true
        t6.Parent = Workspace
        v73 = make("WedgePart", t6)
    end

    v71:GiveTask(v73)

    local block

    if v72 == "" then
        block = getItemMeta(p40).block

        if block ~= nil then
            block = block.greedyMesh

            if block ~= nil then
                block = block.textures
            end
        end
    end

    if block then
        make("Texture", {
            Name = "Top",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Top,
            Texture = block[1],
            Parent = v73
        })
        make("Texture", {
            Name = "Bottom",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Bottom,
            Texture = if #block == 1 then block[1] else block[2],
            Parent = v73
        })
        make("Texture", {
            Name = "Left",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Left,
            Texture = if #block == 1 then block[1] else block[3],
            Parent = v73
        })
        make("Texture", {
            Name = "Front",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Front,
            Texture = if #block == 1 then block[1] else block[4],
            Parent = v73
        })
        make("Texture", {
            Name = "Right",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Right,
            Texture = if #block == 1 then block[1] else block[5],
            Parent = v73
        })
        make("Texture", {
            Name = "Back",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Back,
            Texture = if #block == 1 then block[1] else block[6],
            Parent = v73
        })
    end

    for v79, child in (p39:GetChildren()) do
        local _ = v79 - 1

        child:Clone().Parent = v73
    end

    p38:setupAndThrowDebris(v73, BlockEngine:getWorldPosition(p41), p42, p43, p44, p45, p46)

    return v71
end

KnitClient.CreateController(self.new())

return nil
