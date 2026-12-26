-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LegacyKitKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 19
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.kits = p2
    p1.enabled = false
end

function self.KnitStart(p3) -- line: 24
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    local function v2(p4) -- line: 25
        -- upvalues: p3 (copy), RuntimeLib (copy)
        local kit = p4.Bedwars.kit
        local v3

        if kit then
            local kits = p3.kits
            local kit = p4.Bedwars.kit

            v3 = table.find(kits, kit) == nil
        end

        if kit and not v3 then
            if not p3.enabled then
                p3.enabled = true
                RuntimeLib.Promise.defer(function() -- line: 34
                    -- upvalues: p3 (copy)
                    p3:onKitEnabled()
                end)
            end

            return nil
        end

        if not p3.enabled then
            return nil
        end

        p3.enabled = false
        RuntimeLib.Promise.defer(function() -- line: 44
            -- upvalues: p3 (copy)
            p3:onKitDisabled()
        end)
    end

    ClientStore.changed:connect(function(p5, p6) -- line: 48
        -- upvalues: v2 (copy)
        if p5.Bedwars.kit ~= p6.Bedwars.kit then
            v2(p5)
        end
    end)
    v2(ClientStore:getState())
end

function self.isEnabled(p7) -- line: 55
    return p7.enabled
end

function self.getHandItem(p8) -- line: 58
    return p8.handItem
end

return {
    LegacyKitKnitController = self
}
