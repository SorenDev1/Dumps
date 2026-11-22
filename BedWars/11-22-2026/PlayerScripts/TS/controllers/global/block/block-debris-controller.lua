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

        local v6 = table.create(#p3)

        for v7, v8 in p3 do
            local _ = v7 - 1

            v6[v7] = {
                blockPosition = v8.blockPosition,
                blockType = v8.blockType,
                blockData = v8.blockData
            }
        end

        p2:processDebrisRequest(v6, p4, p5, p6, p7, v4)
    end)
    default2.Client:Get("BlockDecayDebris"):Connect(function(p10) -- line: 69
        -- upvalues: p2 (copy), getItemTypeFromId (copy)
        local function v9() -- line: 70
            -- upvalues: p10 (copy), p2 (copy), getItemTypeFromId (copy)
            local function v10(p11) -- line: 73
                -- upvalues: getItemTypeFromId (copy)
                return {
                    blockPosition = p11.p,
                    blockType = getItemTypeFromId(p11.b),
                    blockData = p11.d
                }
            end

            local v11 = table.create(#p10)

            for v12, v13 in p10 do
                local _ = v12 - 1

                v11[v12] = {
                    blockPosition = v13.p,
                    blockType = getItemTypeFromId(v13.b),
                    blockData = v13.d
                }
            end

            p2:processDebrisRequest(v11, Vector3.new(0, -1, 0), nil, nil, true)
        end

        local ok, result = pcall(v9)

        if not ok then
            warn(result)
        end
    end)
end

function self.processDebrisRequest(p12, p13, p14, p15, p16, p17, p18) -- line: 93
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), OutQuad (copy), Workspace (copy), Shuffle (copy), default (copy)
    local n1 = 0
    local v14 = Shuffle(p13)
    local n2 = 0

    for _, v15 in v14 do
        local v16 = p18 == nil or n2 / #v14 < p18
        local v17 = BlockEngine:getHandlerRegistry():getHandler(v15.blockType)

        if RuntimeLib.instanceof(v17, GreedyBlockHandler) then
            local v18 = v17:createNewInstance(v15.blockData)

            v18.Anchored = true
            v18.CanCollide = false
            v18.CanQuery = false

            local v19 = CFrame.new(BlockEngine:getWorldPosition(v15.blockPosition))

            v18.CFrame = v19
            v18.Parent = Workspace
            default(0.06, OutQuad, function(p19) -- line: 109
                -- upvalues: p14 (copy), v18 (copy), v19 (copy)
                local v21 = v19 * CFrame.Angles((math.random() - 0.5) * 0.13962634015954636, (math.random() - 0.5) * 0.5235987755982988, 0)

                if p14 and p14.Magnitude ~= 0 then
                    v21 += p14.Unit * 0.8
                end

                v18.CFrame = v19:Lerp(v21, p19)
            end)
            task.delay(0.06, function() -- line: 120
                -- upvalues: p12 (copy), p14 (copy), p15 (copy), p16 (copy), p17 (copy), n1 (ref), v18 (copy), v15 (copy), v16 (copy)
                if v16 then
                    if p17 then
                        p12:convertBlockToDebris(v18, v15.blockType, v15.blockPosition, p14 or Vector3.new(0, 0, 0), n1, p15, p16, nil, p17)
                    else
                        local n3 = 0
                        local v24 = false

                        while true do
                            if v24 then
                                n3 += 1
                            else
                                v24 = true
                            end

                            if n3 < 0.8 + math.random() * 1 then
                                local v25 = n1

                                n1 += 1

                                if v25 > 30 then
                                    break
                                end

                                p12:convertBlockToDebris(v18, v15.blockType, v15.blockPosition, p14 or Vector3.new(0, 0, 0), n1, p15, p16)
                                continue
                            end

                            break
                        end
                    end
                end

                v18:Destroy()
            end)
        end

        n2 += 1
    end
end

function self.createDebris(p20, p21, p22, p23, p24) -- line: 153
    -- upvalues: Maid (copy), make (copy), Workspace (copy)
    local v28 = Maid.new()
    local t4 = {
        Name = "DebrisPart"
    }
    local v29 = if p24 == nil then p24 else p24.material

    t4.Material = if v29 == nil then Enum.Material.SmoothPlastic else v29
    t4.CanQuery = false
    t4.CanTouch = false
    t4.Color = p22

    local v30 = if p24 == nil then p24 else p24.transparency

    t4.Transparency = if v30 == nil then 0 else v30

    local v31 = if p24 == nil then p24 else p24.size

    t4.Size = if v31 == nil then Vector3.new(0.6, 0.9 + math.random() * 0.5, 0.9 + math.random() * 0.5) else v31
    t4.Anchored = false
    t4.CanCollide = true
    t4.Parent = Workspace

    local v34 = make("WedgePart", t4)

    v28:GiveTask(v34)
    p20:setupAndThrowDebris(v34, p21, p23, if p24 == nil then p24 else p24.debrisId, if p24 == nil then p24 else p24.burnDebris, if p24 == nil then p24 else p24.burnColors)

    return v28
end

