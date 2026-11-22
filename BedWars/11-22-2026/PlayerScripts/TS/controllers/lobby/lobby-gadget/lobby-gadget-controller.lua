-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LobbyGadgetController"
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
    p1.Name = "LobbyGadgetController"
    p1.lockerNamespace = default.Client:GetNamespace("Locker")
    p1.refillSet = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Players (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer:GetAttribute("LobbyGadgetType") ~= nil then
        local LobbyGadgetType = LocalPlayer:GetAttribute("LobbyGadgetType")

        p2.lockerNamespace:Get("GiveLobbyGadget"):CallServer({
            lobbyGadget = LobbyGadgetType
        })
        p2:setupGadgetRefill(LocalPlayer, LobbyGadgetType)
    end

    LocalPlayer:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 41
        -- upvalues: p2 (copy), LocalPlayer (copy)
        p2:setupGadgetRefill(LocalPlayer, (LocalPlayer:GetAttribute("LobbyGadgetType")))
    end)
end

function self.setupGadgetRefill(p3, p4, p5) -- line: 46
    -- upvalues: LobbyGadgetMeta (copy)
    local t4 = {}
    local items = LobbyGadgetMeta[p5].items

    if items ~= nil then
        for v3, v4 in items do
            local _ = v3 - 1

            if v4.refillable then
                table.insert(t4, v4)
            end
        end
    end

    if #t4 ~= 0 and p3.refillSet[p5] == nil then
        p3.refillSet[p5] = true

        for v5, v6 in t4 do
            local _ = v5 - 1

            p3:refillItemLoop(p4, v6, p5)
        end
    end
end

function self.refillItemLoop(p6, p7, p8, p9) -- line: 83
    -- upvalues: InventoryUtil (copy)
    local refillCooldown = p8.refillCooldown

    if refillCooldown == nil then
        refillCooldown = 4
    end

    task.defer(function() -- line: 90
        -- upvalues: p6 (copy), p7 (copy), p8 (copy), p9 (copy), refillCooldown (ref), InventoryUtil (copy)
        while true do
            local v7 = task.wait(refillCooldown)

            if v7 ~= 0 and v7 == v7 and v7 then
                if p7:GetAttribute("LobbyGadgetType") == p9 then
                    local v8

                    for v9, v10 in InventoryUtil.getInventory(p7).items do
                        local _ = v9 - 1

                        if v10.itemType == p8.itemType == true then
                            v8 = v10
                            break
                        end

                        v8 = nil
                    end

                    local v11 = not v8

                    if not v11 then
                        local amount = v8.amount
                        local amount2 = p8.amount

                        if amount2 == nil then
                            amount2 = 1
                        end

                        v11 = amount < amount2
                    end

                    if v11 then
                        p6.lockerNamespace:Get("RefillLobbyGadgetItem"):CallServer({
                            lobbyGadgetItem = p8
                        })
                    end

                    continue
                end

                break
            end

            return
        end

        p6.refillSet[p9] = nil

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
