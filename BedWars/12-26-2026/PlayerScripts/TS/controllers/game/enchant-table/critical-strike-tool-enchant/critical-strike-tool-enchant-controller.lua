-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CriticalStrikeToolEnchantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CriticalStrikeToolEnchantController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("BreakToolCrit"):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy)
        p2:playBlockDestructionEffects(p3.blockPosition, p3.blockType, p3.destroyer)
    end)
end

function self.playBlockDestructionEffects(_, p5, p6, p7) -- line: 40
    -- upvalues: BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), ItemType (copy), GameSound (copy)
    local v3 = BlockEngine:getWorldPosition(p5)

    AudioManager:playAudio(RandomUtil.fromList(GameSound.SHATTER_STRIKE_BREAK_1, GameSound.SHATTER_STRIKE_BREAK_2, GameSound.SHATTER_STRIKE_BREAK_3), {
        volumeMultiplier = 0.6,
        position = v3,
        category = AudioCategory.EFFECTS
    })

    if p6 ~= ItemType.IRON_ORE_MESH_BLOCK then
        local v4 = BlockEngine:getHandlerRegistry():getHandler(p6)

        if not v4 then
            return nil
        end

        local v5 = v4:place(p5, 0)

        v5.CanCollide = false
        v5.CanQuery = false
        v5.CastShadow = false
        v5.Parent = Workspace

        local Character = p7.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        local v6

        if Character then
            local Unit = (v3 - Character).Unit

            v6 = if Unit then Unit * 20 else Vector3.new(5, 5, 5)
        else
            v6 = Vector3.new(5, 5, 5)
        end

        local n1 = 0
        local v7 = false

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < 5 then
                KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(v5, p6, p5, v6, n1, nil, nil, nil, nil, nil, nil, (Vector3.new(0.8, 1.8, 1.2)))
                continue
            end

            break
        end

        v5:Destroy()
    end

    local clone = ReplicatedStorage.Assets.Effects.ShatterStrikeHit:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(v3))
    clone.Attachment.ShatterStrikeHit:Emit(1)
    task.delay(1, function() -- line: 92
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
