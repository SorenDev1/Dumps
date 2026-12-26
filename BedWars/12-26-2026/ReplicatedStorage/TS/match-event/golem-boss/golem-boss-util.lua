-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TOP = 0
t1[0] = "TOP"
self.BOTTOM = 1
t1[1] = "BOTTOM"
self.LEFT = 2
t1[2] = "LEFT"
self.RIGHT = 3
t1[3] = "RIGHT"
self.TOP_RIGHT = 4
t1[4] = "TOP_RIGHT"
self.TOP_LEFT = 5
t1[5] = "TOP_LEFT"
self.BOTTOM_RIGHT = 6
t1[6] = "BOTTOM_RIGHT"
self.BOTTOM_LEFT = 7
t1[7] = "BOTTOM_LEFT"

local t4 = {
    [self.TOP] = Vector3.new(0, 0, 1),
    [self.BOTTOM] = Vector3.new(0, 0, -1),
    [self.LEFT] = Vector3.new(-1, 0, 0),
    [self.RIGHT] = Vector3.new(1, 0, 0),
    [self.TOP_RIGHT] = Vector3.new(1, 0, 1),
    [self.TOP_LEFT] = Vector3.new(-1, 0, 1),
    [self.BOTTOM_RIGHT] = Vector3.new(1, 0, -1),
    [self.BOTTOM_LEFT] = Vector3.new(-1, 0, -1)
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "GolemBossUtil"
    end
})

self2.__index = self2

function self2.new(...) -- line: 52
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 56
end

function self2.getBlocksAroundOrigin(_, p3, p4) -- line: 58
    -- upvalues: RuntimeLib (copy), v1 (copy), t4 (copy), self2 (copy)
    if p4 <= 0 then
        return nil
    end

    return RuntimeLib.Promise.new(function(p5) -- line: 63
        -- upvalues: p3 (copy), p4 (copy), v1 (copy), t4 (copy), self2 (copy)
        task.spawn(function() -- line: 64
            -- upvalues: p5 (copy), p3 (copy), p4 (copy), v1 (copy), t4 (copy), self2 (copy)
            local t8 = {}
            local t9 = {
                {
                    [p3] = true
                }
            }
            local t10 = {}

            for v5, v6 in (v1.values(t4)) do
                local _ = v5 - 1
                local v7 = p3 + v6

                t8[v7] = true
                t10[v7] = true
            end

            table.insert(t9, t10)

            local n1 = 1
            local v8 = t10
            local v9 = false

            while true do
                if v9 then
                    n1 += 1
                else
                    v9 = true
                end

                if n1 < p4 then
                    local v10 = self2:getBlockPositionsForNextLayer(v8)
                    local t11 = {}

                    for v11 in v10 do
                        if t8[v11] ~= nil then
                            t11[v11] = true
                        else
                            t8[v11] = true
                        end
                    end

                    for v12 in t11 do
                        if v10[v12] == nil then
                        end

                        v10[v12] = nil
                    end

                    table.insert(t9, v10)
                    v8 = v10
                    continue
                end

                break
            end

            p5(t9)
        end)
    end)
end

function self2.getBlockPositionsForNextLayer(_, p7) -- line: 135
    -- upvalues: v1 (copy), t4 (copy)
    local t12 = {}

    local function v13(p8) -- line: 138
        -- upvalues: t12 (copy), v1 (copy), t4 (copy)
        for v14, v15 in (v1.values(t4)) do
            local _ = v14 - 1

            t12[p8 + v15] = true
        end
    end

    for v16 in p7 do
        v13(v16, v16, p7)
    end

    return t12
end

function self2.createDummyBlockAt(_, p10, p11) -- line: 154
    -- upvalues: BlockEngine (copy), Workspace (copy)
    local v17 = BlockEngine:getHandlerRegistry():getHandler(p11):place(p10, 0)

    v17.CanCollide = false
    v17.CanQuery = false
    v17.CastShadow = false
    v17.Parent = Workspace

    return v17
end

function self2.toggleDummyBlockVisibility(_, p13, p14) -- line: 164
    local v18 = if p14 then 0 else 1

    p13.Transparency = v18
    p13.CastShadow = false

    for v19, child in (p13:GetChildren()) do
        local _ = v19 - 1

        if child:IsA("Texture") then
            child.Transparency = v18
        end
    end
end

function self2.createBlockDangerIndicatorAt(_, p16, p17) -- line: 180
    -- upvalues: BlockEngine (copy), make (copy), ReplicatedStorage (copy), Workspace (copy)
    local v20 = if p17 == nil then Vector3.new() else p17
    local clone = ReplicatedStorage.Assets.Misc.DangerBlockIndicator:Clone()
    local Descendants = clone:GetDescendants()

    local function v21(p18) -- line: 187
        if p18:IsA("BasePart") then
            p18.CanQuery = false
            p18.CastShadow = false
        end
    end

    for v22, v23 in Descendants do
        local _ = v22 - 1

        if v23:IsA("BasePart") then
            v23.CanQuery = false
            v23.CastShadow = false
        end
    end

    local v24 = BlockEngine:getWorldPosition(p16)

    clone:PivotTo(CFrame.new(v24) + v20)
    clone.Parent = Workspace:FindFirstChild("TitanDangerBlocks") or make("Folder", {
        Name = "TitanDangerBlocks",
        Parent = Workspace
    })

    return clone
end

function self2.toggleBlockDangerIndicatorVisibility(_, p20, p21) -- line: 212
    local v26 = if p21 then 0 else 1
    local v25 = if p21 then 0.85 else 1

    for v27, descendant in (p20:GetDescendants()) do
        local _ = v27 - 1

        if descendant:IsA("BasePart") and descendant.Name ~= "BaseIndicator" and descendant.Name ~= "UpperIndicator" then
            local Parent = descendant.Parent

            if Parent ~= nil then
                Parent = Parent.Name
            end

            if Parent == "BaseIndicator" then
                descendant.Transparency = v26
            end

            local Parent2 = descendant.Parent

            if Parent2 ~= nil then
                Parent2 = Parent2.Name
            end

            if Parent2 == "UpperIndicator" then
                descendant.Transparency = v25
            end
        end
    end
end

return {
    GolemBossUtil = self2
}
