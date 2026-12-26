-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil = out.AnimationUtil, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ScytheUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "weapons", "scythe-util").ScytheUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "HalloweenWhisperController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenWhisperController"
    p1.readyTime = -1
    p1.inited = false
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: default (copy), ReplicatedStorage (copy), GameKnitController (copy)
    GameKnitController.KnitStart(p2)

    local v3 = ReplicatedStorage:WaitForChild("Assets", 10)

    if v3 ~= nil then
        v3 = v3:WaitForChild("Projectiles", 3)
    end

    if v3 ~= nil then
        v3 = v3:FindFirstChild("owl_projectile")
    end

    if not (if v3 == nil then v3 else v3:IsA("Model")) then
        default.Warn("[HalloweenWhisperController] Owl projectile template was not available during startup.")

        return nil
    end

    p2.projecileModelTemplate = v3
end

function self.onGameInit(p3) -- line: 67
    -- upvalues: Players (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy), default3 (copy)
    ClientSyncEvents.SwordSwing:connect(function(p4) -- line: 68
        -- upvalues: p3 (copy), Players (copy), Workspace (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy)
        if p3.readyTime > Workspace:GetServerTimeNow() or p4:isCancelled() then
            return nil
        end

        local v4 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v4 ~= nil then
            v4 = v4.itemType
        end

        if v4 ~= ItemType.WHISPER_FEATHER or not EntityUtil:getLocalPlayerEntity() then
            return nil
        end

        local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

        if IsCasting ~= 0 and IsCasting == IsCasting and IsCasting ~= "" and IsCasting then
            return nil
        end

        p3.readyTime = Workspace:GetServerTimeNow() + 0.4
        p3:playLocalAnimation()

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local targetEntity = p4.targetEntity

        if targetEntity ~= nil then
            targetEntity = targetEntity:getInstance().PrimaryPart

            if targetEntity ~= nil then
                targetEntity = targetEntity.Position
            end
        end
    end)
    default3.Client:Get("SpecialWeaponHit"):Connect(function(p5) -- line: 108
        -- upvalues: p3 (copy), ItemType (copy)
        if p5.item ~= ItemType.WHISPER_FEATHER then
            return nil
        end

        p3:featherEffect(p5.attacker, p5.target)
    end)
end

function self.playLocalAnimation(_) -- line: 115
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ScytheUtil (copy)
    local AttackCount = Players.LocalPlayer:GetAttribute("AttackCount")

    if AttackCount == nil then
        AttackCount = 0
    end

    local _ = AttackCount % #ScytheUtil:getScytheAttackSequence()
    local v5 = RandomUtil.fromList(AnimationType.DART_THROW_1, AnimationType.DART_THROW_2)
    local v6 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(v5))
    local v7 = if v6 == nil then v6 else v6.Length

    if v7 ~= 0 and v7 == v7 and v7 and v6 ~= nil then
        v6:AdjustSpeed(v7 / 0.35)
    end
end

function self.featherEffect(p7, p8, p9) -- line: 136
    -- upvalues: InQuad (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy)
    if not p7.projecileModelTemplate then
        local v8 = ReplicatedStorage:WaitForChild("Assets", 10)

        if v8 ~= nil then
            v8 = v8:WaitForChild("Projectiles", 3)
        end

        if v8 ~= nil then
            v8 = v8:FindFirstChild("owl_projectile")
        end

        if not (if v8 == nil then v8 else v8:IsA("Model")) then
            default.Warn("[HalloweenWhisperController] Owl projectile template was not available for feather effect.")

            return nil
        end

        p7.projecileModelTemplate = v8
    end

    local clone = p7.projecileModelTemplate:Clone()
    local Character = p8.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local Character2 = p8.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.CFrame.LookVector.Unit
        end
    end

    if not Character2 then
        return nil
    end

    local PrimaryPart

    if p9 ~= nil then
        PrimaryPart = p9.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    else
        PrimaryPart = p9
    end

    if PrimaryPart == nil then
        PrimaryPart = Character + Character2 * 15
    end

    local v9 = Character2 * 2

    clone:PivotTo(CFrame.new(Character + v9, PrimaryPart))
    clone.Parent = Workspace

    local v10 = Character2 * 20
    local v11 = CFrame.new(PrimaryPart, PrimaryPart + v10)

    default2(0.1, InQuad, function(p10) -- line: 201
        -- upvalues: clone (copy)
        clone:PivotTo(p10)
    end, clone.PrimaryPart.CFrame, v11)
    task.delay(0.1, function() -- line: 204
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
