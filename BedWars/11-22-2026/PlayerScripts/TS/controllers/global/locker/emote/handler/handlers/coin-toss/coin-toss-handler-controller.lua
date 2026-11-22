-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-utils").EmoteUtils
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local CoinTossResult = RuntimeLib.import(script, script.Parent, "coin-toss-result").CoinTossResult

ConstantManager.registerConstants(script, {
    PlayerAnimStartTime = 0.5
})

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "CoinTossHandlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CoinTossHandlerController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: default (copy), KnitClient (copy), KnitClient2 (copy), make (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), EmoteType (copy), EmoteUtils (copy), default2 (copy), EmoteHandler (copy), CoinTossResult (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("CoinTossEmotePlayed", function(p3) -- line: 42
        -- upvalues: default (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), EmoteType (copy), CoinTossResult (copy)
        local sourcePlayer = p3.sourcePlayer
        local Character = p3.sourcePlayer.Character

        if not Character then
            return nil
        end

        task.delay(1.3, function() -- line: 48
            -- upvalues: p3 (copy), sourcePlayer (copy), Character (copy), default (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), EmoteType (copy), CoinTossResult (copy)
            if KnitClient.Controllers.EmoteController:getPlayingEmote(sourcePlayer) ~= EmoteType.COIN_TOSS then
                return nil
            end

            local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v3 then
                KnitClient2.Controllers.CoinTossHandlerController.guiTree = src2.mount(src2.createElement(CoinTossResult, {
                    Character = Character,
                    ResultImage = p3.result
                }), v3)

                return
            end

            default.Warn("[CoinTossHandlerController] Missing local PlayerGui for result display")

            return nil
        end)
    end)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local COIN_TOSS = EmoteType.COIN_TOSS
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 70
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 76
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p4, ...) -- line: 80
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p4, ...)
    end

    function self.onEnable(p5, p6, p7, _, p9) -- line: 83
        -- upvalues: default (copy), KnitClient2 (copy), make (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), EmoteType (copy), EmoteUtils (copy), CoinTossResult (copy)
        if not p7.PrimaryPart then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.Coin:Clone()

        clone.Parent = p7
        clone:PivotTo(p7.RightHand.CFrame)
        p5:setupInstance(clone)
        clone.CanCollide = false
        p9:GiveTask(clone)
        p9:GiveTask((make("Motor6D", {
            Parent = clone,
            Part0 = p7.RightHand,
            Part1 = clone
        })))

        if p5:isPreview(p6) then
            p9:GiveTask(task.delay(1.3, function() -- line: 100
                -- upvalues: p7 (copy), p9 (copy), default (copy), KnitClient2 (copy), src2 (copy), Players (copy), EmoteType (copy), EmoteUtils (copy), CoinTossResult (copy)
                local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if not v6 then
                    default.Warn("[CoinTossHandlerController] Missing local PlayerGui for preview result")

                    return nil
                end

                local t7 = {
                    Character = p7
                }
                local v7 = EmoteUtils.getIconResult(EmoteType.COIN_TOSS)

                t7.ResultImage = if v7 == nil then "" else v7
                KnitClient2.Controllers.CoinTossHandlerController.guiTree = src2.mount(src2.createElement(CoinTossResult, t7), v6)
                p9:GiveTask(function() -- line: 116
                    -- upvalues: KnitClient2 (copy), src2 (copy)
                    if KnitClient2.Controllers.CoinTossHandlerController.guiTree then
                        src2.unmount(KnitClient2.Controllers.CoinTossHandlerController.guiTree)
                    end
                end)
            end))
        end
    end

    function self.onDisable(_, _, _, _) -- line: 124
    end

    EmoteHandlerController:registerHandler(COIN_TOSS, self)
end

KnitClient.CreateController(self.new())

return nil
