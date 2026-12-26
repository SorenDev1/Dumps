-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SpeedPieController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpeedPieController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), KnitController (copy), ClientStore (copy), BalanceFile (copy), QueueType (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4) -- line: 30
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), ClientStore (copy), BalanceFile (copy), QueueType (copy)
        local function v3() -- line: 31
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), KnitClient (copy), Players (copy), ClientStore (copy), BalanceFile (copy), QueueType (copy)
            if p4:GetAttribute("SpeedPieBuff") == true then
                if p3 == Players.LocalPlayer then
                    p2.pieSprintModifier = {
                        blockSprint = false,
                        moveSpeedMultiplier = if ClientStore:getState().Game.queueType == QueueType.SURVIVAL then 1.15 else BalanceFile.BakerKit.SPEED_PIE_MULTIPLIER
                    }
                    KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(p2.pieSprintModifier)
                end
            else
                p2:disableSpeedBuff(p4)

                if p3 == Players.LocalPlayer and p2.pieSprintModifier then
                    KnitClient.Controllers.SprintController:getMovementStatusModifier():removeModifier(p2.pieSprintModifier)
                    p2.pieSprintModifier = nil
                end
            end
        end

        p4:GetAttributeChangedSignal("SpeedPieBuff"):Connect(function() -- line: 50
            -- upvalues: v3 (copy)
            v3()
        end)
        v3()
    end)
end

function self.disableSpeedBuff(_, p6) -- line: 56
    local LeftFoot = p6:FindFirstChild("LeftFoot")

    if LeftFoot ~= nil then
        local SpeedPieBuffEmitter = LeftFoot:FindFirstChild("SpeedPieBuffEmitter")

        if SpeedPieBuffEmitter ~= nil then
            SpeedPieBuffEmitter:Destroy()
        end
    end

    local RightFoot = p6:FindFirstChild("RightFoot")

    if RightFoot ~= nil then
        local SpeedPieBuffEmitter = RightFoot:FindFirstChild("SpeedPieBuffEmitter")

        if SpeedPieBuffEmitter ~= nil then
            SpeedPieBuffEmitter:Destroy()
        end
    end
end

KnitClient.CreateController(self.new())

return nil
