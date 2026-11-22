-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockHealthbar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "break", "block-healthbar").BlockHealthbar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BlockHealthbarController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: BlockHealthbar (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "BlockHealthbarController"
    p1.blockHealthbar = BlockHealthbar.new()
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: BlockEngine (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("BlockHealthbarUpdate"):Connect(function(p3) -- line: 29
        -- upvalues: p2 (copy), BlockEngine (copy)
        local v3 = BlockEngine:getStore():getBlockAt(p3.blockPosition)

        if not v3 then
            return nil
        end

        p2.blockHealthbar:show({
            blockPosition = p3.blockPosition,
            blockInstance = v3,
            preHitHealth = p3.preHitHealth,
            newHealth = p3.newHealth,
            maxHealth = p3.maxHealth
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
