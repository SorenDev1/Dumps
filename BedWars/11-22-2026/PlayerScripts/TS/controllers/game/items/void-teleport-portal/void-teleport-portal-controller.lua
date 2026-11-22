-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CollectionTagAdded, AudioManager = out.AudioCategory, out.CollectionTagAdded, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InExpo
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local Tween = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").Tween
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getMountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").getMountMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "VoidTeleportPortalController"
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
    p1.Name = "VoidTeleportPortalController"
    p1.lastTeleport = -1
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: CollectionTagAdded (copy), Players (copy), Workspace (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("void_teleport_portal", function(p3) -- line: 45
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), default (copy)
        p3.Touched:Connect(function(p4) -- line: 46
            -- upvalues: p3 (copy), p2 (copy), Players (copy), Workspace (copy), default (copy)
            if Players.LocalPlayer.Character and p4.Parent == Players.LocalPlayer.Character and p2.lastTeleport + 2 <= Workspace:GetServerTimeNow() then
                p2.lastTeleport = Workspace:GetServerTimeNow()
                default.Client:Get("StepOnVoidPortal"):SendToServer({
                    voidBlock = p3
                })
            end
        end)
    end)
    default.Client:Get("VoidPortalEffect"):Connect(function(p5) -- line: 55
        -- upvalues: p2 (copy)
        if p5.entering then
            p2:jumpInPortal(p5.player, p5.portalPosition)
        else
            p2:jumpOutPortal(p5.player, p5.targetPosition)
        end
    end)
end

function self.jumpInPortal(_, p7, p8) -- line: 63
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), InExpo (copy), scaleModel (copy), CollectionService (copy), Players (copy), Workspace (copy), Tween (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), getMountMeta (copy), GameSound (copy)
    if p7 == Players.LocalPlayer then
        AudioManager:playAudio(GameSound.VOID_PORTAL_ENTER, {
            category = AudioCategory.EFFECTS
        })
    end

    local Character = p7.Character
    local v3 = EntityUtil:getEntity(p7)

    if not (Character and v3) then
        return nil
    end

    p8 = p8 or Character.PrimaryPart.Position - Vector3.new(0, 2, 0)
    Character.Archivable = true

    local clone = Character:Clone()

    Character:SetAttribute("Transparency", 1)
    clone:SetAttribute("FirstPersonVisible", false)
    CollectionService:AddTag(clone, "FirstPersonHidden")
    v3:hideNametag()
    clone:PivotTo(Character.PrimaryPart.CFrame)
    clone.Parent = Workspace

    local v5 = KnitClient.Controllers.MountController:getMountTypeFromPlayer(p7)

    if v5 then
        local v6 = clone:WaitForChild(v5, 0.5)
        local fall = getMountMeta(v5).animations.fall
        local v7 = if fall == 0 then fall elseif fall == fall then fall and v6 else fall

        if v7 ~= 0 and v7 == v7 and v7 then
            KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v6, fall)
        end
    else
        GameAnimationUtil:playAnimation(clone, AnimationType.GRAVEYARD_JUMP)
    end

    Tween(1, InExpo, function(p9) -- line: 101
        -- upvalues: clone (copy), scaleModel (copy)
        scaleModel(clone, 1 - p9)
    end)
    Tween(1, InExpo, function(p10) -- line: 104
        -- upvalues: clone (copy)
        clone:PivotTo(p10)
    end, clone.PrimaryPart.CFrame, CFrame.new(p8))
    task.delay(1, function() -- line: 107
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.jumpOutPortal(_, p12, p13) -- line: 111
    -- upvalues: AudioManager (copy), KnitClient (copy), KnitClient2 (copy), InExpo (copy), Players (copy), Workspace (copy), Tween (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), getMountMeta (copy), GameSound (copy)
    if p12 == Players.LocalPlayer then
        AudioManager:playAudio(GameSound.VOID_PORTAL_EXIT)
    end

    local Character = p12.Character

    if not Character then
        return nil
    end

    Character.Archivable = true

    local clone = Character:Clone()

    clone:PivotTo(p13)
    clone:SetAttribute("Transparency", 0.25)

    local Descendants = clone:GetDescendants()

    local function v8(p14) -- line: 124
        if p14:IsA("MeshPart") then
            p14.Transparency = 0
            p14.CanCollide = false
        end

        if p14:IsA("Part") then
            p14.Transparency = 1
            p14.CanCollide = false
        end
    end

    for v9, v10 in Descendants do
        local _ = v9 - 1

        if v10:IsA("MeshPart") then
            v10.Transparency = 0
            v10.CanCollide = false
        end

        if v10:IsA("Part") then
            v10.Transparency = 1
            v10.CanCollide = false
        end
    end

    clone.Parent = Workspace
    clone.PrimaryPart.Transparency = 1

    local v11 = KnitClient.Controllers.MountController:getMountTypeFromPlayer(p12)

    if v11 then
        local v12 = clone:WaitForChild(v11, 0.5)
        local jump = getMountMeta(v11).animations.jump
        local v13 = if jump == 0 then jump elseif jump == jump then jump and v12 else jump

        if v13 ~= 0 and v13 == v13 and v13 then
            KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v12, jump)
        end
    else
        GameAnimationUtil:playAnimation(clone, AnimationType.SKELETON_SPAWN)
    end

    Tween(1, InExpo, function(p15) -- line: 153
        -- upvalues: clone (copy)
        clone:PivotTo(p15)
    end, clone.PrimaryPart.CFrame, Character.PrimaryPart.CFrame)
    task.delay(1, function() -- line: 156
        -- upvalues: p12 (copy), Character (copy), clone (copy), EntityUtil (copy)
        clone:Destroy()
        Character:SetAttribute("Transparency", 0)
        EntityUtil:getEntity(p12):showNametag()
    end)
end

KnitClient.CreateController(self.new())

return nil
