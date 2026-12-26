-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AfkPlaceHud = RuntimeLib.import(script, script.Parent, "ui", "afk-place-hud").AfkPlaceHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "AfkPlaceUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "AfkPlaceUiController"
    p1.remotes = default.Client:GetNamespace("AfkPlace")
    p1.battlePassRemotes = default.Client:GetNamespace("BattlePass")
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy), BattlePassUtils (copy)
    KnitController.KnitStart(p2)
    p2.remotes:WaitFor("GetAfkTimes"):andThen(function(p3) -- line: 32
        -- upvalues: p2 (copy), BattlePassUtils (copy)
        local v3 = p3:CallServer()

        if not v3 then
            return nil
        end

        if BattlePassUtils.isActiveBattlePass() then
            p2.battlePassRemotes:WaitFor("GetBattlePass"):andThen(function(p4) -- line: 39
                -- upvalues: v3 (copy), p2 (copy)
                local v4 = p4:CallServer()

                p2:mountAfkHud(v3[1], v3[2], v3[3], v4)
            end)
        else
            p2:mountAfkHud(v3[1], v3[2], v3[3])
        end
    end)
end

function self.mountAfkHud(_, p6, p7, p8, p9) -- line: 50
    -- upvalues: Flamework (copy), AfkPlaceHud (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "AfkPlaceBackground",
        app = AfkPlaceHud
    }, {
        DailyAfkTime = p6,
        MountStartTime = os.time(),
        AfkCoinStart = p7,
        BedCoinStart = p8,
        BattlePassDto = p9
    })
end

function self.unmountAfkHud(_) -- line: 62
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("AfkPlaceBackground")
end

KnitClient.CreateController(self.new())

return nil
