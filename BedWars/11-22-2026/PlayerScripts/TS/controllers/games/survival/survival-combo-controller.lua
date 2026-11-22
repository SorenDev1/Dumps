-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SurvivalComboUi = RuntimeLib.import(script, script.Parent, "survival-combo-ui").SurvivalComboUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SurvivalComboController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "SurvivalComboController"
    p1.maid = Maid.new()
end

function self.onGameInit(p2) -- line: 31
    -- upvalues: src (copy), default (copy), Players (copy), default2 (copy), SurvivalComboUi (copy)
    default2.Client:Get("SurvivalComboUpdate"):Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), src (copy), default (copy), Players (copy), SurvivalComboUi (copy)
        p2.maid:DoCleaning()

        if not (p3.combo.chain > 0) then
            return
        end

        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        local v4 = src.mount(src.createElement(SurvivalComboUi, {
            Chain = p3.combo.chain
        }), v3)

        p2.maid:GiveTask(function() -- line: 43
            -- upvalues: v4 (copy), src (copy)
            src.unmount(v4)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
