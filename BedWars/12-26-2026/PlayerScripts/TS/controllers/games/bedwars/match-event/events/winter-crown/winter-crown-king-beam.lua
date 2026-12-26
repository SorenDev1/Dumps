-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local v1 = CFrame.Angles(0, 0, 1.5707963267948966)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "WinterCrownKingBeam"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 19
    p1.height = p3
    p1.tuning = p4
    p1.mode = "hidden"
    p1.modeStart = 0
    p1.collapseFrom = 0
    p1.appliedFraction = -1
    p1.locallyHidden = false
    p1.inner = p1:makeCylinder("WinterCrownBeamInner", p4.INNER_DIAMETER, p2)
    p1.edge = p1:makeCylinder("WinterCrownBeamEdge", p4.EDGE_DIAMETER, p2)
    p1.inner.Color = p4.INNER_COLOR
end

function self.isVisible(p5) -- line: 31
    return p5.mode ~= "hidden"
end

function self.isUp(p6) -- line: 34
    if p6.mode == "rising" then
        return true
    end

    return p6.mode == "shown"
end

function self.show(p7, p8) -- line: 37
    if p7:isUp() then
        return nil
    end

    if not p8 then
        p7.mode = "shown"

        return
    end

    local v4 = if p7.mode == "collapsing" then p7:getFraction(os.clock()) else 0

    p7.mode = "rising"
    p7.modeStart = os.clock() - v4 * p7.tuning.PUNCH_TIME
end

function self.collapse(p9) -- line: 50
    if not p9:isUp() then
        return nil
    end

    p9.collapseFrom = p9:getFraction(os.clock())
    p9.mode = "collapsing"
    p9.modeStart = os.clock()
end

function self.setLocallyHidden(p10, p11) -- line: 58
    if p11 == p10.locallyHidden then
        return nil
    end

    p10.locallyHidden = p11

    local v5 = if p11 then 1 else 0

    p10.inner.LocalTransparencyModifier = v5
    p10.edge.LocalTransparencyModifier = v5
end

function self.hide(p12) -- line: 67
    p12.mode = "hidden"
    p12:applyFraction(0)
end

function self.update(p13, p14, p15, p16) -- line: 71
    -- upvalues: v1 (copy)
    if p13.mode == "hidden" then
        return nil
    end

    if p14 then
        p13.lastBase = p14
    end

    local lastBase = p13.lastBase

    if lastBase then
        local v6 = p13:getFraction((os.clock()))

        if p13.mode == "rising" and v6 >= 1 then
            p13.mode = "shown"
        end

        if p13.mode ~= "collapsing" or not (v6 <= 0) then
            p13:applyFraction(v6)

            local v9 = Vector3.new(0, math.max(p13.height * v6, 0.05) / 2, 0)
            local v10 = CFrame.new(lastBase + v9) * v1

            p13.inner.CFrame = v10
            p13.edge.CFrame = v10

            if p16 ~= p13.appliedFlash or p15 ~= p13.appliedEdgeColor then
                p13.appliedFlash = p16
                p13.appliedEdgeColor = p15

                local inner = p13.inner

                if p16 then
                    inner.Color = p13.tuning.FLASH_COLOR
                else
                    inner.Color = p13.tuning.INNER_COLOR
                end

                local edge = p13.edge

                if p16 then
                    edge.Color = p13.tuning.FLASH_COLOR
                else
                    edge.Color = p15
                end

                local edge2 = p13.edge

                if p16 then
                    edge2.Transparency = p13.tuning.FLASH_EDGE_TRANSPARENCY
                else
                    edge2.Transparency = p13.tuning.EDGE_TRANSPARENCY
                end
            end

            return
        end

        p13:hide()
    end

    return nil
end

function self.destroy(p17) -- line: 105
    p17.inner:Destroy()
    p17.edge:Destroy()
end

function self.getFraction(p18, p19) -- line: 109
    if p18.mode == "shown" then
        return 1
    end

    if p18.mode == "hidden" then
        return 0
    end

    local v11 = p19 - p18.modeStart

    if p18.mode == "rising" then
        local v13 = math.clamp(v11 / math.max(p18.tuning.PUNCH_TIME, 0.01), 0, 1)

        return 1 - (1 - v13) * (1 - v13)
    end

    local v15 = math.clamp(v11 / math.max(p18.tuning.COLLAPSE_TIME, 0.01), 0, 1)

    return p18.collapseFrom * (1 - v15 * v15)
end

function self.applyFraction(p20, p21) -- line: 125
    if p21 == p20.appliedFraction then
        return nil
    end

    p20.appliedFraction = p21

    if p21 <= 0 then
        p20.inner.Transparency = 1
        p20.edge.Transparency = 1

        return nil
    end

    local v17 = math.max(p20.height * p21, 0.05)

    p20.inner.Size = Vector3.new(v17, p20.tuning.INNER_DIAMETER, p20.tuning.INNER_DIAMETER)
    p20.edge.Size = Vector3.new(v17, p20.tuning.EDGE_DIAMETER, p20.tuning.EDGE_DIAMETER)
    p20.inner.Transparency = p20.tuning.INNER_TRANSPARENCY

    if p20.appliedFlash then
        p20.edge.Transparency = p20.tuning.FLASH_EDGE_TRANSPARENCY
    else
        p20.edge.Transparency = p20.tuning.EDGE_TRANSPARENCY
    end
end

function self.makeCylinder(p22, p23, p24, p25) -- line: 145
    -- upvalues: GameQueryUtil (copy), make (copy)
    local v18 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Name = p23,
        Shape = Enum.PartType.Cylinder,
        Material = Enum.Material.ForceField,
        Size = Vector3.new(p22.height, p24, p24),
        Parent = p25
    })

    GameQueryUtil:setQueryIgnored(v18, true)

    return v18
end

return {
    WinterCrownKingBeam = self
}
