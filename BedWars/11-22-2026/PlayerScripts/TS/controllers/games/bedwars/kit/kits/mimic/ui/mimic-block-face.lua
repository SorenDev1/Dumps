-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 12
        -- upvalues: v3 (copy), Maid (copy)
        local v4 = Maid.new()
        local v5 = true

        v4:GiveTask(function() -- line: 15
            -- upvalues: v5 (ref)
            v5 = false

            return v5
        end)
        task.spawn(function() -- line: 19
            -- upvalues: v5 (ref), v3 (copy)
            local elapsed = os.clock()

            while true do
                local v6 = task.wait(0)

                if v6 ~= 0 and v6 == v6 then
                    v6 = v6 and v5
                end

                if v6 ~= 0 and v6 == v6 and v6 then
                    v3((math.pow((os.clock() - elapsed) / 0.5, 1.5)))
                    continue
                end

                break
            end
        end)

        return function() -- line: 33
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    local v8 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ColorUtil.hexColor(16761445)),
        ColorSequenceKeypoint.new(0.5, ColorUtil.hexColor(6684520)),
        ColorSequenceKeypoint.new(1, ColorUtil.hexColor(14247423))
    })
    local v9 = v8
    local v10 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.75),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(0.7, 0.75),
        NumberSequenceKeypoint.new(0.8, 1),
        NumberSequenceKeypoint.new(0.9, 0.5),
        NumberSequenceKeypoint.new(1, 0.6)
    })
    local v11 = v10

    if p1.face == Enum.NormalId.Left then
        local Keypoints = v8.Keypoints

        local function v12(p3) -- line: 41
            return ColorSequenceKeypoint.new(1 - p3.Time, p3.Value)
        end

        local v13 = table.create(#Keypoints)

        for v14, v15 in Keypoints do
            local _ = v14 - 1

            v13[v14] = v12(v15)
        end

        local function v16(p4, p5) -- line: 50
            return p4.Time < p5.Time
        end

        table.sort(v13, v16)
        v9 = ColorSequence.new(v13)

        local Keypoints2 = v10.Keypoints

        local function v17(p6) -- line: 56
            return NumberSequenceKeypoint.new(1 - p6.Time, p6.Value)
        end

        local v18 = table.create(#Keypoints2)

        for v19, v20 in Keypoints2 do
            local _ = v19 - 1

            v18[v19] = v17(v20)
        end

        local function v21(p7, p8) -- line: 65
            return p7.Time < p8.Time
        end

        table.sort(v18, v21)
        v11 = NumberSequence.new(v18)
    end

    local function v22(p9) -- line: 72
        -- upvalues: v9 (ref), v11 (ref)
        local v23 = math.clamp(p9, 0, 1)
        local v24 = v9.Keypoints[1]
        local v25

        for _, v26 in v9.Keypoints do
            if v24.Time <= v23 and v23 <= v26.Time then
                local v27 = v26.Time - v24.Time

                v25 = if v27 > 0 then v24.Value:Lerp(v26.Value, (v23 - v24.Time) / v27) else v24.Value
                break
            end

            v24 = v26
            v25 = nil
        end

        local n1 = -1

        for v28, v29 in v11.Keypoints do
            local _ = v28 - 1

            if v29.Time >= v23 == true then
                n1 = v28 - 1
                break
            end
        end

        local v30

        if n1 == 0 then
            v30 = v11.Keypoints[n1 + 1].Value
        else
            local v31 = v11.Keypoints[n1 + 1]
            local v32 = v11.Keypoints[n1 - 1 + 1]
            local v33 = (v23 - v31.Time) / (v32.Time - v31.Time)

            v30 = v31.Value * (1 - v33) + v32.Value * v33
        end

        return {
            transparencyResult = v30,
            colorResult = v25
        }
    end

    local t1 = {
        Enum.NormalId.Front,
        Enum.NormalId.Back
    }
    local face = p1.face
    local v34 = table.find(t1, face) ~= nil
    local v35, v36

    if v34 then
        local v37 = v22(1 - (v2 + (if p1.face == Enum.NormalId.Front then 0 else 0.5)))

        v35 = ColorSequence.new(v37.colorResult)
        v36 = NumberSequence.new(v37.transparencyResult)
    else
        v36 = v11
        v35 = v9
    end

    return src.createElement("SurfaceGui", {
        LightInfluence = 0,
        Brightness = 6,
        ClipsDescendants = true,
        Face = p1.face
    }, {
        src.createElement("Frame", {
            Size = UDim2.fromScale(2, 1)
        }, {
            src.createElement("UIGradient", {
                Color = v35,
                Transparency = v36,
                Offset = Vector2.new(if v34 then 0 elseif p1.face == Enum.NormalId.Left then -1 * v2 else v2 - 0.5, 0)
            })
        })
    })
end

return {
    MimicBlockFace = src2.new(src)(v1)
}
