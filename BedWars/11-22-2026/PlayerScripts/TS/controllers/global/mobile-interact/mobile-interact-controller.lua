-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InteractionCategory = RuntimeLib.import(script, script.Parent.Parent, "interaction", "interaction-registry-controller").InteractionCategory
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Ability = 1
t1[1] = "Ability"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "MobileInteractController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 29
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MobileInteractController"
end

function self2.KnitStart(p2) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self2.abilityInteract(_) -- line: 40
    -- upvalues: KnitClient2 (copy), v1 (copy), Players (copy), InteractionCategory (copy)
    local v5
    local n1 = 100
    local v6 = KnitClient2.Controllers.InteractionRegistryController:getProximityPrompts()
    local v7 = v1.entries(v6)

    local function v8(p4) -- line: 45
        -- upvalues: v5 (ref), n1 (ref), KnitClient2 (copy), Players (copy), InteractionCategory (copy)
        local v9 = p4[1]
        local v10 = p4[2]
        local v11 = KnitClient2.Controllers.InteractionRegistryController:getInteractionDefinition(v9)

        if v11 ~= nil then
            v11 = v11.category
        end

        if v11 ~= InteractionCategory.ABILITY then
            return nil
        end

        local function v12(p5) -- line: 56
            -- upvalues: v5 (ref), n1 (ref), Players (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            local Parent = p5.Parent

            if not Parent then
                return nil
            end

            local v13

            if Parent:IsA("BasePart") then
                v13 = Parent.Position
            elseif Parent:IsA("Model") then
                local PrimaryPart = Parent.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                v13 = PrimaryPart
            end

            if not Character or not v13 then
                return nil
            end

            local Magnitude = (Character - v13).Magnitude

            if p5.MaxActivationDistance < Magnitude then
                return nil
            end

            if Magnitude < n1 then
                n1 = Magnitude
                v5 = p5
            end
        end

        for v14, v15 in v10 do
            v12(v15, v14 - 1, v10)
        end
    end

    for v16, v17 in v7 do
        v8(v17, v16 - 1, v7)
    end

    if v5 ~= nil then
        v5:InputHoldBegin()
    end
end

KnitClient.CreateController(self2.new())

return {
    PromptPriorioty = self
}
