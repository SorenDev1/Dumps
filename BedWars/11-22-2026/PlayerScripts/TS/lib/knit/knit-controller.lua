-- https://lua.expert

local t1 = {}

function t1.constructor(p1) -- line: 5
    p1.Name = "Controller"
end

function t1.KnitStart(_) -- line: 8
end

return {
    KnitController = t1
}
