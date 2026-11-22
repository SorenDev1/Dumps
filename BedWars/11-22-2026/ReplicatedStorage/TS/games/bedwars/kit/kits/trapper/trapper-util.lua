-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local TrapperBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants").TrapperBalance

local function isTrapperTrap(p1) -- line: 9
    -- upvalues: ItemType (copy)
    if p1 == ItemType.SNAP_TRAP or p1 == ItemType.VENOM_TRAP then
        return true
    end

    return p1 == ItemType.EXPLOSIVE_TRAP
end

local function trapCountAttribute(p2) -- line: 12
    return "TrapperCount_" .. p2
end

local function trapPlacedAttribute(p3) -- line: 15
    return "TrapperPlaced_" .. p3
end

local function trapArmedAttribute(p4) -- line: 18
    return "TrapperArmed_" .. p4
end

local function getCountAttribute(p5, p6) -- line: 21
    local Attribute = p5:GetAttribute(p6)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

local function getTrapCount(p7, p8) -- line: 25
    local Attribute = p7:GetAttribute("TrapperCount_" .. p8)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

local function getPlacedTrapCount(p9, p10) -- line: 28
    local Attribute = p9:GetAttribute("TrapperPlaced_" .. p10)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

local function getArmedTrapCount(p11, p12) -- line: 31
    local Attribute = p11:GetAttribute("TrapperArmed_" .. p12)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

local function getSelectedTrap(p13) -- line: 34
    -- upvalues: ItemType (copy)
    local TrapperSelectedTrap = p13:GetAttribute("TrapperSelectedTrap")

    if TrapperSelectedTrap == ItemType.SNAP_TRAP or TrapperSelectedTrap == ItemType.VENOM_TRAP or TrapperSelectedTrap == ItemType.EXPLOSIVE_TRAP then
        return TrapperSelectedTrap
    end

    return ItemType.SNAP_TRAP
end

local function isTrapSurfaceNormal(p14) -- line: 38
    if typeof(p14) ~= "Vector3" then
        return false
    end

    local t1 = {
        p14.X,
        p14.Y,
        p14.Z
    }

    local function v1(p15) -- line: 44
        if p15 == 0 then
            return true
        end

        return math.abs(p15) == 1
    end

    local v2 = true

    for v3, v4 in t1 do
        local _ = v3 - 1

        if v4 ~= 0 and math.abs(v4) ~= 1 then
            v2 = false
            break
        end
    end

    v2 = v2 and math.abs(p14.X) + math.abs(p14.Y) + math.abs(p14.Z) == 1

    return v2
end

local function trapSurfaceCFrame(p16, p17) -- line: 63
    local v7 = if math.abs(p17.Y) == 1 then Vector3.new(1, 0, 0) else (Vector3.new(0, 1, 0)):Cross(p17)

    return CFrame.fromMatrix(p16, v7, p17, v7:Cross(p17))
end

local function trapImpactPosition(p18, p19, p20) -- line: 67
    -- upvalues: TrapperBalance (copy)
    if p20.Y ~= 1 then
        return p19
    end

    local v10 = Vector3.new(p19.X - p18.X, 0, p19.Z - p18.Z)
    local v12 = math.min(TrapperBalance.LandingSlide, v10.Magnitude / 2)

    if v10.Magnitude > 0.01 then
        return p19 - v10.Unit * v12
    end

    return p19
end

local function trapSettleDuration(p21) -- line: 83
    -- upvalues: TrapperBalance (copy)
    if p21.Y == 1 then
        return TrapperBalance.SettleTime
    end

    return 0
end

local function trapSettlePosition(p22, p23, p24, p25) -- line: 86
    -- upvalues: TweenService (copy), TrapperBalance (copy)
    if p24.Y ~= 1 then
        return p23
    end

    local v13 = math.clamp(p25, 0, 1)
    local v14 = p23

    if p24.Y == 1 then
        local v17 = Vector3.new(p23.X - p22.X, 0, p23.Z - p22.Z)
        local v19 = math.min(TrapperBalance.LandingSlide, v17.Magnitude / 2)

        if v17.Magnitude > 0.01 then
            v14 = p23 - v17.Unit * v19
        end
    end

    local v20 = v14:Lerp(p23, (TweenService:GetValue(v13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)))
    local v22 = math.min(v13 / TrapperBalance.LandingBounceFraction, 1)

    return v20 + Vector3.new(0, 4 * (TrapperBalance.LandingBounceHeight * ((p23 - v14).Magnitude / TrapperBalance.LandingSlide)) * v22 * (1 - v22), 0)
end

local function trapSurfacePosition(p26, p27) -- line: 100
    -- upvalues: BLOCK_SIZE (copy)
    return p26 - p27 * (BLOCK_SIZE / 2 - 0.06)
end

local function trapThrowPosition(p28, p29, p30, p31) -- line: 106
    -- upvalues: TrapperBalance (copy)
    local v24 = if p31 == nil then Vector3.new(0, 1, 0) else p31
    local v25 = p29

    if v24.Y == 1 then
        local v28 = Vector3.new(p29.X - p28.X, 0, p29.Z - p28.Z)
        local v30 = math.min(TrapperBalance.LandingSlide, v28.Magnitude / 2)

        if v28.Magnitude > 0.01 then
            v25 = p29 - v28.Unit * v30
        end
    end

    local _math = math
    local v31 = (p29 - p28).Magnitude * 0.2
    local v32 = _math.min(6, v31)

    if v24.Y == -1 then
        v32 = math.min(v32, (math.max(0, (p29.Y - p28.Y) / 4)))
    end

    return p28:Lerp(v25, p30) + Vector3.new(0, v32 * 4 * p30 * (1 - p30), 0)
