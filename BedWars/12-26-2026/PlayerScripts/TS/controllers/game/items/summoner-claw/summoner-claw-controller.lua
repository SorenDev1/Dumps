-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local summoner_getClawData = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-util").summoner_getClawData
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "SummonerClawController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SummonerClawController"
    p1.clawColors = {
        Color3.fromRGB(75, 75, 75),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(43, 229, 229),
        Color3.fromRGB(49, 229, 94)
    }
    p1.debugging = false
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SummonerClawAttackFromServer"):Connect(function(p3, p4, p5, p6) -- line: 47
        -- upvalues: p2 (copy), Players (copy)
        if p3 ~= Players.LocalPlayer then
            p2:clawAttack(p3, p4, p5, p6)
        end
    end)
end

function self.clawAttack(p7, p8, _, p10, p11) -- line: 53
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), summoner_getClawData (copy), GameSound (copy)
    local Character = p8.Character

    if not Character then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v3 = Maid.new()
    local v5 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]
    local Summoner_DragonClaw = ReplicatedStorage.Assets.Misc.Kaida.Summoner_DragonClaw
    local kaida = v5.kaida

    if kaida ~= nil then
        kaida = kaida.dragon_claw
    end

    if kaida then
        Summoner_DragonClaw = v5.kaida.dragon_claw
    end

    local clone = Summoner_DragonClaw:Clone()

    if KnitClient2.Controllers.SummonerKitSkinController:isPrismaticSkin(p8) then
        KnitClient2.Controllers.SummonerKitSkinController:applyClawRGB(clone)
    end

    clone.Parent = Workspace

    local Children = clone:GetChildren()

    local function v6(p12) -- line: 83
        return p12:IsA("MeshPart")
    end

    local t4 = {}
    local n1 = 0

    for v7, v8 in Children do
        local _ = v7 - 1

        if v8:IsA("MeshPart") == true then
            n1 += 1
            t4[n1] = v8
        end
    end

    local v9 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

    if p8 == Players.LocalPlayer and v9 then
        local function v10(p13) -- line: 101
            p13.Transparency = 0.6
        end

        for v11, v12 in t4 do
            local _ = v11 - 1

            v12.Transparency = 0.6
        end
    end

    local v13 = p7.clawColors[summoner_getClawData(p11).level - 1 + 1]

    clone.dragon_claw_nail_mesh.Color = v13

    local kaida2

    if v5 ~= nil then
        kaida2 = v5.kaida

        if kaida2 ~= nil then
            kaida2 = kaida2.clawAttackSounds
        end
    else
        kaida2 = v5
    end

    local v14 = if kaida2 then v5.kaida.clawAttackSounds else {
        GameSound.SUMMONER_CLAW_ATTACK_1,
        GameSound.SUMMONER_CLAW_ATTACK_2,
        GameSound.SUMMONER_CLAW_ATTACK_3,
        GameSound.SUMMONER_CLAW_ATTACK_4
    }

    AudioManager:playAudio(RandomUtil.fromList(unpack(v14)), {
        position = PrimaryPart.Position
    })

    if p8 == Players.LocalPlayer then
        AnimationUtil:playAnimation(p8, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_CHARACTER_SWIPE), {
            looped = false
        })
    end

    local Unit = Vector3.new(p10.X, 0, p10.Z).Unit
    local v15 = Unit:Cross((Vector3.new(0, 1, 0))).Unit * -1
    local v16 = PrimaryPart.Position + v15 * 5 + Unit * 6
    local Unit2 = (v16 + p10 * 13 - v16).Unit
    local v17 = CFrame.new(v16, v16 + Unit2)

    clone:PivotTo(v17)
    clone.PrimaryPart.Anchored = true

    if RunService:IsStudio() and p7.debugging then
        local t5 = {
            Size = Vector3.new(0.1, 0.1, 4),
            Parent = Workspace
        }

        t5.Position = v16 + Unit2 * 2
        t5.Anchored = true
        t5.BrickColor = BrickColor.new("Bright red")
        t5.CanCollide = false
        make("Part", t5):PivotTo(v17)
    end

    local connection = if clone:FindFirstChild("Portal1") then RunService.Heartbeat:Connect(function() -- line: 170
        -- upvalues: clone (copy)
        local TransformedWorldCFrame = clone.RootPart.root.fore_arm.TransformedWorldCFrame
        local Portal1 = clone.Portal1

        if Portal1 ~= nil then
            Portal1:PivotTo(TransformedWorldCFrame)
        end

        local v18 = TransformedWorldCFrame * CFrame.Angles(3.141592653589793, 0, 0)
        local Portal2 = clone.Portal2

        if Portal2 ~= nil then
            Portal2:PivotTo(v18)
        end
    end) else nil

    AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_CLAW_ATTACK), {
        looped = false,
        speed = 1
    })
    task.wait(0.5)

    local n2 = 0
    local v19 = if v9 then 0.6 else 0
    local connection2 = RunService.Heartbeat:Connect(function(p14) -- line: 197
        -- upvalues: t4 (copy), n2 (ref), v19 (copy)
        n2 += p14

        local v21 = math.clamp(n2 / 0.25, v19, 1)

        for v22, v23 in t4 do
            local _ = v22 - 1

            v23.Transparency = v21
        end
    end)

    task.delay(0.25, function() -- line: 207
        -- upvalues: v3 (copy), clone (copy), connection (copy), connection2 (copy)
        v3:DoCleaning()
        connection2:Disconnect()

        if connection ~= nil then
            connection:Disconnect()
        end

        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
