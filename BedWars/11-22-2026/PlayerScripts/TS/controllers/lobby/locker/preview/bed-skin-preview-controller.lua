-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local ItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").ItemSkinMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BedSkinPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedSkinPreviewController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewBedSkin(_, p4) -- line: 35
    -- upvalues: ColorUtil (copy), KnitClient (copy), Maid (copy), make (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), TeamColorHex (copy), ItemSkinMeta (copy)
    local v3 = Maid.new()

    KnitClient.Controllers.LockerPreviewController:setPreviewAngle(CFrame.Angles(0, 0.6108652381980153, 0))

    local v4 = KnitClient.Controllers.LockerPreviewController:getBedAttachment()
    local v5 = KnitClient.Controllers.LockerPreviewController:getBedCenterAttachment()
    local v6 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p4)

    if v6 then
        local clone = v6:Clone()
        local v7 = Vector3.new(0, select(2, clone:GetBoundingBox()).Y, 0)
        local v8 = make("Part", {
            Name = "BedSkinPivot",
            Anchored = true,
            Transparency = 1,
            Parent = Workspace,
            CFrame = CFrame.new(v5.WorldPosition + v7)
        })

        clone.Parent = v8
        clone:PivotTo(CFrame.new(v4.WorldPosition + v7) * CFrame.Angles(0.6981317007977318, 0, 0))
        scaleModel(clone, 1.5)
        v3:GiveTask(v8)
        v3:GiveTask(clone)

        local v9 = clone:FindFirstChild("Carpet", true)

        if v9 then
            v9:Destroy()
        end

        local defaultColor = ItemSkinMeta[p4].defaultColor
        local v10 = clone:FindFirstChildWhichIsA("SurfaceAppearance", true)

        if v10 then
            local v11 = if defaultColor == nil then TeamColorHex.red else defaultColor

            v10.Color = ColorUtil.hexColor(v11)
        end
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