end

local function trapTriggerContains(p32, p33, p34) -- line: 123
    -- upvalues: BLOCK_SIZE (copy), ItemType (copy), TrapperBalance (copy)
    local v37 = p32:Dot(p33)
    local v38 = if p34 == ItemType.VENOM_TRAP then TrapperBalance.VenomTriggerHeight else TrapperBalance.TriggerHeight

    if v37 < -BLOCK_SIZE / 2 or v38 < v37 then
        return false
    end

    local v39 = p32 - p33 * v37

    if p34 == ItemType.VENOM_TRAP then
        return v39.Magnitude <= TrapperBalance.VenomTriggerRadius
    end

    return v39.Magnitude <= TrapperBalance.TriggerRadius
end

local function trapThrowDuration(p35, p36) -- line: 137
    local _math = math
    local v40 = (p36 - p35).Magnitude / 55

    return (_math.clamp(v40, 0.15, 0.65))
end

local function trapPreviewPosition(p37, p38, p39, p40, p41) -- line: 143
    -- upvalues: BLOCK_SIZE (copy), TrapperBalance (copy), trapSettlePosition (copy), trapThrowPosition (copy)
    local v41 = if p41 == nil then Vector3.new(0, 0, 0) else p41
    local _math = math
    local v42 = (p38 - p37).Magnitude / 55
    local v43 = _math.clamp(v42, 0.15, 0.65)
    local v44 = if p39.Y == 1 then TrapperBalance.SettleTime else 0
    local v45 = math.clamp(p40, 0, 1) * (v43 + v44)
    local v46 = if v45 < v43 or v44 == 0 then trapThrowPosition(p37, p38, math.min(v45 / v43, 1), p39) else trapSettlePosition(p37, p38, p39, (v45 - v43) / v44)
    local v49 = math.min(v45 / v43, 1)

    return v46 - p39 * (BLOCK_SIZE / 2 - 0.06) + v41 * (1 - v49) ^ 2
end

return {
    isTrapperTrap = isTrapperTrap,
    trapCountAttribute = trapCountAttribute,
    trapPlacedAttribute = trapPlacedAttribute,
    trapArmedAttribute = trapArmedAttribute,
    getTrapCount = getTrapCount,
    getPlacedTrapCount = getPlacedTrapCount,
    getArmedTrapCount = getArmedTrapCount,
    getSelectedTrap = getSelectedTrap,
    isTrapSurfaceNormal = isTrapSurfaceNormal,
    trapSurfaceCFrame = trapSurfaceCFrame,
    trapImpactPosition = trapImpactPosition,
    trapSettleDuration = trapSettleDuration,
    trapSettlePosition = trapSettlePosition,
    trapSurfacePosition = trapSurfacePosition,
    trapThrowPosition = trapThrowPosition,
    trapTriggerContains = trapTriggerContains,
    trapThrowDuration = trapThrowDuration,
    trapPreviewPosition = trapPreviewPosition,
    canThrowTrap = function(p42, p43, p44, p45) -- canThrowTrap | line: 158
        -- upvalues: BlockEngine (copy), ItemType (copy), MathUtil (copy), TrapperBalance (copy), isTrapSurfaceNormal (copy), trapSettlePosition (copy), trapThrowPosition (copy)
        local v50 = if p45 == nil then Vector3.new(0, 1, 0) else p45

        if MathUtil.isFiniteVector3(p42) and MathUtil.isFiniteVector3(p43) and isTrapSurfaceNormal(v50) then
            if not ((p43 - p42).Magnitude > TrapperBalance.ThrowRange) then
                local v51 = BlockEngine:getBlockPosition(p43)

                if not ((BlockEngine:getWorldPosition(v51) - p43).Magnitude > 0.1) then
                    local v52 = BlockEngine:getStore()
                    local v53 = v52:getBlockAt(v51)

                    if not v53 or v53:GetAttribute("CanReplace") == true then
                        local v54 = v52:getBlockAt(v51 - v50)

                        if v54 then
                            local Name = v54.Name

                            if Name ~= ItemType.SNAP_TRAP and Name ~= ItemType.VENOM_TRAP and Name ~= ItemType.EXPLOSIVE_TRAP then
                                local v55 = BlockEngine:getHandlerRegistry():getHandler(v54.Name)

                                if v55 ~= nil then
                                    v55 = v55:getBlockMeta()
                                end

                                if not v55 or v55.denyPlaceOn or v55.canReplace then
                                    return false
                                end

                                local v56 = false
                                local n1 = 1
                                local v57 = p42

                                while true do
                                    if v56 then
                                        n1 += 1
                                    else
                                        v56 = true
                                    end

                                    if n1 <= 16 then
                                        local v58 = trapThrowPosition(p42, p43, n1 / 16, v50)

                                        if p44(v57, v58 - v57) then
                                            return false
                                        end

                                        v57 = v58
                                        continue
                                    end

                                    break
                                end

                                if not ((if v50.Y == 1 then TrapperBalance.SettleTime else 0) > 0) then
                                    return true
                                end

                                local n2 = 1
                                local v59 = false

                                while true do
                                    if v59 then
                                        n2 += 1
                                    else
                                        v59 = true
                                    end

                                    if not (n2 <= 8) then
                                        return true
                                    end

                                    local v60 = trapSettlePosition(p42, p43, v50, n2 / 8)
                                    local v61 = v60 - v57

                                    if not (v61.Magnitude > 0.001 and p44(v57, v61)) then
                                        v57 = v60
                                        continue
                                    end

                                    break
                                end

                                return false
                            end
                        end
                    end
                end
            end

            return false
        end

        return false
    end
}
