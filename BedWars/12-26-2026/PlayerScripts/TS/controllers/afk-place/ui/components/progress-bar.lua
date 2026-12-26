-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), TweenService (copy)
    local _, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = useMemo(function() -- line: 13
        -- upvalues: p1 (copy)
        return p1.Size
    end, {})

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), TweenService (copy)
        local v5 = v3:getValue()
        local BarTweenSpeed = p1.BarTweenSpeed

        if BarTweenSpeed == nil then
            BarTweenSpeed = 0.12
        end

        TweenService:Create(v5, TweenInfo.new(BarTweenSpeed, Enum.EasingStyle.Linear), {
            Size = UDim2.fromScale(p1.FillRatio, 1)
        }):Play()
    end, { p1.FillRatio })
    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v2 (copy), TweenService (copy)
        local v6 = v2:getValue()
        local BarTweenSpeed = p1.BarTweenSpeed

        if BarTweenSpeed == nil then
            BarTweenSpeed = 0.012
        end

        TweenService:Create(v6, TweenInfo.new(BarTweenSpeed, Enum.EasingStyle.Linear), {
            Size = p1.Size
        }):Play()
    end, { p1.Size })

    local t1 = {
        [src.Ref] = v2,
        Size = v4,
        BackgroundColor3 = ColorUtil.WHITE
    }
    local BackgroundBarTransparency = p1.BackgroundBarTransparency

    t1.BackgroundTransparency = if BackgroundBarTransparency == nil then 0 else BackgroundBarTransparency
    t1.BorderSizePixel = 0
    t1.ZIndex = p1.ZIndex

    local t2 = {
        src.createElement("UIGradient", {
            Color = p1.BackgroundColor
        })
    }
    local _ = #t2
    local t3 = {
        [src.Ref] = v3,
        Size = UDim2.fromScale(p1.FillRatio, 1),
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = p1.ZIndex
    }
    local t4 = {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = p1.FillColor
        })
    }
    local v7 = #t4
    local v8 = p1[src.Children]

    if v8 then
        for v9, v10 in v8 do
            if type(v9) == "number" then
                t4[v7 + v9] = v10
            else
                t4[v9] = v10
            end
        end
    end

    t2.BarFill = src.createElement("Frame", t3, t4)

    return src.createFragment({
        BarBackground = src.createElement("Frame", t1, t2)
    })
end

return {
    ProgressBar = src2.new(src)(v1)
}
