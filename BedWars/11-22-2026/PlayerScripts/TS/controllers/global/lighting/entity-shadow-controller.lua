-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local WatchCharacter, WatchCollectionTag = out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "EntityShadowController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "EntityShadowController"
    p1.watchedRoots = {}
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: WatchCharacter (copy), WatchCollectionTag (copy)
    WatchCharacter(function(_, p4) -- line: 28
        -- upvalues: p2 (copy)
        return p2:watchRoot(p4)
    end)
    WatchCollectionTag("entity", function(p5) -- line: 31
        -- upvalues: p2 (copy)
        return p2:watchRoot(p5)
    end)
    WatchCollectionTag("ClientStatefulEntity", function(p6) -- line: 34
        -- upvalues: p2 (copy)
        return p2:watchRoot(p6)
    end)
    WatchCollectionTag("BedwarsItemShop", function(p7) -- line: 37
        -- upvalues: p2 (copy)
        return p2:watchRoot(p7)
    end)
    WatchCollectionTag("TeamUpgradeShopkeeper", function(p8) -- line: 40
        -- upvalues: p2 (copy)
        return p2:watchRoot(p8)
    end)
end

function self.watchRoot(p9, p10) -- line: 44
    if p9.watchedRoots[p10] ~= nil then
        return nil
    end

    p9.watchedRoots[p10] = true

    local connection = p10.DescendantAdded:Connect(function(p11) -- line: 53
        -- upvalues: p9 (copy)
        p9:disableShadow(p11)
    end)
    local connection2

    connection2 = p10.Destroying:Connect(function() -- line: 57
        -- upvalues: p9 (copy), p10 (copy), connection (copy), connection2 (ref)
        connection:Disconnect()
        connection2:Disconnect()
        p9.watchedRoots[p10] = nil
    end)
    p9:disableShadow(p10)

    for v3, descendant in (p10:GetDescendants()) do
        local _ = v3 - 1

        p9:disableShadow(descendant)
    end
end

function self.disableShadow(_, p13) -- line: 73
    if p13:IsA("BasePart") then
        p13.CastShadow = false
    end
end

KnitClient.CreateController(self.new())

return nil
