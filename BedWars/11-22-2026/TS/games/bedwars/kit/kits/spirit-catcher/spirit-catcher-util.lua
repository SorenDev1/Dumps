-- https://lua.expert

local SpiritCatcherBalance = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance").SpiritCatcherBalance

return {
    createSpiritLanternState = function(p1) -- createSpiritLanternState | line: 4
        -- upvalues: SpiritCatcherBalance (copy)
        local v1 = math.clamp(SpiritCatcherBalance.StartingCharges, 0, SpiritCatcherBalance.MaxCharges)
        local v2 = math.floor(v1)

        return {
            charges = v2,
            nextChargeAt = if v2 == SpiritCatcherBalance.MaxCharges then 0 else p1 + (1 - (v1 - v2)) * SpiritCatcherBalance.RechargeSeconds
        }
    end,
    getSpiritLifetimeTransparency = function(p2, p3, p4, p5) -- getSpiritLifetimeTransparency | line: 12
        if p4 <= 0 then
            return 1
        end

        local v4 = math.clamp(1 - (p3 - p5) / p4, 0, 1)

        return p2 + (1 - p2) * v4
    end,
    advanceSpiritLantern = function(p6, p7, p8, p9) -- advanceSpiritLantern | line: 20
        -- upvalues: SpiritCatcherBalance (copy)
        local v5 = if p8 == nil then 0 else p8
        local v7 = math.clamp(if p9 == nil then SpiritCatcherBalance.MaxCharges else p9, 0, SpiritCatcherBalance.MaxCharges)
        local v8 = math.clamp(p6.charges, 0, v7)

        if v8 == v7 then
            return {
                nextChargeAt = 0,
                charges = v8
            }
        end

        local v9 = (if p6.nextChargeAt > 0 then p6.nextChargeAt else p7 + SpiritCatcherBalance.RechargeSeconds) - math.max(0, v5)

        while v8 < v7 and v9 <= p7 do
            v8 += 1
            v9 += SpiritCatcherBalance.RechargeSeconds
        end

        return {
            charges = v8,
            nextChargeAt = if v8 == v7 then 0 else v9
        }
    end,
    getSpiritBaseScale = function(p10, p11) -- getSpiritBaseScale | line: 46
        -- upvalues: SpiritCatcherBalance (copy)
        return p10 * SpiritCatcherBalance.SpiritHeight / p11
    end,
    getSpiritFusionScale = function(p12) -- getSpiritFusionScale | line: 49
        -- upvalues: SpiritCatcherBalance (copy)
        return 1 + (math.clamp(p12, 1, SpiritCatcherBalance.MaxFusionCount) - 1) * SpiritCatcherBalance.FusionScalePerSpirit
    end,
    getSpiritRoamOffset = function(p13, p14) -- getSpiritRoamOffset | line: 53
        -- upvalues: SpiritCatcherBalance (copy)
        local v11 = SpiritCatcherBalance.IdleRoamRadius * math.clamp(p13 / SpiritCatcherBalance.IdleRoamEaseInSeconds, 0, 1)
        local v12 = p13 * 3.141592653589793 * 2 / SpiritCatcherBalance.IdleRoamPeriod + p14

        return (Vector3.new(math.sin(v12) * v11, 0, math.sin(v12 * 2) * v11 * 0.5))
    end,
    getSpiritBurstStats = function(p15) -- getSpiritBurstStats | line: 58
        -- upvalues: SpiritCatcherBalance (copy)
        local v16 = math.clamp(p15, 1, SpiritCatcherBalance.MaxFusionCount) - 1

        return {
            radius = SpiritCatcherBalance.ExplosionRadius + v16 * SpiritCatcherBalance.FusionRadiusPerSpirit,
            damage = SpiritCatcherBalance.Damage + v16 * SpiritCatcherBalance.FusionDamagePerSpirit,
            armorMultiplier = 1 - (SpiritCatcherBalance.ArmorPenetration + v16 * SpiritCatcherBalance.FusionArmorPenetrationPerSpirit),
            knockback = SpiritCatcherBalance.Knockback + v16 * SpiritCatcherBalance.FusionKnockbackPerSpirit
        }
    end
}
