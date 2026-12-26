-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "KillEffectPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KillEffectPreviewController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewKillEffect(_, p4) -- line: 34
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KillEffectMeta (copy)
    local v3 = Maid.new()
    local v4 = KillEffectMeta[p4]
    local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
    local preview = v4.preview

    if preview ~= nil then
        preview = preview.customAngle
    end

    if preview == nil then
        preview = CFrame.Angles(0, 3.7524578917878086, 0)
    end

    LockerPreviewController:setPreviewAngle(preview)

    local LockerPreviewController2 = KnitClient.Controllers.LockerPreviewController
    local preview2 = v4.preview

    if preview2 ~= nil then
        preview2 = preview2.offset
    end

    if preview2 == nil then
        preview2 = Vector3.new(0, 0, 0)
    end

    LockerPreviewController2:setPreviewOffset(preview2)

    local preview3 = v4.preview

    if preview3 ~= nil then
        preview3 = preview3.floorVisible
    end

    if preview3 then
        KnitClient.Controllers.LockerPreviewController:setFloorVisible(true)
    else
        KnitClient.Controllers.LockerPreviewController:setFloorVisible(false)
    end

    local clone = ReplicatedStorage.Assets.Misc.Dummy:Clone()

    clone.Name = "PreviewDummy"
    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
    v3:GiveTask(clone)

    if p4 then
        v3:GiveTask(KnitClient2.Controllers.KillEffectController:getKillEffects()[p4].new(Players.LocalPlayer):onKill(Players.LocalPlayer, clone, clone:GetPivot()))
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
