-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "BedTeamUpgradeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "BedTeamUpgradeController"
    p1.requestPurchaseBedTeamUpgradeRemote = default.Client:Get("RequestPurchaseBedTeamUpgrade")
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient2 (copy), Players (copy), KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("BedTeamUpgradeChanged", function(p3, p4) -- line: 31
        -- upvalues: KnitClient2 (copy), Players (copy), ClientStore (copy)
        local v3 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.id
        end

        if p3 == v3 then
            ClientStore:dispatch({
                type = "SetMyBedTeamUpgrades",
                myBedTeamUpgrades = p4
            })
        end

        ClientStore:dispatch({
            type = "BedwarsSetBedTeamUpgrades",
            teamId = p3,
            bedTeamUpgrades = p4
        })
    end)
end

function self.requestPurchaseBedTeamUpgrade(p5, p6) -- line: 53
    local v4 = p5.requestPurchaseBedTeamUpgradeRemote:CallServer(p6)

    if v4 == nil then
        v4 = false
    end

    return v4
end

KnitClient.CreateController(self.new())

return nil
