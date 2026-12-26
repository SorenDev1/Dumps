-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "GameUpdatesController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "GameUpdatesController"
    p1.remotes = default.Client:GetNamespace("Update")
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Players (copy), KnitController (copy), ClientStore (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if PlaceUtil.isGameServer() then
        return nil
    end

    p2.remotes:WaitFor("FetchGameUpdates"):andThen(function(p3) -- line: 35
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy)
        local v3 = p3:CallServer()

        if not (if v3 == nil then v3 else v3.success) then
            return nil
        end

        if v3.updates then
            ClientStore:dispatch({
                type = "GameUpdatesSetAll",
                updates = v3.updates,
                latestRelease = v3.latestRelease,
                latestReleaseBG = v3.latestReleaseBG
            })
        end

        if v3.newUpdate then
            if Players.LocalPlayer:GetAttribute("FirstTimePlayer") == nil then
                Players.LocalPlayer:GetAttributeChangedSignal("FirstTimePlayer"):Wait()
            end

            if Players.LocalPlayer:GetAttribute("HideOtherPopupsForRental") == nil then
                Players.LocalPlayer:GetAttributeChangedSignal("HideOtherPopupsForRental"):Wait()
            end

            if Players.LocalPlayer:GetAttribute("FirstTimePlayer") ~= true and Players.LocalPlayer:GetAttribute("HideOtherPopupsForRental") ~= true then
                p2:openGameUpdateApp()
            end
        end
    end)
end

function self.openGameUpdateApp(_) -- line: 66
    -- upvalues: KnitClient (copy), BedwarsAppIds (copy)
    KnitClient.Controllers.UiQueueManagerController:queueApp({
        priority = 10000,
        app = BedwarsAppIds.GAME_UPDATES,
        props = {}
    })
end

KnitClient.CreateController(self.new())

return nil
