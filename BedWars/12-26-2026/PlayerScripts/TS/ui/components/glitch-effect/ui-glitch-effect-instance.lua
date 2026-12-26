-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 10
    -- upvalues: DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), TweenService (copy)
    local useValue, useEffect = p2.useValue, p2.useEffect
    local value = useValue(src.createRef()).value

    useEffect(function() -- line: 14
        -- upvalues: p1 (copy), value (copy), DeviceUtil (copy), Maid (copy), TweenService (copy)
        local v2 = value:getValue()

        if not v2 then
            return nil
        end

        local Position = v2.Position
        local v3 = Maid.new()
        local v4 = Random.new()
        local AnimationConfig = p1.AnimationConfig

        if AnimationConfig ~= nil then
            AnimationConfig = AnimationConfig.DisableRandomMovement
        end

        if not AnimationConfig then
            local t1 = if DeviceUtil.isSmallScreen() then { -4, 4 } else { -9, 9 }

            v3:GiveTask(task.spawn(function() -- line: 28
                -- upvalues: v2 (copy), Position (copy), v4 (copy), t1 (copy)
                repeat
                    local v5 = Position

                    if Position ~= nil then
                        v5 = Position + UDim2.fromOffset(v4:NextNumber(t1[1], t1[2]), v4:NextNumber(t1[1], t1[2]))
                    end

                    v2.Position = if v5 == nil then v2.Position else v5

                    local v6 = task.wait(v4:NextNumber(1, 2))
                until v6 == 0 or v6 ~= v6 or not v6
            end))
        end

        local AnimationConfig2 = p1.AnimationConfig

        if AnimationConfig2 ~= nil then
            AnimationConfig2 = AnimationConfig2.DisableRandomTransparency
        end

        if not AnimationConfig2 then
            local v7 = p1.Element.props.BackgroundTransparency == 1

            v3:GiveTask(task.spawn(function() -- line: 52
                -- upvalues: v2 (copy), v4 (copy), v7 (copy)
                repeat
                    local v8 = v4:NextNumber()
                    local Children = v2:GetChildren();

                    ({})[1] = v8

                    for v9, v10 in Children do
                        local _ = v9 - 1

                        if v10:IsA("GuiObject") then
                            if v10:IsA("TextLabel") then
                                v10.TextTransparency = v8
                            end

                            if v10:IsA("ImageLabel") then
                                v10.ImageTransparency = v8
                            end

                            if not v7 then
                                v10.BackgroundTransparency = v8
                            end
                        end
                    end

                    local v11 = task.wait(v4:NextNumber(0.2, 1))
                until v11 == 0 or v11 ~= v11 or not v11
            end))
        end

        local AnimationConfig3 = p1.AnimationConfig

        if AnimationConfig3 ~= nil then
            AnimationConfig3 = AnimationConfig3.DisableRandomSpaz
        end

        if not AnimationConfig3 then
            local v12

            v3:GiveTask(function() -- line: 85
                -- upvalues: v12 (ref)
                local v13 = v12

                if v13 ~= nil then
                    v13:Cancel()
                end

                local v14 = v12

                if v14 ~= nil then
                    v14:Destroy()
                end
            end)
            v3:GiveTask(task.spawn(function() -- line: 95
                -- upvalues: v2 (copy), Position (copy), v4 (copy), v12 (ref), DeviceUtil (copy), TweenService (copy)
                local t2 = if DeviceUtil.isSmallScreen() then { -4, 4 } else { -9, 9 }

                repeat
                    local v15 = v12

                    if v15 ~= nil then
                        v15:Destroy()
                    end

                    local v16 = TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 6, true)
                    local v17 = Position

                    if Position ~= nil then
                        v17 = Position + UDim2.fromOffset(v4:NextNumber(t2[1], t2[2]), v4:NextNumber(t2[1], t2[2]))
                    end

                    if v17 == nil then
                        v17 = v2.Position
                    end

                    v12 = TweenService:Create(v2, v16, {
                        Position = v17
                    })
                    v12:Play()

                    local v18 = task.wait(v4:NextNumber(1, 2))
                until v18 == 0 or v18 ~= v18 or not v18
            end))
        end

        return function() -- line: 124
            -- upvalues: v3 (copy)
            return v3:DoCleaning()
        end
    end, {})

    return src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        [src.Ref] = value
    }, { p1.Element })
end

return {
    UIGlitchEffectInstance = src2.new(src)(v1)
}
