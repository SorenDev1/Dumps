-- https://lua.expert

local function internalAssert(p1, p2) -- line: 1
    if not p1 then
        error(p2 .. " (This is probably a bug in Roact!)", 3)
    end
end

return internalAssert
