-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BeeHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "BeeHandController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.toggleAllBeehivePrompts(p3, p4) -- line: 34
    -- upvalues: CollectionService (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    for _, v3 in CollectionService:GetTagged("beehive") do
        if v3:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId then
            local ProximityPrompt = v3:FindFirstChildOfClass("ProximityPrompt")

            if ProximityPrompt then
                ProximityPrompt.Enabled = p4
                p3.maid:GiveTask(ProximityPrompt.TriggerEnded:Connect(function(p5) -- line: 42
                    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
                    if p5 == Players.LocalPlayer then
                        GameAnimationUtil:playAnimation(p5, AnimationType.PUNCH)
                    end
                end))
            end
        end
    end
end

function self.onEnable(p6, _) -- line: 51
    p6:toggleAllBeehivePrompts(true)
end

function self.onDisable(p8) -- line: 54
    p8.maid:DoCleaning()
    p8:toggleAllBeehivePrompts(false)
end

function self.isRelevantItem(_, p10) -- line: 58
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.BEE
end

KnitClient.CreateController(self.new())

return nil
