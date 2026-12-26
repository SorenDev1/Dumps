-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "screen-space")
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Summer2025TreasureMapGUI = RuntimeLib.import(script, script.Parent, "summer-2025-treasure-map-gui").Summer2025TreasureMapGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "Summer2025TreasureMapHandItemController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "Summer2025TreasureMapHandItemController"
    p1.maid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 34
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.SUMMER_2025_TREASURE_MAP
end

function self.onEnable(_, _, _) -- line: 37
    return nil
end

function self.mountMinimapGui(p7) -- line: 57
    -- upvalues: default (copy), KnitClient (copy), src (copy), Players (copy), v1 (copy), Summer2025TreasureMapGUI (copy)
    local v5 = math.min(v1.ViewSizeX(), v1.ViewSizeY()) * 0.2
    local worldSize, centerWorldPosition = KnitClient.Controllers.Summer2025TreasureMapController.worldSize, KnitClient.Controllers.Summer2025TreasureMapController.centerWorldPosition
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("Summer2025TreasureMapHandItemController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local Summer2025TreasureMapGUI2 = src.mount(src.createElement(Summer2025TreasureMapGUI, {
        WorldSize = worldSize,
        CenterWorldPosition = centerWorldPosition,
        MinimapWidth = v5,
        TreasureModel = KnitClient.Controllers.Summer2025TreasureMapController:getCurrentTreasure()
    }), v6, "Summer2025TreasureMapGUI")

    p7.maid:GiveTask(function() -- line: 74
        -- upvalues: Summer2025TreasureMapGUI2 (copy), src (copy)
        src.unmount(Summer2025TreasureMapGUI2)
    end)
end

function self.onDisable(p8) -- line: 78
    p8.maid:DoCleaning()
end

function self.KnitStart(p9) -- line: 82
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p9)
end

KnitClient.CreateController(self.new())

return nil
