-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local getOwlTargetCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-target").getOwlTargetCharacter
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local OwlUtil = RuntimeLib.import(script, script.Parent, "owl-util").OwlUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "OwlCameraController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OwlCameraController"
    p1.maid = Maid.new()
    p1.isActive = false
    p1.camera = Workspace.CurrentCamera
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("OwlSummoned"):Connect(function(p3, p4) -- line: 52
        -- upvalues: p2 (copy), Players (copy)
        p2:SummonOwl(p3, p4)

        if p3 == Players.LocalPlayer then
            p2.isActive = true
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 58
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), default (copy)
        if p5.userCharacter == Players.LocalPlayer.Character and p5.ability == AbilityId.DEACTIVE_OWL then
            p2:deactiveOwl()
            default.Client:Get("RemoveOwl"):SendToServer()
        end
    end)
    ClientSyncEvents.NewHandItem:connect(function(p6) -- line: 64
        -- upvalues: p2 (copy)
        if p2.isActive then
            p6:setCancelled(true)
        end
    end)
    default.Client:Get("OwlDeattached"):Connect(function(p7) -- line: 69
        -- upvalues: p2 (copy), Players (copy)
        if p7 == Players.LocalPlayer then
            p2:deactiveOwl()
        end
    end)
end

function self.activeOwl(p8, p9, p10) -- line: 75
    -- upvalues: Flamework (copy), getOwlTargetCharacter (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), BedwarsImageId (copy), OwlUtil (copy)
    if not getOwlTargetCharacter(p9) then
        return nil
    end

    local v3 = OwlUtil:getOwlClientModelByUser(p10)

    if not v3 then
        return nil
    end

    local PrimaryPart = v3.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    p8.camera.CameraSubject = PrimaryPart
    ClientSyncEvents.OwlNewTarget:fire(p9)
    p8.owl = OwlUtil:getOwlClientModelByUser(Players.LocalPlayer)
    p8:enableFirstPersonController()
    task.wait(0.5)
    p8.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DEACTIVE_OWL, {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = BedwarsImageId.OWL_IMAGE
        }
    }):expect())
end

function self.SummonOwl(p11, p12, p13) -- line: 100
    -- upvalues: getOwlTargetCharacter (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), OwlUtil (copy)
    local v4 = p11:getKitSkinData(p12.Character)

    if v4 ~= nil then
        local _ = v4.owlModel
    end

    local clone = if if v4 == nil then v4 else v4.owlModel then v4.owlModel:Clone() else ReplicatedStorage.Assets.Effects.OwlShooter:Clone()

    clone.Name = "TweenOwl"
    clone.Archivable = true
    clone.Parent = Workspace

    if p13 == Players.LocalPlayer then
        local function v5(p14) -- line: 117
            -- upvalues: clone (copy), ReplicatedStorage (copy), Workspace (copy)
            clone.Parent = if p14 == 0 then ReplicatedStorage else Workspace
        end

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
            clone.Parent = ReplicatedStorage
        else
            clone.Parent = Workspace
        end

        local connection = KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(v5)

        clone.Destroying:Once(function() -- line: 122
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end)
    end

    local PrimaryPart = clone.PrimaryPart

    if p12 == Players.LocalPlayer then
        make("BodyForce", {
            Name = "owlForce",
            Force = Vector3.new(0, Workspace.Gravity * PrimaryPart.Mass, 0),
            Parent = PrimaryPart
        })
        p11.camera.CameraSubject = PrimaryPart
        Players.LocalPlayer.CameraMinZoomDistance = 5
        Players.LocalPlayer.CameraMinZoomDistance = 0.5
    end

    AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.OWL_FLY))

    local Character = p12.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v8 = getOwlTargetCharacter(p13)

    if v8 ~= nil then
        v8 = v8.PrimaryPart
    end

    if not (PrimaryPart and Character and v8) then
        return nil
    end

    PrimaryPart.Position = Character.Position

    if not OwlUtil:isDodoWhisper(p12) then
        AudioManager:playAudio(GameSound.OWL_HOOT, {
            rollOffMaxDistance = 220,
            position = PrimaryPart.Position
        })
    end

    local PrimaryPartPosition = PrimaryPart.Position
    local Position = v8.Position

    PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition, Position + Vector3.new(1, 3, 1))

    local v9 = TweenInfo.new(0.5)
    local v10 = getOwlTargetCharacter(p13)

    if v10 ~= nil then
        v10 = v10:FindFirstChild("LeftUpperArm")

        if v10 ~= nil then
            v10 = v10:FindFirstChild("LeftShoulderAttachment")
        end
    end

    if v10 ~= nil then
        v10 = v10.WorldPosition + Vector3.new(0, 0.5, 0)
    end

    if v10 == nil then
        v10 = v8.Position + Vector3.new(1, 3, 1)
    end

    local v11 = getOwlTargetCharacter(p13)

    if v11 ~= nil then
        v11 = v11:GetPrimaryPartCFrame().LookVector.Unit
    end

    local v12 = v11 * 6
    local v13 = TweenService:Create(PrimaryPart, v9, {
        CFrame = CFrame.new(v10, v10 + v12)
    })

    v13:Play()
    v13.Completed:Connect(function() -- line: 197
        -- upvalues: p11 (copy), p12 (copy), p13 (copy), clone (copy), Players (copy)
        clone:Destroy()

        if p12 == Players.LocalPlayer then
            p11:activeOwl(p13, p12)
        end
    end)
