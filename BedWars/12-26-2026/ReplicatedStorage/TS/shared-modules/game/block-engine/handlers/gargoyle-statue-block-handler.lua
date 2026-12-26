-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local snapBlockRotation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").snapBlockRotation
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    [ItemType.BIG_GARGOYLE_STATUE] = true,
    [ItemType.GARGOYLE_STATUE_FIGHTER] = true,
    [ItemType.GARGOYLE_STATUE_BREAKER] = true
}

local function rotateOffset(p1, p2) -- line: 16
    local v1 = CFrame.Angles(0, math.rad(p2), 0) * p1

    return (Vector3.new(math.round(v1.X), math.round(v1.Y), (math.round(v1.Z))))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "GargoyleStatueBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4, p5, p6, p7) -- line: 46
    -- upvalues: PrefabBlockHandler (copy), self (copy)
    PrefabBlockHandler.constructor(p3, p4, p5, p6, p7)
    p3.localOffsets = self:readFootprint(p7)
end

function self.isMultiSpaceStatue(_, p9) -- line: 50
    -- upvalues: t1 (copy)
    return t1[p9] ~= nil
end

function self.readFootprint(_, p11) -- line: 54
    -- upvalues: BLOCK_SIZE (copy)
    local t5 = {
        p11
    }

    for _, descendant in p11:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(t5, descendant)
        end
    end

    local v7 = Vector3.new(1e999, 1e999, 1e999)
    local v8 = Vector3.new((-1e999), (-1e999), (-1e999))

    for _, v9 in t5 do
        local v10 = p11.CFrame:ToObjectSpace(v9.CFrame)
        local v11 = v9.Size / 2
        local v12 = v7
        local v13 = v8

        for _, v14 in { -1, 1 } do
            local v15 = v12
            local v16 = v13

            for _, v17 in { -1, 1 } do
                for _, v20 in { -1, 1 } do
                    local v24 = v10 * Vector3.new(v11.X * v14, v11.Y * v17, v11.Z * v20)

                    v15 = v15:Min(v24)
                    v16 = v16:Max(v24)
                end

                v13 = v16
                v12 = v15
            end

            v8 = v13
            v7 = v12
        end
    end

    local function v25(p12) -- line: 80
        -- upvalues: BLOCK_SIZE (copy)
        return (math.round((p12 + BLOCK_SIZE / 2) / BLOCK_SIZE + 0.05))
    end

    local function v27(p13, p14) -- line: 83
        -- upvalues: BLOCK_SIZE (copy)
        return (math.max(p14, (math.round((p13 - BLOCK_SIZE / 2) / BLOCK_SIZE - 0.05))))
    end

    local v36 = Vector3.new(math.round((v7.X + BLOCK_SIZE / 2) / BLOCK_SIZE + 0.05), math.round((v7.Y + BLOCK_SIZE / 2) / BLOCK_SIZE + 0.05), (math.round((v7.Z + BLOCK_SIZE / 2) / BLOCK_SIZE + 0.05)))
    local X = v8.X
    local v39 = math.max(v36.X, (math.round((X - BLOCK_SIZE / 2) / BLOCK_SIZE - 0.05)))
    local Y = v8.Y
    local v42 = math.max(v36.Y, (math.round((Y - BLOCK_SIZE / 2) / BLOCK_SIZE - 0.05)))
    local Z = v8.Z
    local v46 = Vector3.new(v39, v42, (math.max(v36.Z, (math.round((Z - BLOCK_SIZE / 2) / BLOCK_SIZE - 0.05)))))
    local t6 = {}
    local v47 = false
    local v48 = v36.X

    while true do
        if v47 then
            v48 += 1
        else
            v47 = true
        end

        if v48 <= v46.X then
            local v49 = v36.Y
            local v50 = false

            while true do
                if v50 then
                    v49 += 1
                else
                    v50 = true
                end

                if v49 <= v46.Y then
                    local v51 = v36.Z
                    local v52 = false

                    while true do
                        if v52 then
                            v51 += 1
                        else
                            v52 = true
                        end

                        if v51 <= v46.Z then
                            table.insert(t6, (Vector3.new(v48, v49, v51)))
                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t6
end

function self.getFootprint(p15, p16, p17) -- line: 135
    -- upvalues: snapBlockRotation (copy)
    local v54 = snapBlockRotation(p17)
    local localOffsets = p15.localOffsets
    local v56 = table.create(#localOffsets)

    for v57, v58 in localOffsets do
        local _ = v57 - 1
        local v59 = CFrame.Angles(0, math.rad(v54), 0) * v58

        v56[v57] = p16 + Vector3.new(math.round(v59.X), math.round(v59.Y), (math.round(v59.Z)))
    end

    return v56
end

function self.getContainedPositions(p18, p19) -- line: 151
    -- upvalues: BlockEngine (copy)
    if not p19 then
        return {}
    end

    local v64 = math.deg((select(2, p19.CFrame:ToOrientation())))

    return p18:getFootprint(BlockEngine:getBlockPosition(p19.Position), v64)
end

function self.getPlacementPositions(p20, p21, _) -- line: 158
    local localOffsets = p20.localOffsets

    local function v65(p23) -- line: 164
        if p23.X == 0 then
            return p23.Z == 0
        end

        return false
    end

    local t7 = {}
    local n1 = 0

    for v66, v67 in localOffsets do
        local _ = v66 - 1

        if (v67.X == 0 and v67.Z == 0) == true then
            n1 += 1
            t7[n1] = v67
        end
    end

    local v69 = table.create(#t7)

    for v70, v71 in t7 do
        local _ = v70 - 1

        v69[v70] = p21 + v71
    end

    return v69
end

return {
    GargoyleStatueBlockHandler = self
}
