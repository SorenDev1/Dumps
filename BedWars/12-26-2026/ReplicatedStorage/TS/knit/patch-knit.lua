-- https://lua.expert

local function metatablePatcher(p1) -- line: 1
    return function(p2) -- line: 2
        -- upvalues: p1 (copy)
        local mt = getmetatable(p2)

        return (setmetatable(p1(p2), mt))
    end
end

return {
    patchKnitClient = function(p3) -- patchKnitClient | line: 9
        local CreateController = p3.CreateController

        p3.CreateController = function(p4) -- line: 2
            -- upvalues: CreateController (copy)
            local mt = getmetatable(p4)

            return (setmetatable(CreateController(p4), mt))
        end
    end,
    patchKnitServer = function(p5) -- patchKnitServer | line: 13
        local CreateService = p5.CreateService

        p5.CreateService = function(p6) -- line: 2
            -- upvalues: CreateService (copy)
            local mt = getmetatable(p6)

            return (setmetatable(CreateService(p6), mt))
        end
    end
}
