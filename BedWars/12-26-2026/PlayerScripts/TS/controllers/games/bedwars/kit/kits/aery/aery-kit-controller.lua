-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, ReplicatedStorage, RunService = services.HttpService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local AeryStacksUi = RuntimeLib.import(script, script.Parent, "ui", "aery-stack-ui").AeryStacksUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "AeryKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.AERY)
    p1.Name = "AeryKitController"
end

function self.onKitLocalActivated(p2, p3) -- line: 39
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy)
    p2:setUpTree(p3)
    default.Client:OnEvent("AeryGiveButterfly", function(p4) -- line: 41
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
        if not Players.LocalPlayer.Character then
            return nil
        end

        local v3 = p2:getKitSkinData(Players.LocalPlayer.Character)
        local v4 = if v3 == nil then v3 else v3.butterflySpawnSound

        if v4 == nil then
            v4 = GameSound.AERY_BUTTERFLY_SPAWN
        end

        AudioManager:playAudio(v4, {
            category = AudioCategory.EFFECTS
        })

        local v5 = false
        local n1 = 0

        while true do
            if v5 then
                n1 += 1
            else
                v5 = true
            end

            if n1 < p4.amount then
                local clone = if if v3 == nil then v3 else v3.butterflyEffect then v3.butterflyEffect:Clone() else ReplicatedStorage.Assets.Effects.AeryButterfly:Clone()

                clone.Parent = Workspace
                clone:PivotTo(CFrame.new(p4.position))

                local v6 = Maid.new()

                v6:GiveTask(function() -- line: 83
                    -- upvalues: clone (copy)
                    clone:Destroy()
                end)

                local n2 = 0
                local v7 = n1 * 0.2 + 1.2
                local UpperTorso = p4.givenToEntity:FindFirstChild("UpperTorso")

                if UpperTorso == nil then
                    break
                end

                local v10 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
                local v11 = HttpService:GenerateGUID(false)

                RunService:BindToRenderStep(v11, Enum.RenderPriority.Last.Value, function(p5) -- line: 94
                    -- upvalues: clone (copy), n2 (ref), v7 (copy), UpperTorso (copy), v10 (copy)
                    if UpperTorso.Parent == nil or clone.PrimaryPart == nil then
                        return nil
                    end

                    n2 += p5

                    local v13 = math.clamp(n2 / v7, 0, 1)
                    local v14 = clone.PrimaryPart.Position:Lerp(UpperTorso.Position, (math.sqrt(v13)))
                    local v16 = math.sin(v13 * 3.141592653589793)
                    local v17 = v14 + v10 * Vector3.new(v16, v16, v16)

                    clone:PivotTo(CFrame.new(v17))
                end)
                v6:GiveTask(function() -- line: 111
                    -- upvalues: v11 (copy), RunService (copy)
                    RunService:UnbindFromRenderStep(v11)
                end)
                task.delay(v7, function() -- line: 114
                    -- upvalues: v3 (copy), v6 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    local v18 = v3

                    if v3 ~= nil then
                        v18 = v3.butterflyConsumeSound
                    end

                    if v18 == nil then
                        v18 = GameSound.AERY_BUTTERFLY_CONSUME
                    end

                    AudioManager:playAudio(v18, {
                        category = AudioCategory.EFFECTS
                    })
                    v6:DoCleaning()
                end)
                continue
            end

            return
        end

        return nil
    end):andThen(function(p6) -- line: 131
        -- upvalues: p3 (copy)
        p3:GiveTask(p6)
    end)
end

function self.onKitLocalDeactivated(p7) -- line: 135
    p7:unmountTree()
end

function self.onKitReplicationActivated(_, _) -- line: 138
end

function self.onKitReplicationDeactivated(_) -- line: 140
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 142
end

function self.onAbilityUsed(_, _, _) -- line: 144
end

function self.setUpTree(p17, p18) -- line: 146
    -- upvalues: KnitClient (copy), src (copy), Players (copy), AeryStacksUi (copy)
    p17:unmountTree()

    if not p17.aeryStackTree then
        local AeryStacks = Players.LocalPlayer:GetAttribute("AeryStacks")

        if AeryStacks == nil then
            AeryStacks = 0
        end

        p17.aeryStackTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(AeryStacksUi, {
            aeryStacks = AeryStacks
        }))
    end

    p18:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("AeryStacks"):Connect(function() -- line: 158
        -- upvalues: p17 (copy)
        p17:updateTree()
    end))
end

function self.updateTree(p19) -- line: 162
    -- upvalues: src (copy), Players (copy), AeryStacksUi (copy)
    if p19.aeryStackTree then
        local AeryStacks = Players.LocalPlayer:GetAttribute("AeryStacks")

        if AeryStacks == nil then
            AeryStacks = 0
        end

        src.update(p19.aeryStackTree, src.createElement(AeryStacksUi, {
            aeryStacks = AeryStacks
        }))
    end
end

function self.unmountTree(p20) -- line: 174
    -- upvalues: src (copy)
    if p20.aeryStackTree then
        src.unmount(p20.aeryStackTree)
        p20.aeryStackTree = nil
    end
end

function self.getKitSkinData(_, p22) -- line: 180
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    return if p22 then BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p22)].aery else nil
end

KnitClient.CreateController(self.new())

return nil
