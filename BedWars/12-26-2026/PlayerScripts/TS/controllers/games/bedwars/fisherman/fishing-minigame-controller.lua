-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "fisherman", "fisherman-drops")
local FishermanDropsEarlyGame, FishermanDropsLateGame = v1.FishermanDropsEarlyGame, v1.FishermanDropsLateGame
local FishermanMinigameApp = RuntimeLib.import(script, script.Parent, "ui", "fisherman-minigame-app").FishermanMinigameApp
local FisherMinigameGameOver = RuntimeLib.import(script, script.Parent, "ui", "fisherman-minigame-game-over").FisherMinigameGameOver
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "FishingMinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FishingMinigameController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.startMinigame(p3, p4, p5, p6) -- line: 40
    -- upvalues: RuntimeLib (copy), Flamework (copy), Maid (copy), src (copy), default (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), ClientStore (copy), FishermanDropsEarlyGame (copy), FishermanDropsLateGame (copy), FishermanMinigameApp (copy), FisherMinigameGameOver (copy)
    if p3.minigameMaid then
        p3.minigameMaid:DoCleaning()
    else
        p3.minigameMaid = Maid.new()
    end

    local v4 = if os.time() - ClientStore:getState().Game.startTime < 480 then FishermanDropsEarlyGame:getMaxElementWeight() else FishermanDropsLateGame:getMaxElementWeight()
    local t4 = {
        fishType = p4.fishModel,
        decaySpeedMultiplier = 1 + (1 - p4.weight / v4)
    }

    t4.duration = if p6 == nil then p6 else p6.duration

    local customUI

    if p6 ~= nil then
        customUI = p6.customUI

        if customUI ~= nil then
            customUI = customUI.size
        end
    else
        customUI = p6
    end

    t4.size = customUI

    local customUI2

    if p6 ~= nil then
        customUI2 = p6.customUI

        if customUI2 ~= nil then
            customUI2 = customUI2.position
        end
    else
        customUI2 = p6
    end

    t4.position = customUI2

    local customUI3

    if p6 ~= nil then
        customUI3 = p6.customUI

        if customUI3 ~= nil then
            customUI3 = customUI3.anchorPoint
        end
    else
        customUI3 = p6
    end

    t4.anchorPoint = customUI3

    local v5 = src.createElement(FishermanMinigameApp, t4)

    if if p6 == nil then p6 else p6.customUI then
        p3.appMaid = Maid.new()

        local v6 = p6.customUI.parent or Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v6 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")
        end

        local v7 = src.mount(src.createFragment({
            FishingMinigameScreen = src.createElement("ScreenGui", {}, { v5 })
        }), v6)

        p3.appMaid:GiveTask(function() -- line: 97
            -- upvalues: v7 (copy), src (copy)
            src.unmount(v7)
        end)
    else
        p3.appMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(v5)
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame.Position
        end
    end

    local v8 = if p6 == nil then p6 else p6.cancelOnMove

    if v8 == nil or v8 then
        local connection
        local Heartbeat = RunService.Heartbeat
        local Character2 = Character

        connection = Heartbeat:Connect(function() -- line: 122
            -- upvalues: p3 (copy), p5 (copy), p6 (copy), connection (ref), Character2 (copy), Players (copy)
            local v9 = not Character2

            if not v9 then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = (Character.Position - Character2).Magnitude
                    end
                end

                if Character == nil then
                    Character = 1
                end

                local v10 = p6

                if p6 ~= nil then
                    v10 = p6.interactionRangeLimit
                end

                if v10 == nil then
                    v10 = 0.5
                end

                v9 = v10 < Character
            end

            if not v9 then
                return
            end

            p3:cancelMinigame()
            p5({
                gameOver = true,
                win = false
            })
            connection:Disconnect()
        end)
        p3.minigameMaid:GiveTask(connection)
    end

    local v11 = ClientSyncEvents.FishermanMinigameEnd:connect(function(p7) -- line: 159
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), RuntimeLib (copy), Flamework (copy), src (copy), FisherMinigameGameOver (copy)
        local minigameMaid = p3.minigameMaid

        if minigameMaid ~= nil then
            minigameMaid:DoCleaning()
        end

        p5(p7)

        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController")
        local t5 = {
            win = p7.win,
            fishType = p4.fishModel
        }
        local timeElapsed = p7.timeElapsed

        t5.elapsedItem = if timeElapsed == nil then 0 else timeElapsed
        p3.gameOverScreenMaid = v12:addComponent(src.createElement(FisherMinigameGameOver, t5))
        RuntimeLib.Promise.delay(3):andThen(function() -- line: 179
            -- upvalues: p3 (copy)
            if not p3.gameOverScreenMaid then
                return nil
            end

            p3.gameOverScreenMaid:DoCleaning()
        end)
    end)

    p3.minigameMaid:GiveTask(v11)
end

function self.cancelMinigame(p8) -- line: 189
    p8:closeFishingMinigameApp()
end

function self.closeFishingMinigameApp(p9) -- line: 192
    if p9.appMaid then
        local appMaid = p9.appMaid

        if appMaid ~= nil then
            appMaid:DoCleaning()
        end
    end
end

KnitClient.CreateController(self.new())

return nil
