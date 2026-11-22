-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").CollectionTagAdded
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "JuggernautController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggernautController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: CollectionTagAdded (copy), KnitClient2 (copy), Maid (copy), Players (copy), KnitController (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("juggernaut-crate", function(p3) -- line: 34
        -- upvalues: KnitClient2 (copy), Maid (copy), Players (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
        local v3 = Maid.new()
        local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            HoldDuration = 3,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Open",
            ObjectText = "Juggernaut Crate",
            ClickablePrompt = false,
            Parent = p3
        })

        p3.AncestryChanged:Connect(function(_, p5) -- line: 45
            -- upvalues: v3 (copy)
            if p5 == nil then
                v3:DoCleaning()
            end
        end)

        local v5 = EntityDamageEventZap.On(function(p6, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 50
            -- upvalues: v4 (copy), Players (copy)
            if p6 == Players.LocalPlayer.Character then
                v4:InputHoldEnd()
            end
        end)

        v3:GiveTask(function() -- line: 55
            -- upvalues: v5 (copy)
            v5()
        end)
        v4.PromptButtonHoldBegan:Connect(function(_) -- line: 58
            -- upvalues: v4 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v6 = Maid.new()
            local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OPEN_CRATE)

            v6:GiveTask(function() -- line: 61
                -- upvalues: v7 (copy)
                if v7 ~= nil then
                    v7:Stop()
                end

                if v7 ~= nil then
                    v7:Destroy()
                end
            end)
            v4.PromptButtonHoldEnded:Connect(function() -- line: 71
                -- upvalues: v6 (copy)
                v6:DoCleaning()
            end)
            v4.AncestryChanged:Connect(function(_, p22) -- line: 74
                -- upvalues: v6 (copy)
                if p22 == nil then
                    v6:DoCleaning()
                end
            end)
        end)
        v4.Triggered:Connect(function(_) -- line: 80
            -- upvalues: p3 (copy), default (copy)
            default.Client:Get("OpenJuggernautCrate"):SendToServer({
                blockInstance = p3
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
