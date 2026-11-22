-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager, WatchCollectionTag = out.AnimationUtil, out.DeviceUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "AnniversaryCakeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AnniversaryCakeController"
    p1.disabled = true
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AnimationUtil (copy), DeviceUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
    if p2.disabled then
        return nil
    end

    KnitController.KnitStart(p2)

    if KnitClient.Controllers.SpectateController:isSpectating() then
        return nil
    end

    WatchCollectionTag("cake", function(p3) -- line: 42
        -- upvalues: AnimationUtil (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
        local Team = p3:GetAttribute("Team")

        task.spawn(function() -- line: 44
            -- upvalues: p3 (copy), Team (ref), AnimationUtil (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
            while Team == nil do
                task.wait(1)
                Team = p3:GetAttribute("Team")
            end

            local Team2 = Team
            local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v3 ~= nil then
                v3 = v3.id
            end

            if Team2 ~= v3 then
                return
            end

            local v4 = KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
                ActionText = "Take a slice!",
                ObjectText = "Birthday Cake",
                RequiresLineOfSight = false,
                MaxActivationDistance = 8,
                HoldDuration = 2,
                Parent = p3,
                ClickablePrompt = DeviceUtil.isMobileControls()
            })
            local v5

            v4.Triggered:Connect(function(p4) -- line: 65
                -- upvalues: p3 (copy), KnitClient (copy), default (copy)
                local v6 = KnitClient.Controllers.TeamController:getPlayerTeam(p4)

                if v6 ~= nil then
                    v6 = v6.name
                end

                default.Client:Get("PlayerEatCake"):SendToServer({
                    block = p3
                })
            end)
            v4.PromptButtonHoldBegan:Connect(function(p5) -- line: 75
                -- upvalues: v5 (ref), AnimationUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                if p5 == Players.LocalPlayer then
                    v5 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.EAT), {
                        looped = true
                    })
                    AudioManager:playAudio(GameSound.EAT_FOOD_1)
                end
            end)
            v4.PromptButtonHoldEnded:Connect(function(p6) -- line: 83
                -- upvalues: v5 (ref), Players (copy)
                if p6 ~= Players.LocalPlayer then
                    return
                end

                local v7 = v5

                if v7 ~= nil then
                    v7:Stop()
                end

                local v8 = v5

                if v8 ~= nil then
                    v8:Destroy()
                end
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
