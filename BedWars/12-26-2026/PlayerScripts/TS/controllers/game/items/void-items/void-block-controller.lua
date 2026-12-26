-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "VoidBlockController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidBlockController"
    p1.timer = 0
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: default (copy), WatchCollectionTag (copy), Linear (copy), Maid (copy), default2 (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("void_block", function(p3) -- line: 31
        -- upvalues: default (copy), Linear (copy), Maid (copy), default2 (copy)
        local v3 = Maid.new()
        local v4 = p3:WaitForChild("Part", 3)

        if not v4 then
            default.Warn("VoidBlockController: \"Part\" did not appear under " .. p3:GetFullName())
            v3:DoCleaning()

            return nil
        end

        local v5 = default2(1.5, Linear, function(p4) -- line: 41
            -- upvalues: v4 (copy)
            v4.Transparency = p4
        end, v4.Transparency, 1)
        local v6 = default2(1.5, Linear, function(p5) -- line: 44
            -- upvalues: p3 (copy)
            p3.Transparency = p5
        end, p3.Transparency, 1)

        v3:GiveTask(function() -- line: 47
            -- upvalues: v5 (copy), v6 (copy)
            v5:Cancel()
            v6:Cancel()
        end)
        v4.AncestryChanged:Connect(function(_, p7) -- line: 51
            -- upvalues: v3 (copy)
            if p7 == nil then
                v3:DoCleaning()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
