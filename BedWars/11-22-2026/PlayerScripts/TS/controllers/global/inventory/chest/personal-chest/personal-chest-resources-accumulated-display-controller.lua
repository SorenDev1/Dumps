-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local WatchCollectionTag, WatchPlayerCharacter = out.WatchCollectionTag, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ResourcesAccumulatedBillboard = RuntimeLib.import(script, script.Parent, "ui", "resources-accumulated-billboard").ResourcesAccumulatedBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "PersonalChestResourcesAccumulatedDisplayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PersonalChestResourcesAccumulatedDisplayController"
    p1.chestBillboardMap = {}
    p1.updateResourceCountsSignal = signal.new()
    p1.enableBillboardSignal = signal.new()
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchCollectionTag (copy), WatchPlayerCharacter (copy), src (copy), KnitController (copy), ItemType (copy), Players (copy), default (copy), ResourcesAccumulatedBillboard (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("GetAccumulatedResourcesFromPersonalChest"):Connect(function(p3) -- line: 37
        -- upvalues: p2 (copy)
        p2.updateResourceCountsSignal:Fire(p3.items)
        p2.enableBillboardSignal:Fire(true)
    end)
    WatchCollectionTag("chest", function(p4) -- line: 41
        -- upvalues: p2 (copy), src (copy), ItemType (copy), ResourcesAccumulatedBillboard (copy)
        if p4.Name ~= ItemType.PERSONAL_CHEST and p4.Name ~= ItemType.OG_PERSONAL_CHEST then
            return nil
        end

        if p2.chestBillboardMap[p4] == nil then
            p2.chestBillboardMap[p4] = src.mount(src.createElement(ResourcesAccumulatedBillboard, {
                chest = p4,
                updateResourceCountsSignal = p2.updateResourceCountsSignal,
                enableBillboardSignal = p2.enableBillboardSignal
            }), p4)
        end
    end)
    WatchPlayerCharacter(Players.LocalPlayer, function(p5, p6) -- line: 58
        -- upvalues: p2 (copy), Players (copy), default (copy)
        local v3 = p5:WaitForChild("ObservedChestFolder", 3)

        if not v3 then
            return nil
        end

        p6:GiveTask(v3.Changed:Connect(function(p7) -- line: 64
            -- upvalues: p2 (copy), Players (copy), default (copy)
            if not p7 or p7:GetAttribute("PersonalChest") ~= Players.LocalPlayer.UserId then
                return nil
            end

            p2.enableBillboardSignal:Fire(false)
            default.Client:Get("ClearAccumulatedResourcesFromPersonalChest"):SendToServer()
        end))
    end)
end

KnitClient.CreateController(self.new())

return nil
