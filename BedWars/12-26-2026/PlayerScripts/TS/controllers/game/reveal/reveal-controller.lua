-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "RevealController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RevealController"
    p1.revealedPlayers = {}
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: WatchCharacter (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RevealPlayers"):Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2:revealForViewer(p3)
    end)
    default.Client:Get("UnrevealPlayers"):Connect(function(p4) -- line: 33
        -- upvalues: p2 (copy)
        p2:unrevealForViewer(p4)
    end)
    WatchCharacter(function(p5, _) -- line: 37
        -- upvalues: p2 (copy)
        local v3 = p2.revealedPlayers[p5]

        if not v3 then
            return nil
        end

        v3:Destroy()
        task.spawn(function() -- line: 45
            -- upvalues: p5 (copy), p2 (copy)
            local v4 = p2:createHighlight(p5)

            if v4 then
                p2.revealedPlayers[p5] = v4
            end
        end)
    end)
end

function self.revealForViewer(p7, p8) -- line: 55
    -- upvalues: Players (copy)
    for v5, v6 in p8 do
        local _ = v5 - 1

        if v6 ~= Players.LocalPlayer then
            task.spawn(function() -- line: 61
                -- upvalues: p7 (copy), v6 (copy)
                local v7 = p7:createHighlight(v6)

                if v7 then
                    p7.revealedPlayers[v6] = v7
                end
            end)
        end
    end
end

function self.unrevealForViewer(p9, p10) -- line: 74
    for v8, v9 in p10 do
        local _ = v8 - 1
        local v10 = p9.revealedPlayers[v9]

        if v10 ~= nil then
            v10:Destroy()
        end

        p9.revealedPlayers[v9] = nil
    end
end

function self.createHighlight(_, p12) -- line: 92
    -- upvalues: make (copy)
    local Character = p12.Character

    if Character then
        return make("Highlight", {
            FillTransparency = 1,
            OutlineTransparency = 0,
            Parent = Character,
            OutlineColor = Color3.fromRGB(255, 120, 120),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
