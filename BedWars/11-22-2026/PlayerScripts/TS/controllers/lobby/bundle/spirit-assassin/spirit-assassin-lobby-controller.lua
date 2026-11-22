-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SpiritAssassinLobbyController"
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
    p1.Name = "SpiritAssassinLobbyController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: WatchCollectionTag (copy), TweenService (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    local t4 = {
        Color3.fromRGB(255, 89, 89),
        Color3.fromRGB(218, 133, 65),
        Color3.fromRGB(91, 154, 76),
        Color3.fromRGB(82, 124, 174),
        Color3.fromRGB(180, 128, 255)
    }

    WatchCollectionTag("prismatic-text", function(p3) -- line: 28
        -- upvalues: t4 (copy), TweenService (copy)
        local n1 = 1

        while p3.Parent ~= nil do
            local v3 = TweenService:Create(p3, TweenInfo.new(1), {
                TextColor3 = t4[n1 + 1]
            })

            v3:Play()
            v3.Completed:Wait()
            n1 += 1

            if #t4 <= n1 then
                n1 = 0
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
