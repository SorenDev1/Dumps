-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager, WatchCollectionTag = out.GameQueryUtil, out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local IRON_ORE_MESH_BLOCK = ItemType.IRON_ORE_MESH_BLOCK
local t1 = {
    GameSound.ORE_HIT_1,
    GameSound.ORE_HIT_2,
    GameSound.ORE_HIT_3
}
local t2 = {
    Vector2.new(0, 2),
    Vector2.new(1, 2),
    Vector2.new(2, 2),
    Vector2.new(2, 1),
    Vector2.new(2, 0)
}
local v1 = Color3.fromRGB(1, 255, 158)
local v2 = Color3.fromRGB(105, 237, 250)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "OreMiningController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: KnitController (copy), LoggerProvider (copy)
    KnitController.constructor(p1)
    p1.Name = "OreMiningController"
    p1.screenShakeCounter = 0
    p1.logger = LoggerProvider.getLogger("OreMiningController")
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: WatchCollectionTag (copy), ClientSyncEvents (copy), KnitController (copy), IRON_ORE_MESH_BLOCK (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(IRON_ORE_MESH_BLOCK, function(p3) -- line: 57
        -- upvalues: p2 (copy)
        local connection

        connection = p3.Destroying:Connect(function() -- line: 59
            -- upvalues: p3 (copy), connection (ref), p2 (copy)
            p2:playOreDestructionEffects(p3)
            connection:Disconnect()
        end)
        task.defer(function() -- line: 65
            -- upvalues: p3 (copy), p2 (copy)
            p2:showBonusLoot(p3)
        end)
    end)
    ClientSyncEvents.DamageBlock:connect(function(p4) -- line: 70
        -- upvalues: p2 (copy), IRON_ORE_MESH_BLOCK (copy)
        if p4.blockType == IRON_ORE_MESH_BLOCK then
            p2:playOreHitSound()
            p2:playOreHitEffects()
        end
    end)
end

function self.showBonusLoot(_, p6) -- line: 77
    -- upvalues: RandomUtil (copy), v1 (copy), v2 (copy)
    local IronCount = p6:GetAttribute("IronCount")

    if IronCount == nil then
        IronCount = 0
    end

    local DiamondCount = p6:GetAttribute("DiamondCount")

    if DiamondCount == nil then
        DiamondCount = 0
    end

    local EmeraldCount = p6:GetAttribute("EmeraldCount")

    if EmeraldCount == nil then
        EmeraldCount = 0
    end

    local v5 = IronCount + DiamondCount + EmeraldCount
    local _ = IronCount / v5
    local v6 = DiamondCount / v5
    local v7 = EmeraldCount / v5

    if not (v6 > 0 or v7 > 0) then
        return
    end

    local Descendants = p6:GetDescendants()
    local t6 = {}
    local n1 = 0

    for v8, v9 in Descendants do
        local _ = v8 - 1
        local Folder = v9:IsA("Folder") and (v6 == 1 or v7 == 1 or v9.Name ~= "Bottom")

        if Folder == true then
            n1 += 1
            t6[n1] = v9
        end
    end

    local function v10(p7, p8, _, _) -- line: 114
        for v11, child in (p8:GetChildren()) do
            local _ = v11 - 1

            table.insert(p7, child)
        end

        return p7
    end

    local v12 = {}

    for i = 1, #t6 do
        v12 = v10(v12, t6[i], i - 1, t6)
    end

    local v13

    if DiamondCount == 0 then
        v13 = v12
    elseif DiamondCount == DiamondCount and DiamondCount then
        local n2 = 0

        v13 = v12

        local v14 = false

        while true do
            if v14 then
                n2 += 1
            else
                v14 = true
            end

            if n2 < math.max(1, (math.floor(v6 * #v12))) then
                local v17 = RandomUtil.fromList(unpack(v13))
                local t7 = {}
                local n3 = 0

                for v18, v19 in v13 do
                    local _ = v18 - 1

                    if v19 ~= v17 == true then
                        n3 += 1
                        t7[n3] = v19
                    end
                end

                if v17 ~= nil then
                    v17.TextureID = ""
                    v17.Color = v2
                end

                v13 = t7
                continue
            end

            break
        end
    else
        v13 = v12
    end

    if EmeraldCount ~= 0 and EmeraldCount == EmeraldCount and EmeraldCount then
        local n4 = 0
        local v20 = false

        while true do
            if v20 then
                n4 += 1
            else
                v20 = true
            end

            if n4 < math.max(1, (math.floor(v7 * #v12))) then
                local v23 = RandomUtil.fromList(unpack(v13))
                local t8 = {}
                local n5 = 0

                for v24, v25 in v13 do
                    local _ = v24 - 1

                    if v25 ~= v23 == true then
                        n5 += 1
                        t8[n5] = v25
                    end
                end

                if v23 ~= nil then
                    v23.TextureID = ""
                    v23.Color = v1
                end

                v13 = t8
                continue
            end

            break
        end
    end
end

function self.playOreHitSound(_) -- line: 216
    -- upvalues: RandomUtil (copy), AudioManager (copy), t1 (copy)
    AudioManager:playAudio((RandomUtil.fromList(unpack(t1))))
end

function self.playOreHitEffects(p12) -- line: 220
    -- upvalues: GameQueryUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ScreenShakeUtil (copy), EffectUtil (copy), IRON_ORE_MESH_BLOCK (copy), t2 (copy)
    local v27 = t2[p12.screenShakeCounter % #t2 + 1]

    ScreenShakeUtil.shakeScreenDirection(v27, {
        magnitude = 0.01,
        duration = 0.1
    })
    p12.screenShakeCounter += 1

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local v28 = RaycastParams.new()

    v28.FilterType = Enum.RaycastFilterType.Blacklist
    v28.FilterDescendantsInstances = { Character }

    local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
    local v29 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction * 50, v28)

    if (if v29 == nil then v29 else v29.Instance) and v29.Instance.Name == IRON_ORE_MESH_BLOCK then
        local clone = ReplicatedStorage.Assets.Effects.MiningDebris:Clone()

        clone.CFrame = CFrame.lookAt(v29.Position, CurrentCamera.CFrame.Position)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            sizeMultiplier = 1,
            destroyAfterSec = 1
        })
    end
end

function self.playOreDestructionEffects(p13, p14) -- line: 264
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GameQueryUtil (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ItemType (copy), IRON_ORE_MESH_BLOCK (copy)
    local v30 = Maid.new()
    local v31, v32 = RuntimeLib.try(function() -- line: 266
        -- upvalues: p14 (copy), v30 (copy), RuntimeLib (copy), BlockEngine (copy), GameQueryUtil (copy), KnitClient (copy), Players (copy), Workspace (copy), ItemType (copy), IRON_ORE_MESH_BLOCK (copy)
        local v33 = BlockEngine:getHandlerRegistry():getHandler(ItemType.IRON_ORE_MESH_BLOCK)

        if not v33 then
            v30:DoCleaning()

            return RuntimeLib.TRY_RETURN, {}
        end

        local v34 = BlockEngine:getBlockPosition(p14.Position)
        local v35 = v33:place(v34, 0)

        v30:GiveTask(function() -- line: 275
            -- upvalues: v35 (copy)
            v35:Destroy()
        end)
        v35.CanCollide = false
        v35.CanQuery = false
        v35.CastShadow = false
        v35.Parent = Workspace

        local Character

        task.delay(0.25, function() -- line: 285
            -- upvalues: v34 (copy), v35 (copy), Character (ref), v30 (copy), RuntimeLib (copy), KnitClient (copy), IRON_ORE_MESH_BLOCK (copy)
            RuntimeLib.try(function() -- line: 286
                -- upvalues: v34 (copy), v35 (copy), Character (ref), KnitClient (copy), IRON_ORE_MESH_BLOCK (copy)
                local n6 = 0
                local v36 = false

                while true do
                    if v36 then
                        n6 += 1
                    else
                        v36 = true
                    end

                    if n6 < 12 then
                        KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(v35, IRON_ORE_MESH_BLOCK, v34, Character, n6)
                        continue
                    end

                    break
                end
            end, nil, function() -- line: 302
                -- upvalues: v30 (copy)
                v30:DoCleaning()
            end)
        end)

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:GetPivot().LookVector
        end

        if Character2 == nil then
            Character2 = Vector3.new(5, 5, 5)
        end

        Character = Character2

        local Descendants = v35:GetDescendants()

        local function v37(p15, p16) -- line: 318
            -- upvalues: Character (ref), GameQueryUtil (copy)
            if not p15:IsA("BasePart") then
                return
            end

            p15.Anchored = false
            p15.CanCollide = true
            p15.CollisionGroup = "Players"
            GameQueryUtil:setQueryIgnored(p15, true)

            local v38 = math.random() * 3.141592653589793 * 2
            local v39 = math.random() * 10 + 5
            local Unit = Character.Unit
            local v40 = 5 + math.random() * 5
            local v44 = Vector3.new(v39 * math.cos(v38), 5 + 5 * math.random(), v39 * math.sin(v38))
            local Mass = p15.Mass

            p15:ApplyImpulse(Unit * v40 + v44 * Mass)
            task.delay(0.01 * p16, function() -- line: 332
                -- upvalues: p15 (copy)
                return p15:Destroy()
            end)
        end

        for v45, v46 in Descendants do
            v37(v46, v45 - 1, Descendants)
        end
    end, function(p17) -- line: 340
        -- upvalues: p13 (copy), v30 (copy)
        v30:DoCleaning()
        p13.logger:Error("Error in ore mining controller {}", p17)
    end)

    if v31 then
        return unpack(v32)
    end
end

KnitClient.CreateController(self.new())

return nil
