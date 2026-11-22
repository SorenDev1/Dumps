-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "KitShopController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KitShopController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), Maid (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), MatchState (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isGameServer() then
        return nil
    end

    local v3 = Maid.new()

    local function v4() -- line: 36
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.KIT_DETAILS_APP)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.KIT_SHOP_APP)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
    end

    v3:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 41
        -- upvalues: v4 (copy), MatchState (copy)
        if p3.matchState ~= MatchState.PRE then
            v4()
        end
    end))

    local v5 = ClientStore.changed:connect(function(p4, p5) -- line: 46
        -- upvalues: v4 (copy)
        if p4.Game.kitSelectionEnded and not p5.Game.kitSelectionEnded then
            v4()
        end
    end)

    v3:GiveTask(function() -- line: 51
        -- upvalues: v5 (copy)
        return v5:disconnect()
    end)
end

KnitClient.CreateController(self.new())

return nil
