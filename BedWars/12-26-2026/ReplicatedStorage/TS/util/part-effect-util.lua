-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local t2 = {
    Color3.fromRGB(255, 89, 89),
    Color3.fromRGB(218, 133, 65),
    Color3.fromRGB(91, 154, 76),
    Color3.fromRGB(82, 124, 174),
    Color3.fromRGB(180, 128, 255)
}
local t1 = {}

t1.applyRGB = function(p1, p2, p3) -- line: 20
    -- upvalues: RandomUtil (copy), Maid (copy), TweenService (copy), t2 (copy)
    local v1 = Maid.new()
    local v2 = p2
    local v3

    if p2 then
        v3 = p2
    else
        v3 = t2
        v2 = t2
    end

    if if p3 == nil then p3 else p3.randomizeOrder then
        v2 = RandomUtil.shuffleArray(v3)
    end

    task.spawn(function() -- line: 30
        -- upvalues: p1 (copy), v1 (copy), v2 (ref), TweenService (copy)
        local Color3Value = Instance.new("Color3Value")

        Color3Value.Value = v2[1]
        v1:GiveTask(Color3Value.Changed:Connect(function(p4) -- line: 33
            -- upvalues: p1 (copy), v1 (copy)
            local function v4(p5) -- line: 35
                -- upvalues: p4 (copy), v1 (copy)
                if p5 == nil then
                    v1:DoCleaning()
                end

                if p5:IsA("ParticleEmitter") then
                    p5.Color = ColorSequence.new(p4)
                elseif p5:IsA("BasePart") then
                    p5.Color = p4
                elseif p5:IsA("ImageLabel") then
                    p5.ImageColor3 = p4
                end
            end

            for v5, v6 in p1 do
                v4(v6, v5 - 1, p1)
            end
        end))

        for v7, v8 in p1 do
            local _ = v7 - 1

            if v8:IsA("MeshPart") then
                local TextureID, Material = v8.TextureID, v8.Material

                v1:GiveTask(function() -- line: 58
                    -- upvalues: v8 (copy), TextureID (copy), Material (copy)
                    v8.TextureID = TextureID
                    v8.Material = Material
                end)
                v8.TextureID = ""
                v8.Material = Enum.Material.Neon
            end
        end

        local v9 = true

        v1:GiveTask(function() -- line: 70
            -- upvalues: v9 (ref)
            v9 = false

            return v9
        end)

        local n1 = 1

        while v9 do
            local v10 = TweenService:Create(Color3Value, TweenInfo.new(1), {
                Value = v2[n1 + 1]
            })

            v10:Play()
            v10.Completed:Wait()
            n1 += 1

            if #v2 <= n1 then
                n1 = 0
            end
        end

        v1:DoCleaning()
    end)

    return v1
end

t1.applyMotionEffects = function(p6, p7) -- line: 91
    -- upvalues: RunService (copy)
    local n2 = 0
    local connection = RunService.Heartbeat:Connect(function(p8) -- line: 93
        -- upvalues: p6 (copy), p7 (copy), n2 (ref)
        n2 += p8

        local v11 = p7

        if p7 ~= nil then
            v11 = p7.bob
        end

        local v12 = if v11 then math.sin((os.clock() - 0) / 0.5) * 0.005 + 0 else 0
        local v14 = p7

        if p7 ~= nil then
            v14 = p7.rotate
        end

        local v15 = if v14 then 6.283185307179586 * n2 * 0.1 else 0
        local v16 = CFrame.new(p6.Position)
        local v17 = Vector3.new(0, v12, 0)
        local v18 = CFrame.Angles(0, v15, 0)

        p6:PivotTo((v16 + v17) * v18)
    end)

    return {
        Destroy = function() -- Destroy | line: 118
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    }
end

return {
    PartEffectUtil = t1
}
