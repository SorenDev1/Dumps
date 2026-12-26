-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: DeviceUtil (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 11
        -- upvalues: p1 (copy), v2 (copy), DeviceUtil (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = true
        local v5 = Random.new()
        local AnimationConfig = p1.AnimationConfig

        if AnimationConfig ~= nil then
            AnimationConfig = AnimationConfig.DisableRandomMovement
        end

        if not AnimationConfig then
            local t1 = if DeviceUtil.isSmallScreen() then { -4, 4 } else { -9, 9 }

            task.spawn(function() -- line: 24
                -- upvalues: v3 (copy), v4 (copy), v5 (copy), t1 (copy), p1 (copy)
                repeat
                    local TextLabelPropsPosition = p1.TextLabelProps.Position

                    if TextLabelPropsPosition ~= nil then
                        TextLabelPropsPosition += UDim2.fromOffset(v5:NextNumber(t1[1], t1[2]), v5:NextNumber(t1[1], t1[2]))
                    end

                    v3.Position = if TextLabelPropsPosition == nil then v3.Position else TextLabelPropsPosition

                    local v6 = v4 and task.wait(v5:NextNumber(1, 2))
                until v6 == 0 or v6 ~= v6 or not v6
            end)
        end

        local AnimationConfig2 = p1.AnimationConfig

        if AnimationConfig2 ~= nil then
            AnimationConfig2 = AnimationConfig2.DisableRandomTransparency
        end

        if not AnimationConfig2 then
            task.spawn(function() -- line: 47
                -- upvalues: v3 (copy), v4 (copy), v5 (copy)
                repeat
                    v3.TextTransparency = v5:NextNumber()

                    local v7 = v4 and task.wait(v5:NextNumber(0.2, 1))
                until v7 == 0 or v7 ~= v7 or not v7
            end)
        end

        local AnimationConfig3 = p1.AnimationConfig

        if AnimationConfig3 ~= nil then
            AnimationConfig3 = AnimationConfig3.DisableRandomSpaz
        end

        if not AnimationConfig3 then
            task.spawn(function() -- line: 61
                -- upvalues: v3 (copy), v4 (copy), v5 (copy), p1 (copy), DeviceUtil (copy), TweenService (copy)
                local t2 = if DeviceUtil.isSmallScreen() then { -4, 4 } else { -9, 9 }

                repeat
                    local v8 = TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 6, true)
                    local TextLabelPropsPosition = p1.TextLabelProps.Position

                    if TextLabelPropsPosition ~= nil then
                        TextLabelPropsPosition += UDim2.fromOffset(v5:NextNumber(t2[1], t2[2]), v5:NextNumber(t2[1], t2[2]))
                    end

                    if TextLabelPropsPosition == nil then
                        TextLabelPropsPosition = v3.Position
                    end

                    TweenService:Create(v3, v8, {
                        Position = TextLabelPropsPosition
                    }):Play()

                    local v9 = v4 and task.wait(v5:NextNumber(1, 2))
                until v9 == 0 or v9 ~= v9 or not v9
            end)
        end
    end, {})

    local t4 = {}

    for v10, v11 in p1.TextLabelProps do
        t4[v10] = v11
    end

    t4[src.Ref] = v2
    t4.BackgroundTransparency = 1

    return src.createElement("TextLabel", t4)
end

return {
    GlitchedTextLabel = src2.new(src)(v1)
}
