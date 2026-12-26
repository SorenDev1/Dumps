-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "PvPArenaTargetedStrikeAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.TARGETED_STRIKE)
    p1.Name = "PvPArenaTargetedStrikeAugmentController"
    p1.billboardMaid = Maid.new()
end

function self.onGameInit(p2) -- line: 31
    -- upvalues: Players (copy), default (copy)
    default.Client:Get("PvPArenaTargetedStrikeTriggered"):Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), Players (copy)
        if Players.LocalPlayer == p3.applyingPlayer then
            p2:applyEffects(p3.markedPlayer)
        end
    end)
    default.Client:Get("PvPArenaTargetedStrikeRemoved"):Connect(function(_) -- line: 37
        -- upvalues: p2 (copy)
        p2.billboardMaid:DoCleaning()
    end)
end

function self.onActivated(_) -- line: 41
end

function self.applyEffects(p6, p7) -- line: 43
    -- upvalues: make (copy), EntityUtil (copy), images (copy)
    local v3 = EntityUtil:getEntity(p7)

    if v3 ~= nil then
        v3 = v3:getInstance()
    end

    if not v3 then
        return nil
    end

    local v4 = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = v3.PrimaryPart,
        Size = UDim2.fromScale(3, 3),
        Children = {
            make("ImageLabel", {
                ImageTransparency = 0.25,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, 0, 1, 0),
                Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
                ImageColor3 = Color3.fromRGB(255, 0, 0)
            })
        }
    })

    p6.billboardMaid:GiveTask(function() -- line: 67
        -- upvalues: v4 (copy)
        v4:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
