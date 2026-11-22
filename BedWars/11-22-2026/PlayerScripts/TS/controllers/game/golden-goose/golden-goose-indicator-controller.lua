-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GooseIndicatorApp = RuntimeLib.import(script, script.Parent, "ui", "goose-indicator-app").GooseIndicatorApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "GoldenGooseIndicatorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GoldenGooseIndicatorController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: Flamework (copy), WatchCollectionTag (copy), KnitController (copy), GooseIndicatorApp (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("ActiveGoose", function(p3) -- line: 28
        -- upvalues: Flamework (copy), GooseIndicatorApp (copy)
        if not p3.PrimaryPart then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("goose-indicator")
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "goose-indicator",
            app = GooseIndicatorApp
        }, {
            billboardAdornee = p3.PrimaryPart
        }, nil, p3.PrimaryPart)
    end)
end

KnitClient.CreateController(self.new())

return nil
