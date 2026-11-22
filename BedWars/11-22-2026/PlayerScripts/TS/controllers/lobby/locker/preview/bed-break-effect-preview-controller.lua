-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BedBreakEffectPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedBreakEffectPreviewController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewBedBreakEffect(_, p4) -- line: 30
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), BedBreakEffectMeta (copy)
    local v3 = Maid.new()
    local v4 = BedBreakEffectMeta[p4]

    KnitClient.Controllers.LockerPreviewController:setPreviewAngle(CFrame.Angles(-0.3490658503988659, 0.6108652381980153, 0))

    local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
    local preview = v4.preview

    if preview ~= nil then
        preview = preview.offset
    end

    if preview == nil then
        preview = Vector3.new(0, 0, 0)
    end

    LockerPreviewController:setPreviewOffset(preview)

    local v5 = KnitClient.Controllers.LockerPreviewController:getBedAttachment()
    local v6 = KnitClient.Controllers.LockerPreviewController:getBedCenterAttachment()
    local v7 = ClientSyncEvents.StartBedBreakEffectPreview:fire(p4, Players.LocalPlayer, CFrame.new(v5.WorldPosition), "0", v6.WorldPosition)

    if v7.maid then
        v3:GiveTask(v7.maid)
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
