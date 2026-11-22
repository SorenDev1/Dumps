-- https://lua.expert

local default = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "InstanceCache"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 16
    local v3 = if p4 == nil then 100 else p4
    local v4 = if p5 == nil then 1 else p5
    local v5 = if p6 == nil then {} else p6

    p1.cacheFolder = p2
    p1.sanitizer = p3
    p1.totalCacheSizeLimit = v3
    p1.identifierLimit = v4
    p1.dissallowList = v5
    p1.instancesByIdentifier = {}
end

function self.getInstance(p7, p8) -- line: 33
    local v6 = p7.instancesByIdentifier[p8]

    if v6 ~= nil then
        local v7 = #v6
        local v8 = v6[v7]

        v6[v7] = nil
        v6 = v8
    end

    if v6 then
        p7.sanitizer:sanitizeOnRetrieve(v6)
    end

    return v6
end

function self.cacheOrDestroyInstance(p9, p10, p11) -- line: 51
    -- upvalues: default (copy)
    if p9.dissallowList[p11] ~= nil then
        p10:Destroy()

        return nil
    end

    if p10.Parent == p9.cacheFolder then
        default.Warn("Attempted to cache a cached instance with identifier " .. p11)
    else
        local n1 = 0

        for _ in p9.instancesByIdentifier do
            n1 += 1
        end

        if not (p9.totalCacheSizeLimit <= n1) then
            local v9 = p9.instancesByIdentifier[p11]

            if v9 == nil then
                v9 = {}
            end

            if not (#v9 >= p9.identifierLimit) then
                p10.Parent = p9.cacheFolder

                if p9.sanitizer:sanitizeOnStore(p10) then
                    table.insert(v9, p10)
                    p9.instancesByIdentifier[p11] = v9

                    return
                end
            end
        end

        p10:Destroy()
    end

    return nil
end

return {
    InstanceCache = self
}
