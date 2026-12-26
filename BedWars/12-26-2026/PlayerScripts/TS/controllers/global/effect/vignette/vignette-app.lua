-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 10
    -- upvalues: Maid (copy), src (copy), RunService (copy), TweenService (copy), images (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v2 (copy), Maid (copy), RunService (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = Maid.new()
        local v5 = Maid.new()
        local v6 = false
        local _task = task
        local fadeInDuration = p1.fadeInDuration

        if fadeInDuration == nil then
            fadeInDuration = 0
        end

        v4:GiveTask(_task.delay(fadeInDuration, function() -- line: 27
            -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (ref), p1 (copy), RunService (copy), TweenService (copy)
            if v6 then
                return nil
            end

            local fadeInDuration = p1.fadeInDuration

            if fadeInDuration ~= 0 and fadeInDuration == fadeInDuration then
                fadeInDuration = fadeInDuration and p1.fadeInDuration > 0
            end

            if fadeInDuration ~= 0 and fadeInDuration == fadeInDuration and fadeInDuration then
                local transparencyFunction = p1.transparencyFunction

                if transparencyFunction ~= nil then
                    transparencyFunction = transparencyFunction.peakValue
                end

                if transparencyFunction == nil then
                    transparencyFunction = p1.transparency
                end

                if transparencyFunction ~= 0 and transparencyFunction == transparencyFunction then
                    transparencyFunction = transparencyFunction and transparencyFunction > 0
                end

                local TweenService2, fadeInDuration

                if transparencyFunction ~= 0 and transparencyFunction == transparencyFunction and transparencyFunction then
                    TweenService2 = TweenService
                    fadeInDuration = p1.fadeInDuration

                    if fadeInDuration == nil then
                        fadeInDuration = 0
                    end

                    local v7 = TweenInfo.new(fadeInDuration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
                    local transparencyFunction = p1.transparencyFunction

                    if transparencyFunction ~= nil then
                        transparencyFunction = transparencyFunction.peakValue
                    end

                    if transparencyFunction == nil then
                        transparencyFunction = p1.transparency
                    end

                    local v8 = TweenService2:Create(v3, v7, {
                        ImageTransparency = transparencyFunction
                    })

                    v4:GiveTask(v8)
                    v8:Play()
                    v8.Completed:Wait()
                end
            end

            local transparency = p1.transparency

            if transparency ~= 0 and transparency == transparency and transparency then
                v3.ImageTransparency = p1.transparency
            else
                if not p1.transparencyFunction then
                    return
                end

                local n1 = 0

                v5:GiveTask(RunService.RenderStepped:Connect(function(p3) -- line: 78
                    -- upvalues: n1 (ref), v3 (copy), p1 (copy)
                    v3.ImageTransparency = p1.transparencyFunction["function"](n1)
                    n1 += p3
                end))
                v4:GiveTask(v5)
            end
        end))
        v4:GiveTask(p1.signalDestroy:Connect(function() -- line: 85
            -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (ref), p1 (copy), TweenService (copy)
            v4:GiveTask(task.spawn(function() -- line: 86
                -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (ref), p1 (copy), TweenService (copy)
                local fadeOutDuration = p1.fadeOutDuration

                if fadeOutDuration ~= 0 and fadeOutDuration == fadeOutDuration then
                    fadeOutDuration = fadeOutDuration and p1.fadeOutDuration > 0
                end

                if fadeOutDuration == 0 or fadeOutDuration ~= fadeOutDuration or not fadeOutDuration then
                    v4:Destroy()

                    return
                end

                v6 = true
                v5:Destroy()

                local v9 = TweenService:Create(v3, TweenInfo.new(p1.fadeOutDuration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    ImageTransparency = 1
                })

                v9:Play()
                v9.Completed:Wait()
                task.delay(p1.fadeOutDuration, function() -- line: 99
                    -- upvalues: v4 (copy)
                    v4:Destroy()
                end)
            end))
        end))

        return function() -- line: 107
            -- upvalues: v4 (copy)
            v4:Destroy()
        end
    end, {})

    local t2 = {
        IgnoreGuiInset = true
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        [src.Ref] = v2,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local image = p1.image

    t4.Image = if image == nil then images.effects.overlays.vignette_overlay else image
    t4.ImageColor3 = p1.color or Color3.fromRGB(255, 255, 255)
    t4.BackgroundTransparency = 1
    t4.ImageTransparency = 1
    t3.VignetteApp = src.createElement("ImageLabel", t4)

    return src.createElement("ScreenGui", t2, t3)
end

return {
    VignetteApp = src2.new(src)(v1)
}
