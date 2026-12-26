-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BoostPotionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "BoostPotionController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4) -- line: 28
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        p4:GetAttributeChangedSignal("JumpBoost"):Connect(function() -- line: 29
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), KnitClient (copy), Players (copy)
            if p4:GetAttribute("JumpBoost") ~= nil then
                if Players.LocalPlayer == p3 then
                    local jumpMaid = p2.jumpMaid

                    if jumpMaid ~= nil then
                        jumpMaid:Destroy()
                    end

                    p2.jumpMaid = KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier({
                        jumpHeightMultiplier = p4:GetAttribute("JumpBoost")
                    })
                end
            elseif Players.LocalPlayer == p3 and p2.jumpMaid then
                p2.jumpMaid:Destroy()
                p2.jumpMaid = nil
            end
        end)
        p4:GetAttributeChangedSignal("SpeedBoost"):Connect(function() -- line: 47
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), KnitClient (copy), Players (copy)
            if p4:GetAttribute("SpeedBoost") ~= nil then
                if Players.LocalPlayer == p3 then
                    local speedMaid = p2.speedMaid

                    if speedMaid ~= nil then
                        speedMaid:Destroy()
                    end

                    p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        blockSprint = true,
                        moveSpeedMultiplier = p4:GetAttribute("SpeedBoost")
                    })
                end
            elseif Players.LocalPlayer == p3 and p2.speedMaid then
                p2.speedMaid:Destroy()
                p2.speedMaid = nil
            end
        end)
    end)
    default.Client:Get("SetPotionBoostMovementMultiplier"):Connect(function(p5) -- line: 68
        -- upvalues: p2 (copy), KnitClient (copy)
        if p5.speedMultiplier ~= nil then
            local speedMaid = p2.speedMaid

            if speedMaid ~= nil then
                speedMaid:Destroy()
            end

            p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = p5.speedMultiplier
            })
        elseif p2.speedMaid then
            p2.speedMaid:Destroy()
            p2.speedMaid = nil
        end

        if p5.jumpMultiplier ~= nil then
            local jumpMaid = p2.jumpMaid

            if jumpMaid ~= nil then
                jumpMaid:Destroy()
            end

            p2.jumpMaid = KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = p5.jumpMultiplier
            })
        elseif p2.jumpMaid then
            p2.jumpMaid:Destroy()
            p2.jumpMaid = nil
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
