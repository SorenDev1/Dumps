-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "EmoteHandlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EmoteHandlerController"
    p1.handlers = {}
    p1.viewportHandlers = {}
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: WatchCharacter (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 28
        -- upvalues: p2 (copy)
        p2:hookEmoteHandlers(p3.UserId, p4, p5)
    end)
end

function self.registerHandler(p6, p7, p8, p9) -- line: 32
    local v3 = p9 ~= nil and p9
    local v4 = p8.new()

    p6.handlers[p7] = v4

    if v3 then
        p6.viewportHandlers[p7] = p8
    end
end

function self.setupViewportPreview(p10, p11, p12, p13) -- line: 50
    local v5 = p10.viewportHandlers[p11]

    if v5 and p12.PrimaryPart then
        local v6 = v5.new()

        v6:enable(-1, p12, p11)
        p13:GiveTask(function() -- line: 59
            -- upvalues: p11 (copy), p12 (copy), v6 (copy)
            return v6:disable(-1, p12, p11)
        end)

        return true
    end

    return false
end

function self.hookEmoteHandlers(p14, p15, p16, p17) -- line: 64
    local function v7(p18) -- line: 65
        -- upvalues: p14 (copy), p15 (copy), p16 (copy)
        if p18 then
            local v8 = p14.handlers[p18]

            if v8 ~= nil then
                v8:enable(p15, p16, p18)
            end
        else
            for v9, v10 in p14.handlers do
                v10:disable(p15, p16, v9)
            end
        end
    end

    v7(p16:GetAttribute("PlayingEmote"))
    p16:GetAttributeChangedSignal("PlayingEmote"):Connect(function() -- line: 89
        -- upvalues: p16 (copy), v7 (copy)
        v7(p16:GetAttribute("PlayingEmote"))
    end)
    p17:GiveTask(function() -- line: 93
        -- upvalues: p14 (copy), p15 (copy), p16 (copy)
        for v11, v12 in p14.handlers do
            v12:disable(p15, p16, v11)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
