-- https://lua.expert

local _ = {
    WindPower = "number",
    WindSpeed = "number",
    WindDirection = "Vector3"
}

return {
    new = function(p1, p2) -- new | line: 9
        local v1 = table.create(3)
        local WindPower = p1:GetAttribute("WindPower")
        local WindPower2 = WindPower
        local WindSpeed = p1:GetAttribute("WindSpeed")
        local WindSpeed2 = WindSpeed
        local WindDirection = p1:GetAttribute("WindDirection")
        local WindDirection2 = WindDirection

        v1.WindPower = if typeof(WindPower) ~= "number" or not WindPower then p2.WindPower else WindPower
        v1.WindSpeed = if typeof(WindSpeed) ~= "number" or not WindSpeed then p2.WindSpeed else WindSpeed
        v1.WindDirection = if typeof(WindDirection) ~= "Vector3" or not WindDirection then p2.WindDirection else WindDirection

        local connection = p1:GetAttributeChangedSignal("WindPower"):Connect(function() -- line: 24
            -- upvalues: p1 (copy), p2 (copy), v1 (copy), WindPower2 (ref)
            WindPower2 = p1:GetAttribute("WindPower")
            v1.WindPower = typeof(WindPower2) == "number" and WindPower2 or p2.WindPower
        end)
        local connection2 = p1:GetAttributeChangedSignal("WindSpeed"):Connect(function() -- line: 29
            -- upvalues: p1 (copy), p2 (copy), v1 (copy), WindSpeed2 (ref)
            WindSpeed2 = p1:GetAttribute("WindSpeed")
            v1.WindSpeed = typeof(WindSpeed2) == "number" and WindSpeed2 or p2.WindSpeed
        end)
        local connection3 = p1:GetAttributeChangedSignal("WindDirection"):Connect(function() -- line: 34
            -- upvalues: p1 (copy), p2 (copy), v1 (copy), WindDirection2 (ref)
            WindDirection2 = p1:GetAttribute("WindDirection")
            v1.WindDirection = typeof(WindDirection2) == "Vector3" and WindDirection2 or p2.WindDirection
        end)

        function v1.Destroy(_) -- line: 41
            -- upvalues: v1 (copy), connection (copy), connection2 (copy), connection3 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
            table.clear(v1)
        end

        return v1
    end
}
