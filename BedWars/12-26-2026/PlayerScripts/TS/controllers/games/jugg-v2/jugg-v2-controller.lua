-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager = out.AnimationUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local JuggHud = RuntimeLib.import(script, script.Parent, "ui", "jugg-hud").JuggHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "JuggV2Controller"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.JUGGERNAUT_V2 })
    p1.Name = "JuggV2Controller"
    p1.swordMap = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 48
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), default (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.JUGGERNAUT_GROUND_SMASH,
            GameSound.JUGGERNAUT_EXPLOSION_1,
            GameSound.JUGGERNAUT_LEAP,
            GameSound.JUGGERNAUT_SPIN
        }
    })
    p3:mountJuggHud()
    default.Client:Get("SpawnJuggnautSword"):Connect(function(p4) -- line: 53
        -- upvalues: p3 (copy), Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.JuggernautRageBlade:Clone()

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v3(p5) -- line: 58
            if p5:IsA("AudioPlayer") then
                p5:Play()
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("AudioPlayer") then
                v5:Play()
            end
        end

        if not clone then
            return
        end

        local PrimaryPart = clone.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        p3.swordMap[p4.secret] = clone
        clone:SetAttribute("Secret", p4.secret)
        p4.position -= Vector3.new(0, 1, 0)
        clone:PivotTo(CFrame.new(p4.position))

        local v6 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Collect",
            HoldDuration = 3,
            RequiresLineOfSight = false,
            MaxActivationDistance = 5,
            Parent = PrimaryPart,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        v6.Triggered:Connect(function(p6) -- line: 88
            -- upvalues: clone (copy), v6 (copy), p3 (copy), Flamework (copy), Players (copy), EntityUtil (copy)
            if p6 ~= Players.LocalPlayer then
                return
            end

            local v7 = EntityUtil:getEntity(p6)

            if v7 ~= nil then
                v7 = v7:isAlive()
            end

            if not v7 then
                return nil
            end

            if p3:useSword(clone) then
                v6:Destroy()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "You are now the Juggernaut!"
                })
            else
                v6:Destroy()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You are late! Somebody else has took the sword!"
                })
            end
        end)
    end)
    default.Client:Get("UseJuggernautSword"):Connect(function(p7) -- line: 115
        -- upvalues: p3 (copy)
        local v8 = p3.swordMap[p7.secret]

        if v8 then
            p3:pullSwordAnimation(p7.player, v8)
            p3.swordMap[p7.secret] = nil
        end
    end)
    default.Client:Get("NewJuggernaut"):Connect(function(p8) -- line: 126
        -- upvalues: p3 (copy), Players (copy), ClientStore (copy)
        p3:newJuggernautEffect(p8.player)

        if p8.player == Players.LocalPlayer then
            ClientStore:dispatch({
                type = "InventorySelectHotbarItemGroup",
                itemGroup = "sword"
            })
        end
    end)
end

function self.mountJuggHud(_) -- line: 136
    -- upvalues: Flamework (copy), JuggHud (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "JuggHud",
        app = JuggHud
    }, {})
end

function self.useSword(_, p11) -- line: 142
    -- upvalues: default (copy)
    local Secret = p11:GetAttribute("Secret")
    local v9 = default.Client:Get("UseJuggnautSword"):CallServer({
        secret = Secret
    })

    if v9 == nil then
        v9 = false
    end

    return v9
end

function self.pullSwordAnimation(_, p13, p14) -- line: 152
    -- upvalues: AnimationUtil (copy), Players (copy), ReplicatedStorage (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), WeldUtil (copy)
    local Model = p14:FindFirstChild("Model")
    local clone = ReplicatedStorage.Assets.Effects.SwordInStone:Clone()

    clone.Parent = p13.Character

    if Model ~= nil then
        Model:Destroy()
    end

    WeldUtil:weldCharacterAccessories(p13.Character)

    local v10 = InventoryUtil.getHandItem(p13)

    if v10 ~= nil then
        v10.tool:Destroy()
    end

    local v11 = AnimationUtil:playAnimation(p13, GameAnimationUtil:getAssetId(AnimationType.JUGGERNAUT_PULL_SWORD))

    if v11 ~= nil then
        v11.Stopped:Connect(function() -- line: 168
            -- upvalues: p13 (copy), clone (copy), Players (copy), ClientStore (copy)
            clone:Destroy()

            if p13 == Players.LocalPlayer then
                ClientStore:dispatch({
                    type = "InventorySelectHotbarItemGroup",
                    itemGroup = "sword"
                })
            end
        end)
    end

    p14:Destroy()
end

function self.newJuggernautEffect(_, p16) -- line: 180
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local Character = p16.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.NewJuggernaut:Clone()

    clone.Position = Character
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v12(p17) -- line: 196
        if p17:IsA("ParticleEmitter") then
            p17:Emit(30)
        end
    end

    for v13, v14 in Descendants do
        local _ = v13 - 1

        if v14:IsA("ParticleEmitter") then
            v14:Emit(30)
        end
    end

    AudioManager:playAudio(GameSound.JUGGERNAUT_EXPLOSION_1, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.7,
        position = Character
    })
    task.delay(1, function() -- line: 209
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
