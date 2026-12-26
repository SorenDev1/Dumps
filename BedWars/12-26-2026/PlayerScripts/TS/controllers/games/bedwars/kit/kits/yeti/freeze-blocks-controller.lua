-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil, AudioManager = out.ConstantManager, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuart, OutQuad = v1.InQuart, v1.OutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "partcache", "out")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BreakBlockEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").BreakBlockEventZap
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GetAsphaltAssetFromPath = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "asphalt-helpers").GetAsphaltAssetFromPath
local v2 = ConstantManager.registerConstants(script, {
    TweenInTime = 0.5
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "FreezeBlocksController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: make (copy), out2 (copy), Workspace (copy), KnitController (copy), BLOCK_SIZE (copy), GetAsphaltAssetFromPath (copy)
    KnitController.constructor(p1)
    p1.Name = "FreezeBlocksController"
    p1.random = Random.new()
    p1.frozenBlockParts = {}

    local v5 = GetAsphaltAssetFromPath({ "blocks", "ice_frost_1" })
    local t4 = {}

    for _, v6 in Enum.NormalId:GetEnumItems() do
        table.insert(t4, (make("Decal", {
            ZIndex = 2,
            Transparency = 1,
            Texture = v5.s,
            Face = v6
        })))
    end

    local v8 = make("Part", {
        Position = Vector3.new(0, 0, 0),
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Children = t4
    })

    p1.partCache = out2.new(v8, 100)

    local v9 = make("Folder", {
        Name = "FrozenBlockCache",
        Parent = Workspace.Terrain
    })

    p1.partCache:SetCacheParent(v9)
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: BlockEngine (copy), AudioManager (copy), KnitController (copy), BreakBlockEventZap (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    BreakBlockEventZap.On(function(p3, _, _, _, _) -- line: 72
        -- upvalues: p2 (copy), BlockEngine (copy), AudioManager (copy), GameSound (copy)
        local v10 = tostring(BlockEngine:getWorldPosition(p3))
        local v11 = p2.frozenBlockParts[v10]

        if not v11 then
            return
        end

        AudioManager:playAudio(GameSound.BREAK_FROZEN_BLOCK, {
            position = v11.Position
        })
        p2.frozenBlockParts[v10] = nil
        p2.partCache:ReturnPart(v11)
    end)
    default2.Client:OnEvent("FreezeBlocks", function(p8) -- line: 83
        -- upvalues: p2 (copy)
        p2:freezeBlocks(p8.position, p8.frozenBlocks)
    end)
end

function self.freezeBlocks(p9, p10, p11, p12) -- line: 87
    -- upvalues: Workspace (copy), BLOCK_SIZE (copy)
    local v12 = if p12 == nil then p12 else p12.Keypoints

    for _, v13 in p11 do
        local v14 = tostring(v13.position)

        if p9.frozenBlockParts[v14] == nil then
            local v15 = p9:makeIceBlock(v13.position)

            p9.frozenBlockParts[v14] = v15

            local Magnitude = (v13.position - p10).Magnitude

            p9:tweenInIce(v15, Magnitude, if v12 then v12[math.floor(Magnitude / BLOCK_SIZE) % #v12 + 1].Value else Color3.new(1, 1, 1))
            task.delay(v13.expirationTime - Workspace:GetServerTimeNow(), function() -- line: 105
                -- upvalues: p9 (copy), v14 (copy), v15 (copy)
                if p9.frozenBlockParts[v14] == v15 then
                    p9:tweenOutIce(v15):andThen(function() -- line: 108
                        -- upvalues: p9 (copy), v14 (copy), v15 (copy)
                        if p9.frozenBlockParts[v14] ~= v15 then
                            return nil
                        end

                        p9.frozenBlockParts[v14] = nil
                        p9.partCache:ReturnPart(v15)
                    end)
                end
            end)
        end
    end
end

self.tweenInIce = RuntimeLib.async(function(p13, p14, p15, p16) -- line: 120
    -- upvalues: InQuart (copy), OutQuad (copy), default (copy), v2 (copy)
    local v19 = OutQuad(p15, v2.TweenInTime, 2.5, 35)
    local Children = p14:GetChildren()

    local function v20(p17) -- line: 123
        return p17:IsA("Decal")
    end

    local t6 = {}
    local n1 = 0

    for v21, v22 in Children do
        local _ = v21 - 1

        if v22:IsA("Decal") == true then
            n1 += 1
            t6[n1] = v22
        end
    end

    for _, v23 in t6 do
        v23.Color3 = p16
    end

    default(v19, InQuart, function(p18) -- line: 140
        -- upvalues: t6 (copy)
        for _, v24 in t6 do
            v24.Transparency = p18
        end
    end, 1, 0.45 + p13.random:NextNumber(-0.1, 0.2)):Wait()
end)
self.tweenOutIce = RuntimeLib.async(function(p19, p20) -- line: 147
    -- upvalues: InQuart (copy), default (copy)
    local v26 = p19.random:NextNumber(1, 3)
    local Children = p20:GetChildren()

    local function v27(p21) -- line: 150
        return p21:IsA("Decal")
    end

    local t7 = {}
    local n2 = 0

    for v28, v29 in Children do
        local _ = v28 - 1

        if v29:IsA("Decal") == true then
            n2 += 1
            t7[n2] = v29
        end
    end

    default(v26, InQuart, function(p22) -- line: 164
        -- upvalues: t7 (copy)
        for _, v30 in t7 do
            v30.Transparency = p22
        end
    end, t7[1].Transparency, 1):Wait()
end)

function self.makeIceBlock(p23, p24) -- line: 171
    -- upvalues: GameQueryUtil (copy)
    local Part = p23.partCache:GetPart()

    Part.Position = p24
    GameQueryUtil:setQueryIgnored(Part, true)

    return Part
end

KnitClient.CreateController(self.new())

return nil
