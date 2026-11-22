-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {}

function t1.scaleModel(p1, p2) -- line: 11
    -- upvalues: EffectUtil (copy)
    local Position = p1:GetPivot().Position

    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Position = Position:Lerp(descendant.Position, p2)
            descendant.Size *= p2
        end
    end

    EffectUtil:scaleEffect({
        p1
    }, p2)
end

t1.tweenModelSize = RuntimeLib.async(function(p3, p4, p5, p6) -- line: 24
    -- upvalues: Linear (copy), default (copy)
    local Descendants = p3:GetDescendants()

    local function v1(p7) -- line: 26
        if p7:IsA("BasePart") then
            return {
                p7,
                {
                    size = p7.Size,
                    position = p7.Position
                }
            }
        end
    end

    local t2 = {}
    local n1 = 0

    for v2, v3 in Descendants do
        local v4 = v1(v3, v2 - 1, Descendants)

        if v4 ~= nil then
            n1 += 1
            t2[n1] = v4
        end
    end

    local t3 = {}

    for _, v5 in t2 do
        t3[v5[1]] = v5[2]
    end

    local Position = p3:GetPivot().Position

    default(p4, p5, function(p8) -- line: 51
        -- upvalues: p3 (copy), p6 (copy), t3 (copy), Position (copy), Linear (copy)
        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("BasePart") then
                local v6 = t3[descendant]

                if v6 ~= nil then
                    local v7 = Linear(p8, 1, p6 - 1, 1)

                    descendant.Position = Position:Lerp(v6.position, v7)
                    descendant.Size = v6.size * v7
                end
            end
        end
    end, 0, 1):Wait()
end)
t1.tweenModelSizeScaleTo = RuntimeLib.async(function(p9, p10, p11, p12) -- line: 66
    -- upvalues: default (copy)
    default(p10, p11, function(p13) -- line: 67
        -- upvalues: p9 (copy)
        if p13 == 0 then
            p9:ScaleTo(1E-04)
        else
            p9:ScaleTo(p13)
        end
    end, p9:GetScale(), p12):Wait()
end)

function t1.setModelTransparency(p14, p15) -- line: 76
    local Descendants = p14:GetDescendants()

    local function v8(p16) -- line: 78
        -- upvalues: p15 (copy)
        if p16:IsA("BasePart") or p16:IsA("MeshPart") or p16:IsA("Decal") or p16:IsA("Texture") or p16:IsA("GuiObject") then
            p16.Transparency = p15
        end

        if p16:IsA("ParticleEmitter") then
            p16.Transparency = NumberSequence.new(p15)
        end
    end

    for v9, v10 in Descendants do
        v8(v10, v9 - 1, Descendants)
    end
end

function t1.tweenModelTransparency(p17, p18, p19, p20) -- line: 91
    -- upvalues: Linear (copy), default (copy)
    default(p19, if p20 == nil then Linear else p20, function(p21) -- line: 95
        -- upvalues: p17 (copy), p18 (copy)
        local Descendants = p17:GetDescendants()

        local function v12(p22) -- line: 97
            -- upvalues: p21 (copy), p18 (copy)
            if (p22:IsA("BasePart") or p22:IsA("MeshPart") or p22:IsA("Decal") or p22:IsA("Texture") or p22:IsA("GuiObject")) and p18 ~= p22.Transparency then
                local v13 = p18 > p22.Transparency

                if v13 and p21 > p22.Transparency or not v13 and p21 < p22.Transparency then
                    p22.Transparency = p21
                end
            end

            if p22:IsA("ParticleEmitter") then
                p22.Transparency = NumberSequence.new(p21)
            end
        end

        for v14, v15 in Descendants do
            v12(v15, v14 - 1, Descendants)
        end
    end, 0, p18)
end

function t1.computeBoundingBox(p23, p24, p25) -- line: 129
    -- upvalues: Workspace (copy)
    local v16 = p23:Inverse()
    local Terrain = Workspace.Terrain
    local n2 = 1e999
    local n3 = (-1e999)
    local n4 = 1e999
    local n5 = (-1e999)
    local n6 = 1e999
    local n7 = (-1e999)

    for _, v17 in p24 do
        if v17 ~= Terrain then
            local CFrame, Size = v17.CFrame, v17.Size
            local X, Y, Z = Size.X, Size.Y, Size.Z
            local v18 = v16 * CFrame
            local _, _, _, Components, Components2, Components3, Components4, Components5, Components6, Components7, Components8, Components9 = v18:GetComponents()
            local v24 = (math.abs(X * Components) + math.abs(Y * Components2) + math.abs(Z * Components3)) * 0.5
            local v30 = (math.abs(X * Components4) + math.abs(Y * Components5) + math.abs(Z * Components6)) * 0.5
            local v36 = (math.abs(X * Components7) + math.abs(Y * Components8) + math.abs(Z * Components9)) * 0.5
            local X2, Y2, Z2 = v18.X, v18.Y, v18.Z

            n2 = math.min(n2, X2 - v24)
            n3 = math.max(n3, X2 + v24)
            n4 = math.min(n4, Y2 - v30)
            n5 = math.max(n5, Y2 + v30)
            n6 = math.min(n6, Z2 - v36)
            n7 = math.max(n7, Z2 + v36)
        end
    end

    for _, v43 in p25 do
        local v44 = p23:PointToObjectSpace(v43.WorldPosition)
        local X, Y, Z = v44.X, v44.Y, v44.Z

        n2 = math.min(n2, X)
        n3 = math.max(n3, X)
        n4 = math.min(n4, Y)
        n5 = math.max(n5, Y)
        n6 = math.min(n6, Z)
        n7 = math.max(n7, Z)
    end

    return {
        Vector3.new(0.5 * (n2 + n3), 0.5 * (n4 + n5), 0.5 * (n6 + n7)),
        (Vector3.new(n3 - n2, n5 - n4, n7 - n6))
    }
end

return {
    ModelUtil = t1
}
