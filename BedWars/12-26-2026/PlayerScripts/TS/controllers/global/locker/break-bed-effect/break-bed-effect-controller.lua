-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent, "team", "team-controller").TeamController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "BreakBedEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 21
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.breakBedEffectType = p2
    p1.Name = "BreakBedEffectController"
    p1.Client = {}
    p1.maid = Maid.new()
end

function self.KnitStart(p3) -- line: 28
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p3)
    default.Client:Get("BedBreakEffectTriggered"):Connect(function(p4) -- line: 30
        -- upvalues: p3 (copy)
        if p4.effectType ~= p3.breakBedEffectType then
            return nil
        end

        p3:onBedBreak(p4.player, p4.cframe, p4.teamId, p4.centerBedPosition)
    end)
    ClientSyncEvents.StartBedBreakEffectPreview:connect(function(p5) -- line: 36
        -- upvalues: p3 (copy)
        if p5.effectType ~= p3.breakBedEffectType then
            return nil
        end

        p5.maid = p3.maid
        p3:onBedBreak(p5.player, p5.cframe, p5.teamId, p5.centerBedPosition)
    end)
end

function self.createBedDebris(p6, p7, p8, p9) -- line: 44
    -- upvalues: BlockEngine (copy), KnitClient (copy), ItemType (copy), TeamController (copy)
    local v3 = Vector3.new(math.random(0, 0.2), 0.2, math.random(0, 0.2))
    local v4 = TeamController:getTeamById(p7:GetAttribute("TeamId"))

    if v4 ~= nil then
        v4 = v4.color
    end

    local Children = p7:GetChildren()

    local function v5(p10) -- line: 52
        -- upvalues: p6 (copy), p7 (copy), p8 (copy), p9 (copy), v3 (copy), BlockEngine (copy), KnitClient (copy), ItemType (copy)
        if not p10:IsA("MeshPart") then
            return
        end

        if p10.Name == "Legs" then
            Color3.new(0.38, 0.31, 0.21)
        else
            local _ = p10.Color
        end

        local n1 = 0
        local v6 = false

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if n1 < math.random(2, 4) then
                local v7 = KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(p10, ItemType.BED, BlockEngine:getBlockPosition(p7.Position), v3, nil, p8, p9, 6, nil, Enum.Material.SmoothPlastic, p10.Color)

                p6.maid:GiveTask(v7)
                continue
            end

            break
        end
    end

    for v8, v9 in Children do
        v5(v9, v8 - 1, Children)
    end
end

return {
    BreakBedEffectController = self
}
