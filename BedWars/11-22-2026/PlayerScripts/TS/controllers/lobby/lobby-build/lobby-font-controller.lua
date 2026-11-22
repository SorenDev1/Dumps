-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "LobbyFontController"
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
    p1.Name = "LobbyFontController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("LobbyFont", function(p3) -- line: 26
        local _ = Enum.Font.LuckiestGuy

        if not p3:IsA("TextLabel") then
            return
        end

        local function v3(p4) -- line: 29
            -- upvalues: p3 (copy)
            local v4

            for v5, v6 in (Enum.Font:GetEnumItems()) do
                local _ = v5 - 1

                if v6.Name == p4 == true then
                    v4 = v6
                    break
                end

                v4 = nil
            end

            if v4 then
                p3.Font = v4
            end
        end

        v3(p3:GetAttribute("FontName"))
        p3:GetAttributeChangedSignal("FontName"):Connect(function() -- line: 49
            -- upvalues: p3 (copy), v3 (copy)
            v3(p3:GetAttribute("FontName"))
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
