-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemDropUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-drop", "item-drop-util").ItemDropUtil
local TeamGenItemDropSanitizer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "common", "sanitizers", "team-gen-item-drop-sanitizer").TeamGenItemDropSanitizer
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "ItemDropCacheSanitizer"
    end,
    __index = TeamGenItemDropSanitizer
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 19
    -- upvalues: TeamGenItemDropSanitizer (copy)
    TeamGenItemDropSanitizer.constructor(p1, ...)
end

function self.sanitizeOnRetrieve(_, _) -- line: 22
    return nil
end

function self.sanitizeOnStore(p4, p5) -- line: 25
    -- upvalues: ItemDropUtil (copy), TeamGenItemDropSanitizer (copy)
    local v3 = TeamGenItemDropSanitizer.sanitizeOnStore(p4, p5)

    if v3 then
        ItemDropUtil.setVisualsHidden(p5, false)

        local BodyForce = p5:FindFirstChildOfClass("BodyForce")

        if BodyForce ~= nil then
            BodyForce:Destroy()
        end

        local BodyGyro = p5:FindFirstChildOfClass("BodyGyro")

        if BodyGyro ~= nil then
            BodyGyro:Destroy()
        end
    end

    return v3
end

return {
    ItemDropCacheSanitizer = self
}
