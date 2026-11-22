-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "LuxuryChairEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LuxuryChairEmoteController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), InventoryUtil (copy), ItemUtil (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local LUXURY_CHAIR = EmoteType.LUXURY_CHAIR
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 42
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 48
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 52
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 55
        -- upvalues: KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), InventoryUtil (copy), ItemUtil (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.LuxuryChair:Clone()

        clone:PivotTo(p6.LowerTorso.CFrame)
        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 61
            if p9:IsA("BasePart") then
                p9.Anchored = true
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") then
                v7.Anchored = true
            end
        end

        KnitClient2.Controllers.ViewmodelController:setHeldItem(nil)

        local clone2 = ReplicatedStorage.Assets.Misc.TeaMug:Clone()

        clone2.Parent = p6

        local clone3 = ReplicatedStorage.Assets.Misc.MageSpellbook:Clone()

        clone3.Parent = p6
        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(function() -- line: 76
            -- upvalues: p5 (copy), clone (copy), clone2 (copy), clone3 (copy), KnitClient2 (copy), Players (copy), InventoryUtil (copy), ItemUtil (copy)
            clone:Destroy()
            clone2:Destroy()
            clone3:Destroy()

            local PlayerByUserId = Players:GetPlayerByUserId(p5)

            if PlayerByUserId ~= Players.LocalPlayer then
                return
            end

            local v8 = InventoryUtil.getHandItem(PlayerByUserId)

            if v8 ~= nil then
                v8 = v8.itemType
            end

            if not v8 then
                return nil
            end

            local v9 = ItemUtil.createItemInstance(v8)

            KnitClient2.Controllers.ViewmodelController:setHeldItem(v9)
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 96
    end

    EmoteHandlerController:registerHandler(LUXURY_CHAIR, self)
end

KnitClient.CreateController(self.new())

return nil
