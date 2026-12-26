-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ChimneyBillboardUi = RuntimeLib.import(script, script.Parent, "chimney-billboard-ui").ChimneyBillboardUi
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ChimneyBillboardController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ChimneyBillboardController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), make (copy), Players (copy), KnitController (copy), CollectionTagAdded (copy), BedwarsKit (copy), ChimneyBillboardUi (copy), src (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("SantaChimney", function(p3) -- line: 31
        -- upvalues: KnitClient (copy), make (copy), Players (copy), BedwarsKit (copy), ChimneyBillboardUi (copy), src (copy)
        local ClaimPresent = p3:GetAttribute("ClaimPresent")
        local v3 = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            Anchored = true,
            Size = Vector3.new(1, 1, 1),
            Position = p3.Position + Vector3.new(0, 5, 0),
            Parent = p3
        })
        local v4 = KnitClient.Controllers.KitController:getActiveKits(Players.LocalPlayer)
        local SANTA = BedwarsKit.SANTA
        local t5 = {
            MaxDistance = table.find(v4, SANTA) == nil and 20 or 80,
            AlwaysOnTop = true,
            Size = UDim2.fromOffset(100, 50),
            DistanceLowerLimit = 25,
            DistanceUpperLimit = 25
        }
        local t6 = {}
        local v5 = #t6
        local t7 = {
            claimPresent = ClaimPresent,
            chimneyBlock = p3
        }
        local v6 = KnitClient.Controllers.KitController:getActiveKits(Players.LocalPlayer)
        local SANTA2 = BedwarsKit.SANTA

        t7.isLocalSantaPlayer = table.find(v6, SANTA2) ~= nil
        t6[v5 + 1] = src.createElement(ChimneyBillboardUi, t7)
        src.mount(src.createElement("BillboardGui", t5, t6), v3)
    end)
end

KnitClient.CreateController(self.new())

return nil
