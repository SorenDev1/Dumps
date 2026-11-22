-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "AutoCompleteDropdownController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AutoCompleteDropdownController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.openAutoCompleteDropdownMenu(p3, p4, p5, p6, p7) -- line: 28
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    p3:closeAutoCompleteDropdownMenu()

    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
    local AUTO_COMPLETE_DROPDOWN = BedwarsAppIds.AUTO_COMPLETE_DROPDOWN
    local t4 = {
        Items = p4,
        DescribeItem = p5,
        OnSelect = p6,
        AdditionalElements = if p7 == nil then p7 else p7.additionalElements
    }

    t4.BackgroundTransparency = if p7 == nil then p7 else p7.backgroundTransparency
    t4.PlaceHolderText = if p7 == nil then p7 else p7.placeholderText
    t4.OnNavigateBack = if p7 == nil then p7 else p7.onNavigateBack
    v3:openApp(AUTO_COMPLETE_DROPDOWN, t4)
end

function self.closeAutoCompleteDropdownMenu(_) -- line: 63
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.AUTO_COMPLETE_DROPDOWN)
end

KnitClient.CreateController(self.new())

return nil
