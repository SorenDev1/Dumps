-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players, StarterGui = services.ContentProvider, services.Players, services.StarterGui
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local TopBarApp = RuntimeLib.import(script, script.Parent, "ui", "top-bar-app").TopBarApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "TopBarController"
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
    p1.Name = "TopBarController"
    p1.preloadedBedsTopBar = false
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: StarterGui (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    p2:mountHud()
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false)
end

function self.mountHud(p3) -- line: 38
    -- upvalues: Flamework (copy), Players (copy), TopBarApp (copy)
    p3:unmountHud()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "TopBarApp",
        app = TopBarApp
    }, {
        LocalPlayerId = Players.LocalPlayer.UserId
    })
end

function self.unmountHud(_) -- line: 47
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("TopBarApp") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TopBarApp")
    end
end

function self.preloadBedsTopbarHud(p5) -- line: 52
    -- upvalues: RuntimeLib (copy), make (copy), ContentProvider (copy), BedwarsImageId (copy), PlaceUtil (copy)
    if not PlaceUtil.isGameServer() or p5.preloadedBedsTopBar then
        return nil
    end

    p5.preloadedBedsTopBar = true
    RuntimeLib.Promise.defer(function() -- line: 61
        -- upvalues: make (copy), ContentProvider (copy), BedwarsImageId (copy)
        local t4 = {
            BedwarsImageId.HUD_BED_DESTROYED
        }

        local function v3(p6) -- line: 63
            -- upvalues: make (copy)
            return make("ImageLabel", {
                Image = p6
            })
        end

        local v4 = table.create(#t4)

        for v5, v6 in t4 do
            local _ = v5 - 1

            v4[v5] = make("ImageLabel", {
                Image = v6
            })
        end

        ContentProvider:PreloadAsync(v4)
    end)
end

KnitClient.CreateController(self.new())

return nil
