-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GiveItemOnCooldownApp = RuntimeLib.import(script, script.Parent, "ui", "item-on-cooldown-timer").GiveItemOnCooldownApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "GiveItemOnCooldownController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "GiveItemOnCooldownController"
    p1.createItemOnCdRemote = default.Client:Get("CreateItemOnCd")
    p1.destroyItemOnCdRemote = default.Client:Get("DestroyItemOnCd")
    p1.itemMaidMap = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitClient (copy), Maid (copy), src (copy), KnitController (copy), GiveItemOnCooldownApp (copy)
    KnitController.KnitStart(p2)
    p2.createItemOnCdRemote:Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), KnitClient (copy), Maid (copy), src (copy), GiveItemOnCooldownApp (copy)
        local v3 = Maid.new()
        local v4 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(GiveItemOnCooldownApp, {
            itemType = p3.itemType,
            interval = p3.interval,
            maxAmount = p3.maxAmount
        }))

        v3:GiveTask(function() -- line: 39
            -- upvalues: v4 (copy), src (copy)
            src.unmount(v4)
        end)
        p2.itemMaidMap[p3.itemType] = v3
    end)
    p2.destroyItemOnCdRemote:Connect(function(p4) -- line: 46
        -- upvalues: p2 (copy)
        local v5 = p2.itemMaidMap[p4.itemType]

        if v5 ~= nil then
            v5:DoCleaning()
        end

        p2.itemMaidMap[p4.itemType] = nil
    end)
end

KnitClient.CreateController(self.new())

return nil
