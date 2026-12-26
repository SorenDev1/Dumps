-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "GiantNeedleController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GiantNeedleController"
    p1.maid = Maid.new()
    p1.recycledHighlight = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.onEnable(p3, _, _) -- line: 32
    -- upvalues: KnitClient (copy), make (copy), Players (copy)
    local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)
    local v4 = KnitClient.Controllers.TeamController:getTeams()
    local t4 = {}
    local n1 = 0

    for v5, v6 in v4 do
        local _ = v5 - 1

        if v6.id ~= (if v3 == nil then v3 else v3.id) == true then
            n1 += 1
            t4[n1] = v6
        end
    end

    local function v7(p6) -- line: 53
        -- upvalues: p3 (copy), KnitClient (copy), make (copy)
        local v8 = KnitClient.Controllers.BedwarsController:getTeamBed(p6.id)

        if not v8 then
            return
        end

        local Children = v8:GetChildren()

        local function v9(p7) -- line: 57
            return p7:IsA("MeshPart")
        end

        local t5 = {}
        local n2 = 0

        for v10, v11 in Children do
            local _ = v10 - 1

            if v11:IsA("MeshPart") == true then
                n2 += 1
                t5[n2] = v11
            end
        end

        local function v12(p8) -- line: 70
            -- upvalues: p3 (copy), make (copy)
            local recycledHighlight = p3.recycledHighlight
            local v13 = #recycledHighlight
            local v14 = recycledHighlight[v13]

            recycledHighlight[v13] = nil

            if not v14 then
                v14 = make("Highlight", {
                    Name = "BedHighlight",
                    FillTransparency = 1,
                    OutlineTransparency = 0,
                    OutlineColor = Color3.fromRGB(0, 237, 255),
                    DepthMode = Enum.HighlightDepthMode.Occluded
                })
            end

            v14.Parent = p8
            p3.maid:GiveTask(function() -- line: 88
                -- upvalues: v14 (ref), p3 (copy)
                local v15 = v14

                if v15 ~= nil then
                    v15 = v15.Parent
                end

                if not v15 then
                    return
                end

                local v16 = v14

                v16.Parent = nil
                table.insert(p3.recycledHighlight, v16)
            end)
        end

        for v17, v18 in t5 do
            v12(v18, v17 - 1, t5)
        end
    end

    for v19, v20 in t4 do
        v7(v20, v19 - 1, t4)
    end
end

function self.onDisable(p9) -- line: 110
    p9.maid:DoCleaning()
end

function self.isRelevantItem(_, p11) -- line: 113
    -- upvalues: ItemType (copy)
    return p11.itemType == ItemType.GIANT_NEEDLE
end

KnitClient.CreateController(self.new())

return nil
