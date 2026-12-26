-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local v1 = Color3.fromRGB(220, 20, 20)

local function Edge(p1) -- line: 16
    -- upvalues: src (copy), v1 (copy)
    return src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = p1.size,
        Position = p1.position,
        AnchorPoint = p1.anchor,
        BackgroundColor3 = v1
    }, {
        src.createElement("UIGradient", {
            Rotation = p1.rotation,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, p1.transparency),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })
end

local function v2(p2, p3) -- line: 37
    -- upvalues: src (copy), RunService (copy), Edge (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v3, v4 = useState(1)

    useEffect(function() -- line: 42
        -- upvalues: p2 (copy), v4 (copy), RunService (copy)
        local Health = p2.character:GetAttribute("Health")

        if Health == nil then
            Health = 0
        end

        local Health2 = Health
        local n1 = (-1e999)
        local n2 = 0
        local connection = p2.character:GetAttributeChangedSignal("Health"):Connect(function() -- line: 50
            -- upvalues: Health2 (ref), n1 (ref), n2 (ref), p2 (copy)
            local Health = p2.character:GetAttribute("Health")

            if Health == nil then
                Health = 0
            end

            local MaxHealth = p2.character:GetAttribute("MaxHealth")

            if MaxHealth == nil then
                MaxHealth = 100
            end

            local v5 = Health2 - Health

            Health2 = Health

            if v5 <= 0 or MaxHealth <= 0 then
                return nil
            end

            local v7 = math.clamp(v5 / MaxHealth / 0.25, 0, 1) * 0.39999999999999997 + 0.45
            local v8 = if n1 > os.clock() - 0.5 then n2 else 0

            n2 = math.max(v7, v8)
            n1 = os.clock()
        end)
        local n3 = 1
        local connection2 = RunService.RenderStepped:Connect(function() -- line: 73
            -- upvalues: n1 (ref), n2 (ref), n3 (ref), v4 (copy)
            local v10 = os.clock() - n1
            local v11 = if v10 < 0.5 then n2 * (1 - v10 / 0.5) else 0
            local v13 = 1 - v11

            if v13 ~= n3 then
                n3 = v13
                v4(v13)
            end
        end)

        return function() -- line: 81
            -- upvalues: connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, { p2.character })

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Visible = v3 < 1
    }, {
        src.createElement(Edge, {
            rotation = 90,
            size = UDim2.fromScale(1, 0.22),
            position = UDim2.fromScale(0, 0),
            anchor = Vector2.new(0, 0),
            transparency = v3
        }),
        src.createElement(Edge, {
            rotation = -90,
            size = UDim2.fromScale(1, 0.22),
            position = UDim2.fromScale(0, 1),
            anchor = Vector2.new(0, 1),
            transparency = v3
        }),
        src.createElement(Edge, {
            rotation = 0,
            size = UDim2.fromScale(0.22, 1),
            position = UDim2.fromScale(0, 0),
            anchor = Vector2.new(0, 0),
            transparency = v3
        }),
        src.createElement(Edge, {
            rotation = 180,
            size = UDim2.fromScale(0.22, 1),
            position = UDim2.fromScale(1, 0),
            anchor = Vector2.new(1, 0),
            transparency = v3
        })
    })
end

return {
    GargoyleStatueDamageFlash = src2.new(src)(v2)
}
