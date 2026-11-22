-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil, AudioManager = out.ConstantManager, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local v1 = ConstantManager.registerConstants(script, {
    offset = 0.58
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ForestEnchantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy), StatusEffectType (copy)
    KnitController.constructor(p1)
    p1.Name = "ForestEnchantController"
    p1.hasEnchant = false
    p1.effectTypes = {
        [StatusEffectType.ENCHANT_FOREST] = true
    }
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), GameType (copy), default (copy), GameSound (copy), v1 (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.FOREST_ENCHANT_ACTIVATE },
        loadOnGameTypes = {
            GameType.BEDWARS,
            GameType.PVP_ARENA
        }
    })
    default.Client:Get("ForestEnchantActivated"):Connect(function(p3) -- line: 52
        -- upvalues: AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), v1 (copy)
        local AudioManager2, FOREST_ENCHANT_ACTIVATE, t4, Position, v4

        if p3.attacker == Players.LocalPlayer.Character then
            AudioManager2 = AudioManager
            FOREST_ENCHANT_ACTIVATE = GameSound.FOREST_ENCHANT_ACTIVATE
            t4 = {}
            v4 = false
        elseif p3.victim.PrimaryPart then
            AudioManager2 = AudioManager
            FOREST_ENCHANT_ACTIVATE = GameSound.FOREST_ENCHANT_ACTIVATE
            t4 = {}
            Position = p3.victim:GetPrimaryPartCFrame().Position
            v4 = false
        else
            v4 = true
        end

        if not v4 then
            t4.position = Position
            AudioManager2:playAudio(FOREST_ENCHANT_ACTIVATE, t4)
        end

        local clone = ReplicatedStorage.Assets.Effects.ForestEnchant:Clone()

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v5(p4) -- line: 62
            -- upvalues: v1 (copy)
            if p4:IsA("Beam") then
                p4:SetTextureOffset(v1.offset)
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("Beam") then
                v7:SetTextureOffset(v1.offset)
            end
        end

        local v8 = Maid.new()

        v8:GiveTask(clone)
        v8:GiveTask(RunService.Heartbeat:Connect(function() -- line: 72
            -- upvalues: p3 (copy), clone (copy), v8 (copy)
            if not (p3.attacker.PrimaryPart and p3.victim.PrimaryPart) then
                v8:DoCleaning()

                return nil
            end

            clone.Position = p3.attacker.PrimaryPart.Position

            for _, child in clone:GetChildren() do
                if child:IsA("Attachment") then
                    local Position = p3.victim:GetPrimaryPartCFrame().Position

                    child.WorldPosition = if child.Name == "destination" then p3.attacker:GetPrimaryPartCFrame().Position else Position
                end
            end
        end))
        task.delay(1.2, function() -- line: 89
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p5) -- line: 93
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy)
        if p2.effectTypes[p5.statusEffect] == nil then
            return nil
        end

        if Players:GetPlayerFromCharacter(p5.entityInstance) == Players.LocalPlayer then
            p2.hasEnchant = true
            RuntimeLib.Promise.defer(function() -- line: 102
                -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy)
                while RuntimeLib.Promise.delay(0.5):await() and p2.hasEnchant do
                    for _, player in Players:GetPlayers() do
                        if p2:checkCooldown(player) then
                            p2:mountEffect(player)
                        end
                    end
                end
            end)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p6) -- line: 113
        -- upvalues: p2 (copy), Players (copy)
        if p2.effectTypes[p6.statusEffect] == nil or p6.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        p2.hasEnchant = false
        p2:unmountAllEffects()
    end)
end

function self.checkCooldown(_, p8) -- line: 126
    -- upvalues: Players (copy), Workspace (copy), EntityUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local v9 = EntityUtil:getLocalPlayerEntity()
    local v10 = EntityUtil:getEntity(p8)

    if v9 and v10 and v9:canAttack(v10) then
        local Attribute = p8:GetAttribute("ForestCooldown" .. tostring((math.abs(LocalPlayer.UserId))))

        if Attribute ~= 0 and Attribute == Attribute then
            Attribute = Attribute and Workspace:GetServerTimeNow() < Attribute
        end

        return not (Attribute ~= 0 and Attribute == Attribute and Attribute)
    end

    return false
end

function self.mountEffect(_, p10) -- line: 143
    -- upvalues: GameQueryUtil (copy), Players (copy), ReplicatedStorage (copy), RunService (copy)
    local EffectMounted = p10:GetAttribute("EffectMounted")
    local v12, v13

    if EffectMounted == 0 then
        v13 = false
    elseif EffectMounted ~= EffectMounted or EffectMounted == "" then
        v13 = false
    elseif EffectMounted then
        v12 = EffectMounted
        v13 = true
    else
        v13 = false
    end

    if not v13 then
        v12 = not p10.Character
    end

    if v12 ~= 0 and v12 == v12 and v12 ~= "" and v12 then
        return nil
    end

    p10:SetAttribute("EffectMounted", true)

    local clone = ReplicatedStorage.Assets.Effects.Seed:Clone()

    clone.Parent = p10.Character
    GameQueryUtil:setQueryIgnored(clone, true)

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p11) -- line: 158
        -- upvalues: p10 (copy), clone (copy), n1 (ref), connection (ref)
        n1 += p11

        local v14

        if clone then
            local v15 = p10

            if p10 ~= nil then
                v15 = p10.Character

                if v15 ~= nil then
                    v15 = v15.PrimaryPart
                end
            end

            v14 = v15
        else
            v14 = clone
        end

        if v14 then
            local v16 = p10.Character:GetPrimaryPartCFrame().Position + Vector3.new(0, 7, 0)

            clone.CFrame = CFrame.new(v16) * CFrame.Angles(0, n1 * 3.141592653589793 / 2, 0)
        else
            clone:Destroy()
            p10:SetAttribute("EffectMounted", false)
            connection:Disconnect()
        end
    end)
    p10:GetAttributeChangedSignal("ForestCooldown" .. tostring((math.abs(Players.LocalPlayer.UserId)))):Connect(function() -- line: 185
        -- upvalues: p10 (copy), clone (copy), connection (ref)
        clone:Destroy()
        p10:SetAttribute("EffectMounted", false)
        connection:Disconnect()
    end)
end

function self.unmountAllEffects(_) -- line: 191
    -- upvalues: Players (copy)
    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Seed")
        end

        if Character then
            Character:Destroy()
            player:SetAttribute("EffectMounted", false)
        end
    end
end

KnitClient.CreateController(self.new())

return nil
