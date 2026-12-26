-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local IdUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "id-util").IdUtil
local RewardNotification = RuntimeLib.import(script, script.Parent, "ui", "reward-notification").RewardNotification
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "RewardNotificationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RewardNotificationController"
    p1.rewardsDisplayed = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), UILayers (copy), KnitController (copy), ClientStore (copy), default (copy), IdUtil (copy), RewardNotification (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RewardNotification"):Connect(function(p3) -- line: 32
        -- upvalues: Flamework (copy), UILayers (copy), ClientStore (copy), IdUtil (copy), RewardNotification (copy)
        local t4 = {
            type = "LobbyAddRewardsToDisplay"
        }
        local rewards = p3.rewards

        local function v3(p4) -- line: 39
            -- upvalues: IdUtil (copy)
            local t5 = {}

            for v4, v5 in p4 do
                t5[v4] = v5
            end

            t5.id = IdUtil.generateId(5)

            return t5
        end

        local v7 = table.create(#rewards)

        for v8, v9 in rewards do
            local _ = v8 - 1
            local t6 = {}

            for v10, v11 in v9 do
                t6[v10] = v11
            end

            t6.id = IdUtil.generateId(5)
            v7[v8] = t6
        end

        t4.rewards = v7
        ClientStore:dispatch(t4)

        if p3.rewards == nil or #p3.rewards == 0 then
            return nil
        end

        if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("RewardNotification") then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "RewardNotification",
                app = RewardNotification
            }, {}, UILayers.OVERLAY)
        end
    end)
end

function self.getRewardsDisplayed(p5) -- line: 66
    return p5.rewardsDisplayed
end

function self.addRewardDisplayed(p6, p7) -- line: 69
    local rewardsDisplayed = p6.rewardsDisplayed

    if table.find(rewardsDisplayed, p7) == nil then
        table.insert(p6.rewardsDisplayed, p7)
    end
end

KnitClient.CreateController(self.new())

return nil
