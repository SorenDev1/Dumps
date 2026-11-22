-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, MobileTouchType, RandomUtil = out.AudioCategory, out.AnimationUtil, out.MobileTouchType, out.RandomUtil
local AudioManager, WatchPlayer = out.AudioManager, out.WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "KaidaClawLobbyGadgetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KaidaClawLobbyGadgetController"
    p1.maid = Maid.new()
    p1.lastAttackTime = 0
    p1.enableTime = 0
    p1.playerCastingDataMap = {}
    p1.clawColors = {
        Color3.fromRGB(75, 75, 75),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(43, 229, 229),
        Color3.fromRGB(49, 229, 94)
    }
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: WatchPlayer (copy), Players (copy), KnitController (copy), LobbyGadgetType (copy), default (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isLobbyServer() then
        return nil
    end

    WatchPlayer(function(p3, p4) -- line: 55
        -- upvalues: p2 (copy), Players (copy), LobbyGadgetType (copy)
        if p3 ~= Players.LocalPlayer then
            return nil
        end

        if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.KAIDA_CLAW then
            p2:equip()
        else
            p2:unequip()
        end

        p4:GiveTask(p3:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 67
            -- upvalues: p3 (copy), p2 (copy), LobbyGadgetType (copy)
            if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.KAIDA_CLAW then
                p2:equip()
            else
                p2:unequip()
            end
        end))
    end)
    default.Client:Get("SummonerClawAttackFromServer"):Connect(function(p5, p6, p7) -- line: 76
        -- upvalues: p2 (copy), Players (copy)
        if p5 ~= Players.LocalPlayer then
            p2:clawAttack(p5, p6, p7)
        end
    end)
end

function self.equip(p8) -- line: 82
    -- upvalues: Flamework (copy), MobileTouchType (copy), Workspace (copy), ClientSyncEvents (copy)
    p8.enableTime = Workspace:GetServerTimeNow()

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Summoner Claw Attack",
        boundFunction = function(_, p10, _) -- boundFunction | line: 88
            -- upvalues: p8 (copy)
            if p10 == Enum.UserInputState.Begin then
                p8:attack()
            end
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 95
                -- upvalues: p8 (copy)
                p8:attack()
            end
        }
    })

    p8.maid:GiveTask(v4)
    p8.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:connect(function(_) -- line: 102
        -- upvalues: p8 (copy)
        p8:attack()
    end))
end

function self.unequip(p13) -- line: 106
    p13.maid:DoCleaning()
end

function self.attack(p14) -- line: 109
    -- upvalues: Players (copy), Workspace (copy), LobbyGadgetType (copy), default (copy), PlaceUtil (copy)
    if Workspace:GetServerTimeNow() - p14.enableTime < 0.1 or not PlaceUtil.isLobbyServer() or Players.LocalPlayer:GetAttribute("LobbyGadgetType") ~= LobbyGadgetType.KAIDA_CLAW or Workspace:GetServerTimeNow() - p14.lastAttackTime < 1 then
        return nil
    end

    p14.lastAttackTime = Workspace:GetServerTimeNow()

    local LookVector = Workspace.CurrentCamera.CFrame.LookVector
    local PrimaryPartPosition = Players.LocalPlayer.Character.PrimaryPart.Position

    task.spawn(function() -- line: 128
        -- upvalues: p14 (copy), LookVector (copy), PrimaryPartPosition (copy), Players (copy)
        p14:clawAttack(Players.LocalPlayer, PrimaryPartPosition, LookVector)
    end)
    default.Client:Get("SummonerClawAttackRequest"):SendToServer({
        position = PrimaryPartPosition,
        direction = LookVector,
        clientTime = Workspace:GetServerTimeNow()
    })
end

function self.clawAttack(_, p16, _, p18) -- line: 137
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local Character = p16.Character

    if not Character then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v5 = Maid.new()
    local v7 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]
    local Summoner_DragonClaw = ReplicatedStorage.Assets.Misc.Kaida.Summoner_DragonClaw
    local kaida = v7.kaida

    if kaida ~= nil then
        kaida = kaida.dragon_claw
    end

    if kaida then
        Summoner_DragonClaw = v7.kaida.dragon_claw
    end

    local clone = Summoner_DragonClaw:Clone()

    clone.Parent = Workspace

    local Children = clone:GetChildren()

    local function v8(p19) -- line: 163
        return p19:IsA("MeshPart")
    end

    local t6 = {}
    local n1 = 0

    for v9, v10 in Children do
        local _ = v9 - 1

        if v10:IsA("MeshPart") == true then
            n1 += 1
            t6[n1] = v10
        end
    end

    local v11 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

    if p16 == Players.LocalPlayer and v11 then
        local function v12(p20) -- line: 181
            p20.Transparency = 0.6
        end

        for v13, v14 in t6 do
            local _ = v13 - 1

            v14.Transparency = 0.6
        end
    end

    local v15 = Color3.fromRGB(49, 229, 94)

    clone.dragon_claw_nail_mesh.Color = v15
    AudioManager:playAudio(RandomUtil.fromList(GameSound.SUMMONER_CLAW_ATTACK_1, GameSound.SUMMONER_CLAW_ATTACK_2, GameSound.SUMMONER_CLAW_ATTACK_3, GameSound.SUMMONER_CLAW_ATTACK_4), {
        position = PrimaryPart.Position,
        category = AudioCategory.COSMETICS
    })

    if p16 == Players.LocalPlayer then
        AnimationUtil:playAnimation(p16, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_CHARACTER_SWIPE), {
            looped = false
        })
    end

    local Unit = Vector3.new(p18.X, 0, p18.Z).Unit
    local v17 = Unit:Cross((Vector3.new(0, 1, 0))).Unit * -1
    local v18 = PrimaryPart.Position + v17 * 5 + Unit * 6
    local Unit2 = (v18 + p18 * 13 - v18).Unit

    clone:PivotTo((CFrame.new(v18, v18 + Unit2)))
    clone.PrimaryPart.Anchored = true

    local connection = RunService.Heartbeat:Connect(function() -- line: 226
        -- upvalues: clone (copy)
        local TransformedWorldCFrame = clone.RootPart.root.fore_arm.TransformedWorldCFrame
        local Portal1 = clone.Portal1

        if Portal1 ~= nil then
            Portal1:PivotTo(TransformedWorldCFrame)
        end

        local v19 = TransformedWorldCFrame * CFrame.Angles(3.141592653589793, 0, 0)
        local Portal2 = clone.Portal2

        if Portal2 ~= nil then
            Portal2:PivotTo(v19)
        end
    end)

    AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_CLAW_ATTACK), {
        looped = false,
        speed = 1
    })
    task.wait(0.5)

    local n2 = 0
    local v20 = if v11 then 0.6 else 0
    local connection2 = RunService.Heartbeat:Connect(function(p21) -- line: 252
        -- upvalues: t6 (copy), n2 (ref), v20 (copy)
        n2 += p21

        local v22 = math.clamp(n2 / 0.25, v20, 1)

        for v23, v24 in t6 do
            local _ = v23 - 1

            v24.Transparency = v22
        end
    end)

    task.delay(0.25, function() -- line: 262
        -- upvalues: v5 (copy), clone (copy), connection (copy), connection2 (copy)
        v5:DoCleaning()
        connection2:Disconnect()
        connection:Disconnect()
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
