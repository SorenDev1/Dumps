-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 10
        -- upvalues: p1 (copy), v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local FadeInDuration = p1.FadeInDuration

        if FadeInDuration == nil then
            FadeInDuration = 1
        end

        local v4 = TweenInfo.new(FadeInDuration, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)
        local FrameTransparency = p1.FrameTransparency

        if FrameTransparency == nil then
            FrameTransparency = 0
        end

        TweenService:Create(v3, v4, {
            ImageTransparency = FrameTransparency
        }):Play()

        local FadeOutDelay = p1.FadeOutDelay
        local TweenService2, FadeOutDuration

        if FadeOutDelay ~= 0 and FadeOutDelay == FadeOutDelay and FadeOutDelay then
            TweenService2 = TweenService
            FadeOutDuration = p1.FadeOutDuration

            if FadeOutDuration == nil then
                FadeOutDuration = 1
            end

            local v5 = TweenService2:Create(v3, TweenInfo.new(FadeOutDuration, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                ImageTransparency = 1
            })

            task.delay(p1.FadeOutDelay, function() -- line: 40
                -- upvalues: v5 (copy)
                v5:Play()
            end)
        end

        return function() -- line: 44
        end
    end, {})

    local t2 = {}

    for v6, v7 in p1 do
        t2[v6] = v7
    end

    t2.Image = nil
    t2.FadeOutDelay = nil
    t2.FadeInDuration = nil
    t2.FadeOutDuration = nil
    t2.FrameTransparency = nil

    local t3 = {
        IgnoreGuiInset = true
    }
    local t4 = {}
    local v8 = #t4
    local t5 = {
        [src.Ref] = v2,
        Size = UDim2.fromScale(1, 1),
        Image = p1.Image,
        BackgroundTransparency = 1,
        ImageTransparency = 1,
        BorderSizePixel = 0
    }

    for v9, v10 in t2 do
        t5[v9] = v10
    end

    t4[v8 + 1] = src.createElement("ImageLabel", t5)

    return src.createElement("ScreenGui", t3, t4)
end

return {
    ImageOverlay = src2.new(src)(v1)
}
