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

function self.constructor(p1, p2, p3, p4, p5, p6, p7) -- line: 16
    local v3 = if p4 == nil then 100 else p4
    local v4 = if p5 == nil then 1 else p5
    local v5 = if p6 == nil then {} else p6
    local v6 = if p7 == nil then 0 else p7

    p1.cacheFolder = p2
    p1.sanitizer = p3
    p1.totalCacheSizeLimit = v3
    p1.identifierLimit = v4
    p1.dissallowList = v5
    p1.reuseDelaySeconds = v6
    p1.instancesByIdentifier = {}
end

function self.getInstance(p8, p9) -- line: 37
    local v7 = p8.instancesByIdentifier[p9]
    local v8 = if v7 == nil then v7 else v7[1]

    if not v7 or not v8 or os.clock() - v8.cachedAt < p8.reuseDelaySeconds then
        return nil
    end

    table.remove(v7, 1)
    p8.sanitizer:sanitizeOnRetrieve(v8.instance)

    return v8.instance
end

function self.cacheOrDestroyInstance(p10, p11, p12) -- line: 53
    -- upvalues: default (copy)
    if p10.dissallowList[p12] ~= nil then
        p11:Destroy()

        return nil
    end

    if p11.Parent == p10.cacheFolder then
        default.Warn("Attempted to cache a cached instance with identifier " .. p12)
    else
        local n1 = 0

        for _ in p10.instancesByIdentifier do
            n1 += 1
        end

        if not (p10.totalCacheSizeLimit <= n1) then
            local v9 = p10.instancesByIdentifier[p12]

            if v9 == nil then
                v9 = {}
            end

            if not (#v9 >= p10.identifierLimit) then
                p11.Parent = p10.cacheFolder

                if p10.sanitizer:sanitizeOnStore(p11) then
                    table.insert(v9, {
                        instance = p11,
                        cachedAt = os.clock()
                    })
                    p10.instancesByIdentifier[p12] = v9

                    return
                end
            end
        end

        p11:Destroy()
    end

    return nil
end

return {
    InstanceCache = self
}
