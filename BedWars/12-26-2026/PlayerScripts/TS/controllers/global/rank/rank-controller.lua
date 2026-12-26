-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "RankController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RankController"
    p1.rankCache = {}
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.getRanks(p3, p4, p5) -- line: 28
    -- upvalues: RuntimeLib (copy), default (copy)
    local t4 = {}
    local v3

    if p5 or next(p3.rankCache) == nil then
        v3 = p4
    else
        v3 = {}

        local n1 = 0

        for v4, v5 in p4 do
            local _ = v4 - 1
            local v6 = p3.rankCache[v5]
            local v7

            if v6 == 0 then
                v7 = v5
            elseif v6 == v6 and v6 then
                table.insert(t4, {
                    userId = v5,
                    rankDivision = v6
                })
            else
                v7 = v5
            end

            if v7 ~= nil then
                n1 += 1
                v3[n1] = v7
            end
        end
    end

    local v8 = if #v3 == 0 then RuntimeLib.Promise.new(function(p6) -- line: 72
        return p6({})
    end) else default.Client:Get("FetchRanks"):CallServerAsync(v3):andThen(function(p7) -- line: 67
        return p7 or {}
    end)

    return RuntimeLib.Promise.all({
        v8,
        RuntimeLib.Promise.new(function(p8) -- line: 77
            -- upvalues: t4 (copy)
            return p8(t4)
        end)
    }):andThen(function(p9) -- line: 80
        -- upvalues: p3 (copy)
        local v9 = p9[1]
        local v10 = p9[2]

        for v11, v12 in v9 do
            local _ = v11 - 1

            p3.rankCache[v12.userId] = v12.rankDivision
        end

        local t6 = {}
        local v13 = #t6
        local v14 = #v9

        table.move(v9, 1, v14, v13 + 1, t6)

        local v15 = v13 + v14

        table.move(v10, 1, #v10, v15 + 1, t6)

        return t6
    end)
end

KnitClient.CreateController(self.new())

return nil
