-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StatusModifier, WatchCollectionTag = out.StatusModifier, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CharacterTransparencyController"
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
    p1.Name = "CharacterTransparencyController"
    p1.transparencyModifiers = {}
    p1.overrideModifiers = {}
    p1.modifierSetByUpdate = {}
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchCollectionTag (copy), Maid (copy), EntityUtil (copy)
    WatchCollectionTag("entity", function(p3) -- line: 32
        -- upvalues: p2 (copy), Maid (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p3)

        if v3 ~= nil then
            v3 = v3:getInstance()
        end

        if not v3 then
            return nil
        end

        local v4 = Maid.new()

        v4:GiveTask(v3.AncestryChanged:Connect(function() -- line: 43
            -- upvalues: p3 (copy), v4 (copy)
            if not p3.Parent then
                v4:DoCleaning()
            end
        end))

        local v5 = p2:getTransparencyModifier(v3)

        v4:GiveTask(function() -- line: 49
            -- upvalues: v3 (ref), p2 (copy)
            p2.transparencyModifiers[v3] = nil
            p2.overrideModifiers[v3] = nil
            p2.modifierSetByUpdate[v3] = nil
        end)
        v4:GiveTask(v3:GetAttributeChangedSignal("Transparency"):Connect(function() -- line: 54
            -- upvalues: v3 (ref), v5 (copy), p2 (copy)
            local Transparency = v3:GetAttribute("Transparency")

            if Transparency == p2.modifierSetByUpdate[v3] then
                return nil
            end

            local t4 = {}
            local v6 = #t4

            for v7 in v5:getModifiers() do
                v6 += 1
                t4[v6] = v7
            end

            local v8

            for v9, v10 in t4 do
                local _ = v9 - 1

                if v10.transparency == (if Transparency == nil then 0 else Transparency) == true then
                    v8 = v10
                    break
                end

                v8 = nil
            end

            if not v8 then
                if p2.overrideModifiers[v3] ~= nil then
                    v5:removeModifier(p2.overrideModifiers[v3])
                end

                local t5 = {
                    transparency = if Transparency == nil then 0 else Transparency
                }

                v5:addModifier(t5)
                p2.overrideModifiers[v3] = t5
            end

            v5:updateModifiers()
        end))
    end)
end

function self.getTransparencyModifier(p4, p5) -- line: 109
    -- upvalues: StatusModifier (copy)
    local v11 = p4.transparencyModifiers[p5]

    if v11 then
        return v11
    end

    local v12 = StatusModifier.new(function(p6) -- line: 116
        -- upvalues: p4 (copy), p5 (copy)
        local v13

        if #p6 == 1 then
            v13 = p6[1].transparency
        elseif #p6 > 1 then
            local function v14(p7, p8) -- line: 123
                return (math.max(p7, p8.transparency))
            end

            local v15 = #p6

            v13 = 0

            for i = 1, v15 do
                local v16 = p6[i]
                local _ = i - 1

                v13 = math.max(v13, v16.transparency)
            end
        else
            v13 = 0
        end

        p4.modifierSetByUpdate[p5] = v13
        p5:SetAttribute("Transparency", v13)
    end)

    p4.transparencyModifiers[p5] = v12
    v12:updateModifiers()

    return v12
end

function self.getCharacterWithoutModifiers(p9, p10) -- line: 148
    local v17 = p9:getTransparencyModifier(p10):getModifiers()

    p9:getTransparencyModifier(p10):clear()

    local clone = p10:Clone()

    for v18 in v17 do
        p9:getTransparencyModifier(p10):addModifier(v18)
    end

    return clone
end

KnitClient.CreateController(self.new())

return nil
