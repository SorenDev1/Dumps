-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local Speed = p1.Speed

    if Speed == nil then
        Speed = 0.8
    end

    local Transparency = p1.Transparency

    if Transparency == nil then
        Transparency = 0.3
    end

    local IntervalDuration = p1.IntervalDuration

    if IntervalDuration == nil then
        IntervalDuration = 2.5
    end

    local Size = p1.Size

    if Size == nil then
        Size = 1.04
    end

    useEffect(function() -- line: 32
        -- upvalues: v2 (copy), v3 (copy), Speed (ref), Transparency (ref), IntervalDuration (ref), Size (ref), TweenService (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()
        local v6 = true

        if v4 and v5 then
            local function v7() -- line: 37
                -- upvalues: v4 (copy), v5 (copy), Speed (ref), Transparency (ref), Size (ref), TweenService (copy)
                v4.Size = UDim2.fromScale(1, 1)
                v5.Transparency = Transparency

                local v8 = TweenService:Create(v4, TweenInfo.new(Speed, Enum.EasingStyle.Cubic), {
                    Size = UDim2.fromScale(Size, Size)
                })
                local v9 = TweenService:Create(v5, TweenInfo.new(Speed, Enum.EasingStyle.Cubic), {
                    Transparency = 1
                })

                v8:Play()
                v9:Play()
            end

            task.spawn(function() -- line: 49
                -- upvalues: v6 (ref), v7 (copy), IntervalDuration (ref)
                repeat
                    v7()

                    local v10 = task.wait(IntervalDuration)

                    if v10 ~= 0 and v10 == v10 then
                        v10 = v10 and v6
                    end
                until v10 == 0 or v10 ~= v10 or not v10
            end)
        end

        return function() -- line: 61
            -- upvalues: v6 (ref)
            v6 = false
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src.Ref] = v2
    }
    local t2 = {}
    local v11 = #t2
    local t3 = {
        Color = p1.Color or Color3.fromRGB(255, 255, 255)
    }
    local Thickness = p1.Thickness

    t3.Thickness = if Thickness == nil then 2 else Thickness
    t3.Transparency = Transparency
    t3[src.Ref] = v3
    t2[v11 + 1] = src.createElement("UIStroke", t3)

    local v12 = p1[src.Children]

    if v12 then
        for v13, v14 in v12 do
            if type(v13) == "number" then
                t2[v11 + 1 + v13] = v14
            else
                t2[v13] = v14
            end
        end
    end

    return src.createElement(Empty, t1, t2)
end

return {
    Ripple = src2.new(src)(v1)
}
