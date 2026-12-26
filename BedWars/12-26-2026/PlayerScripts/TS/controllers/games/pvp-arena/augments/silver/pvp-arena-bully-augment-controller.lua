-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local BullyStacksUi = RuntimeLib.import(script, script.Parent, "ui", "bully-stack-ui").BullyStacksUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "PvpArenaBullyAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.BULLY)
    p1.Name = "PvpArenaBullyAugmentController"
    p1.settingUpStackTree = false
end

function self.onActivated(p2) -- line: 28
    -- upvalues: src (copy), Players (copy), BullyStacksUi (copy)
    if not (p2.bullyStackTree or p2.settingUpStackTree) then
        p2.settingUpStackTree = true

        local BullyStack = Players.LocalPlayer:GetAttribute("BullyStack")

        if BullyStack == nil then
            BullyStack = 0
        end

        local v3 = src.createElement(BullyStacksUi, {
            bullyStacks = BullyStack
        })
        local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 3)

        if v4 ~= nil then
            v4 = v4:WaitForChild("StatusInfoListGui", 3)

            if v4 ~= nil then
                v4 = v4:WaitForChild("FakeHotbar", 3)
            end
        end

        p2.bullyStackTree = src.mount(v3, v4)
    end

    Players.LocalPlayer:GetAttributeChangedSignal("BullyStack"):Connect(function(_) -- line: 56
        -- upvalues: p2 (copy)
        p2:updateTree()
    end)
end

function self.updateTree(p4) -- line: 60
    -- upvalues: src (copy), Players (copy), BullyStacksUi (copy)
    if p4.bullyStackTree then
        local BullyStack = Players.LocalPlayer:GetAttribute("BullyStack")

        src.update(p4.bullyStackTree, src.createElement(BullyStacksUi, {
            bullyStacks = BullyStack
        }))
    end
end

KnitClient.CreateController(self.new())

return nil