function self.setupAndThrowDebris(_, p26, p27, p28, p29, p30, p31, p32) -- line: 214
    -- upvalues: ColorUtil (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), default (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
    p26.CollisionGroup = "Players"
    GameQueryUtil:setQueryIgnored(p26, true)

    local v35 = math.random() * 3.141592653589793 * 2
    local v36 = math.random() * 10 + 5
    local Unit = p28.Unit
    local v37 = 5 + math.random() * 5
    local v41 = Vector3.new(v36 * math.cos(v35), 5 + 5 * math.random(), v36 * math.sin(v35))
    local Mass = p26.Mass

    p26:ApplyImpulse(Unit * v37 + v41 * Mass)
    p26.Position = p27 + Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * (BLOCK_SIZE * 0.8)
    p26.CFrame = CFrame.new(p26.Position) * CFrame.Angles(math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2)

    local Name = p26.Name

    if Name == "" or not Name then
        local Descendants = p26:GetDescendants()

        local function v45(p33) -- line: 235
            if p33:IsA("Texture") then
                p33.StudsPerTileU = 1.4
                p33.StudsPerTileV = 1.4
            end
        end

        for v46, v47 in Descendants do
            local _ = v46 - 1

            if v47:IsA("Texture") then
                v47.StudsPerTileU = 1.4
                v47.StudsPerTileV = 1.4
            end
        end
    end

    if math.random() < 0.8 and p30 then
        local Children = ReplicatedStorage.Assets.Effects.Burn:GetChildren()

        local function v48(p34) -- line: 248
            return p34:Clone()
        end

        local v49 = table.create(#Children)

        for v50, v51 in Children do
            local _ = v50 - 1

            v49[v50] = v51:Clone()
        end

        for _, v52 in v49 do
            v52.Parent = p26
        end

        local Descendants = p26:GetDescendants()

        local function v53(p35) -- line: 261
            -- upvalues: p31 (copy), ColorUtil (copy)
            if not p35:IsA("ParticleEmitter") then
                return
            end

            p35.Rate = p35.Rate * 0.5 * math.random()
            p35.VelocityInheritance = 0.5
            p35.Acceleration = Vector3.new(0, 20, 0)
            p35.Speed = NumberRange.new(0, 0)

            local v54 = if p31 then p31[1] else ColorUtil.hexColor(15903638)
            local v55 = if p31 then p31[2] else ColorUtil.hexColor(14631746)

            if not (math.random() < 0.5) then
                return
            end

            local Keypoints = p35.Color.Keypoints
            local v56 = table.create(#Keypoints)

            for v57, v58 in Keypoints do
                local v59 = v57 - 1
                local Value = v58.Value

                if v59 == 0 then
                    Value = v54
                end

                if v59 == 1 then
                    Value = v55
                end

                v56[v57] = ColorSequenceKeypoint.new(v58.Time, Value)
            end

            p35.Color = ColorSequence.new(v56)
        end

        for v60, v61 in Descendants do
            v53(v61, v60 - 1, Descendants)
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

        local function v62(p36) -- line: 311
            if p36:IsA("ParticleEmitter") then
                p36.Enabled = false
            end
        end

        for v63, v64 in Descendants do
            local _ = v63 - 1

            if v64:IsA("ParticleEmitter") then
                v64.Enabled = false
            end
        end
    end)

    local _task = task
    local v65 = if p32 == nil then 6 else p32

    _task.delay(v65 + math.random() * 3, function() -- line: 326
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
    local v67 = Maid.new()
    local v68 = if p48 == nil then p39.MaterialVariant else ""
    local v69

    if p47 then
        v69 = make("Part", {
            Name = "blockDebris",
            Size = Vector3.new(3, 3, 3),
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = false,
            Position = p41,
            Material = p48 or p39.Material,
            MaterialVariant = v68,
            Color = p49 or p39.Color,
            Transparency = p39.Transparency,
            Parent = Workspace
        })
    else
        local t6 = {
            Material = p48 or p39.Material,
            MaterialVariant = v68,
            Color = p49 or p39.Color,
            Transparency = p39.Transparency
        }
        local v70 = if p50 == nil then p50 else p50.X

        if v70 == nil then
            v70 = 0.6
        end

        local v71 = if p50 == nil then p50 else p50.Y

        if v71 == nil then
            v71 = 0.9
        end

        local v72 = v71 + math.random() * 0.5
        local v73 = if p50 == nil then p50 else p50.Z

        if v73 == nil then
            v73 = 0.9
        end

        t6.Size = Vector3.new(v70, v72, v73 + math.random() * 0.5)
        t6.Anchored = false
        t6.CanCollide = true
        t6.Parent = Workspace
        v69 = make("WedgePart", t6)
    end

    v67:GiveTask(v69)

    local block

    if v68 == "" then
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
            Parent = v69
        })
        make("Texture", {
            Name = "Bottom",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Bottom,
            Texture = if #block == 1 then block[1] else block[2],
            Parent = v69
        })
        make("Texture", {
            Name = "Left",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Left,
            Texture = if #block == 1 then block[1] else block[3],
            Parent = v69
        })
        make("Texture", {
            Name = "Front",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Front,
            Texture = if #block == 1 then block[1] else block[4],
            Parent = v69
        })
        make("Texture", {
            Name = "Right",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Right,
            Texture = if #block == 1 then block[1] else block[5],
            Parent = v69
        })
        make("Texture", {
            Name = "Back",
            StudsPerTileU = 3,
            StudsPerTileV = 3,
            Face = Enum.NormalId.Back,
            Texture = if #block == 1 then block[1] else block[6],
            Parent = v69
        })
    end

    for v75, child in (p39:GetChildren()) do
        local _ = v75 - 1

        child:Clone().Parent = v69
    end

    p38:setupAndThrowDebris(v69, BlockEngine:getWorldPosition(p41), p42, p43, p44, p45, p46)

    return v67
end

KnitClient.CreateController(self.new())

return nil
