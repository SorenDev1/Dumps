-- https://lua.expert

local None = require(script.Parent.None)

local function assign(p1, ...) -- line: 9
    -- upvalues: None (copy)
    for i = 1, select("#", ...) do
        local v1 = select(i, ...)

        if v1 ~= nil then
            for v2, v3 in pairs(v1) do
                if v3 == None then
                    p1[v2] = nil
                else
                    p1[v2] = v3
                end
            end
        end
    end

    return p1
end

return assign
