-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NORMAL = 0
t1[0] = "NORMAL"
self.SLICED = 1
t1[1] = "SLICED"
self.SPIN = 2
t1[2] = "SPIN"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "BreakBedEffectUtilController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 44
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 48
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BreakBedEffectUtilController"
    p1.bedMap = {}
    p1.bedFolder = make("Folder", {
        Name = "BedModels",
        Parent = Workspace
    })
end

function self2.KnitStart(p2) -- line: 57
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self2.createBedClone(_, p4, p5, p6) -- line: 60
    -- upvalues: ColorUtil (copy), KnitClient2 (copy), ReplicatedStorage (copy), v1 (copy), TeamColorHex (copy), PlaceUtil (copy), self (copy)
    local v5 = KnitClient2.Controllers.TeamController:getTeamById(p4)

    if v5 ~= nil then
        v5 = v5.color
    end

    local v6 = if v5 == nil then p6 or Color3.fromRGB(0, 0, 0) else v5

    if PlaceUtil.isLobbyServer() and not p6 then
        v6 = ColorUtil.hexColor(TeamColorHex.red)
    end

    local clone

    if p5 == self.SLICED then
        clone = ReplicatedStorage.Assets.Misc.SlicedBed:Clone()

        local Children = clone.Pivot.Align:GetChildren()

        local function v7(p7) -- line: 79
            -- upvalues: v6 (ref), ColorUtil (copy), v1 (copy)
            if not p7:IsA("MeshPart") then
                return nil
            end

            if v1.includes(string.lower(p7.Name), "blanket") then
                p7.Color = ColorUtil.brighten(v6, 0.2)

                return nil
            end

            if v1.includes(string.lower(p7.Name), "mattress") then
                p7.Color = v6
            end
        end

        for v8, v9 in Children do
            v7(v9, v8 - 1, Children)
        end
    else
        clone = if p5 == self.SPIN then ReplicatedStorage.Assets.Misc.SpinBed:Clone() else ReplicatedStorage.Assets.Blocks.bed:Clone()
        clone.Root.Bed.Color = v6
        clone.Root.Blanket.Color = ColorUtil.brighten(v6, 0.2)
    end

    return clone
end

KnitClient.CreateController(self2.new())

return {
    BedBreakBedType = self
}
