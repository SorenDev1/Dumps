-- https://lua.expert

return {
    PirateShipFireEffect = {
        name = "pirate fire effect",
        event = "Heartbeat",
        func = function(_, p2, _) -- func | line: 5
            local ships = p2:get("ships")

            if ships ~= nil then
                ships = ships.ship1
            end

            if not ships then
                return nil
            end

            local shipHealth = p2:get("shipHealth")

            if shipHealth == nil then
                shipHealth = 1000
            end

            local v3 = math.ceil((math.clamp((800 - shipHealth) / 75, 0, 5)))
            local v6 = math.ceil((math.clamp((230 - shipHealth) / 50, 0, 5)))
            local n1 = 1
            local v7 = false

            while true do
                if v7 then
                    n1 += 1
                else
                    v7 = true
                end

                if not (n1 <= 5) then
                    break
                end

                local v8 = n1 <= v6

                if n1 <= v3 then
                    local DamagePoints = ships.instance:FindFirstChild("DamagePoints")

                    if DamagePoints ~= nil then
                        DamagePoints = DamagePoints:FindFirstChild((tostring(n1)))
                    end

                    local v9 = if DamagePoints == nil then DamagePoints else DamagePoints:GetChildren()

                    if v9 == nil then
                        v9 = {}
                    end

                    for _, v10 in v9 do
                        if (v10.Name == "Smoke" or v8) and v10:IsA("ParticleEmitter") then
                            v10.Enabled = true
                        end

                        if v8 and v10:IsA("Light") then
                            v10.Enabled = true
                        end
                    end
                end
            end
        end
    }
}
