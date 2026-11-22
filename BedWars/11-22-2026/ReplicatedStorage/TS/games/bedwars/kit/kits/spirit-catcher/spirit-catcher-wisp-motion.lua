-- https://lua.expert

local SpiritCatcherBalance = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance").SpiritCatcherBalance

return {
    getSpiritWispPosition = function(p1, p2, p3, p4) -- getSpiritWispPosition | line: 5
        -- upvalues: SpiritCatcherBalance (copy)
        local v1 = math.max(0, p3)

        if v1 < SpiritCatcherBalance.WispDropSeconds then
            local v2 = v1 / SpiritCatcherBalance.WispDropSeconds

            return (Vector3.new(p1.X + (p2.X - p1.X) * v2, p1.Y + (p2.Y - p1.Y) * v2 * v2 + math.sin(v2 * 3.141592653589793) * SpiritCatcherBalance.WispDropHeight, p1.Z + (p2.Z - p1.Z) * v2))
        end

        local v8 = v1 - SpiritCatcherBalance.WispDropSeconds

        if v8 < SpiritCatcherBalance.WispBounceSeconds then
            return p2 + Vector3.new(0, math.sin(v8 / SpiritCatcherBalance.WispBounceSeconds * 3.141592653589793) * SpiritCatcherBalance.WispBounceHeight, 0)
        end

        local v11 = v8 - SpiritCatcherBalance.WispBounceSeconds

        return p2 + Vector3.new((math.sin(p4 + v11) - math.sin(p4)) * SpiritCatcherBalance.WispDriftRadius, math.sin(v11 * SpiritCatcherBalance.WispBobSpeed) * SpiritCatcherBalance.WispBobHeight, (math.cos(p4 + v11) - math.cos(p4)) * SpiritCatcherBalance.WispDriftRadius)
    end
}
