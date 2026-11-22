-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ProximityTreeNode"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6, p7, p8) -- line: 14
    p1.minValue = p2
    p1.maxValue = p3
    p1.splitValue = p4
    p1.items = p5
    p1.isLeaf = p6
    p1.ltChild = p7
    p1.gtChild = p8
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ProximityTree1D"
    end
})

self2.__index = self2

function self2.new(...) -- line: 33
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p9, p10) -- line: 37
    p9.root = p10
end

function self2.from1DPositions(_, p12, p13) -- line: 40
    -- upvalues: self2 (copy)
    local v5 = self2:buildBTreeNode(p12, p13)

    assert(v5 ~= nil)

    return self2.new(v5)
end

function self2.buildBTreeNode(_, p15, p16) -- line: 46
    -- upvalues: self (copy), self2 (copy)
    if #p16 == 0 then
        return nil
    end

    local dimension = p16[1].dimension
    local v7 = true

    for v8, v9 in p16 do
        local _ = v8 - 1

        if not (math.abs(v9.dimension - dimension) <= 1) then
            v7 = false
            break
        end
    end

    if v7 then
        local v11 = dimension - p15
        local v12 = dimension + p15
        local v13 = dimension + p15 / 2

        local function v14(p17) -- line: 69
            return p17.item
        end

        local v15 = table.create(#p16)

        for v16, v17 in p16 do
            local _ = v16 - 1

            v15[v16] = v17.item
        end

        return self.new(v11, v12, v13, v15, true, nil, nil)
    end

    local function v18(p18, p19) -- line: 81
        return p18.dimension < p19.dimension
    end

    table.sort(p16, v18)

    local v20 = math.floor(#p16 / 2)
    local v21 = p16[v20 + 1]
    local t7 = {
        v21.item
    }
    local t8 = {}
    local t9 = {}
    local n1 = 0
    local v22 = false

    while true do
        if v22 then
            n1 += 1
        else
            v22 = true
        end

        if not (n1 < #p16) then
            break
        end

        if n1 < v20 then
            if math.abs(p16[n1 + 1].dimension - v21.dimension) > 1 then
                table.insert(t8, p16[n1 + 1])
            elseif v20 < n1 then
                if math.abs(p16[n1 + 1].dimension - v21.dimension) > 1 then
                    table.insert(t9, p16[n1 + 1])
                elseif n1 ~= v20 then
                    table.insert(t7, p16[n1 + 1].item)
                end
            elseif n1 ~= v20 then
                table.insert(t7, p16[n1 + 1].item)
            end
        elseif v20 < n1 then
            if math.abs(p16[n1 + 1].dimension - v21.dimension) > 1 then
                table.insert(t9, p16[n1 + 1])
            elseif n1 ~= v20 then
                table.insert(t7, p16[n1 + 1].item)
            end
        elseif n1 ~= v20 then
            table.insert(t7, p16[n1 + 1].item)
        end
    end

    local v29 = self.new(v21.dimension - p15, v21.dimension + p15, v21.dimension + p15 / 2, t7, true, nil, nil)

    if #t8 ~= 0 then
        v29.ltChild = self2:buildBTreeNode(p15, t8)

        if v29.ltChild then
            v29.isLeaf = false
            v29.splitValue = v29.ltChild.maxValue + p15 + 1
        end
    end

    if #t9 ~= 0 then
        v29.gtChild = self2:buildBTreeNode(p15, t9)

        if v29.gtChild then
            v29.isLeaf = false
            v29.splitValue = v29.gtChild.minValue - p15 - 1
        end
    end

    return v29
end

function self2.searchTree(p20, p21) -- line: 132
    local v30 = p20.root

    while not v30.isLeaf do
        if v30.minValue <= p21 and p21 <= v30.maxValue then
            return v30.items
        end

        if not (v30.ltChild and p21 < v30.splitValue) then
            if not (v30.gtChild and v30.splitValue < p21) then
                return {}
            end

            v30 = v30.gtChild
        else
            v30 = v30.ltChild
        end
    end

    if not (v30.minValue <= p21 and p21 <= v30.maxValue) then
        return {}
    end

    return v30.items
end

return {
    ProximityTreeNode = self,
    ProximityTree1D = self2
}