end

function self.deactiveOwl(p15) -- line: 204
    -- upvalues: Players (copy), ClientSyncEvents (copy), ClientStore (copy)
    p15.maid:DoCleaning()
    ClientSyncEvents.OwlNewTarget:fire(nil)

    local Character = Players.LocalPlayer.Character

    if not Character then
        return
    end

    p15.camera.CameraSubject = Character.Humanoid
    p15.isActive = false
    p15:disableFirstPersonController()
    ClientStore:dispatch({
        type = "UnequipItemInHand",
        equip = true
    })
end

function self.enableFirstPersonController(p16) -- line: 218
    -- upvalues: Players (copy), RunService (copy), EntityUtil (copy), OwlUtil (copy)
    local owl = p16.owl

    if owl ~= nil then
        local Descendants = owl:GetDescendants()

        local function v14(p17) -- line: 222
            return p17:IsA("MeshPart") or p17:IsA("Decal") or p17:IsA("ParticleEmitter")
        end

        owl = {}

        local n1 = 0

        for v15, v16 in Descendants do
            local _ = v15 - 1

            if v14(v16) == true then
                n1 += 1
                owl[n1] = v16
            end
        end
    end

    local v17 = OwlUtil:getOwlTarget(Players.LocalPlayer)

    if not v17 then
        return nil
    end

    local v18 = EntityUtil:getEntity(v17)

    p16.FirstPersonController = RunService.Heartbeat:Connect(function() -- line: 243
        -- upvalues: p16 (copy), owl (ref), v18 (copy)
        local owl2 = p16.owl

        if owl2 ~= nil then
            owl2 = owl2:GetAttribute("TransparencyOverride")
        end

        if owl2 ~= 0 and owl2 == owl2 and owl2 ~= "" and owl2 then
            return nil
        end

        local camera = p16.camera

        if camera ~= nil then
            camera = (camera.Focus.Position - p16.camera.CFrame.Position).Magnitude
        end

        if camera == 0 or camera ~= camera or not camera or not p16.owl or not owl then
            return nil
        end

        if camera < 0.6 then
            local function v19(p18) -- line: 262
                if p18:IsA("MeshPart") or p18:IsA("Decal") then
                    p18.Transparency = 1
                end
            end

            for v20, v21 in owl do
                local _ = v20 - 1

                if v21:IsA("MeshPart") or v21:IsA("Decal") then
                    v21.Transparency = 1
                end
            end

            if v18 ~= nil then
                v18:hideNametag()
            end

            p16.owl:SetAttribute("FirstPerson", true)

            local v22 = CFrame.new(p16.owl.PrimaryPart.Position)
            local Rotation = p16.camera.CFrame.Rotation

            p16.owl.PrimaryPart.CFrame = v22 * Rotation
        elseif camera < 3 then
            local function v23(p19) -- line: 279
                if p19:IsA("MeshPart") or p19:IsA("Decal") then
                    p19.Transparency = 0.7
                end
            end

            for v24, v25 in owl do
                local _ = v24 - 1

                if v25:IsA("MeshPart") or v25:IsA("Decal") then
                    v25.Transparency = 0.7
                end
            end

            p16.owl:SetAttribute("FirstPerson", false)
        else
            p16.owl:SetAttribute("FirstPerson", false)

            local function v26(p20) -- line: 290
                if p20:IsA("MeshPart") or p20:IsA("Decal") then
                    p20.Transparency = 0
                end

                if p20:IsA("ParticleEmitter") then
                    p20.Enabled = false
                end
            end

            for v27, v28 in owl do
                local _ = v27 - 1

                if v28:IsA("MeshPart") or v28:IsA("Decal") then
                    v28.Transparency = 0
                end

                if v28:IsA("ParticleEmitter") then
                    v28.Enabled = false
                end
            end

            if v18 then
                v18:showNametag()
            end
        end
    end)
end

function self.disableFirstPersonController(p21) -- line: 307
    local FirstPersonController = p21.FirstPersonController

    if FirstPersonController ~= nil then
        FirstPersonController:Disconnect()
    end
end

function self.getKitSkinData(_, p23) -- line: 313
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p23 then
        return nil
    end

    local v30 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p23)]

    if v30.owl then
        return v30.owl
    end
end

KnitClient.CreateController(self.new())

return nil
