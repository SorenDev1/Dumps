-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, UIUtil = out.ColorUtil, out.UIUtil
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), UIUtil (copy), OutExpo (copy), src (copy), default (copy), Theme (copy)
    local useEffect = p2.useEffect
    local v2, v3 = p2.useBinding(1)
    local v4 = v2:map(function(p3) -- line: 15
        return 0.4 * p3 + 0.6
    end)

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v3 (copy), OutExpo (copy), default (copy)
        local v5 = task.spawn(function() -- line: 19
            -- upvalues: p1 (copy), v3 (copy), OutExpo (copy), default (copy)
            local fadeTime = p1.fadeTime

            if fadeTime == nil then
                fadeTime = 0.5
            end

            default(fadeTime, OutExpo, function(p4) -- line: 24
                -- upvalues: v3 (copy)
                v3(p4)
            end, 1, 0):Wait()

            local _task = task
            local duration = p1.duration

            if duration == nil then
                duration = 2
            end

            _task.wait(duration)

            local fadeTime2 = p1.fadeTime

            if fadeTime2 == nil then
                fadeTime2 = 0.5
            end

            default(fadeTime2, OutExpo, function(p5) -- line: 37
                -- upvalues: v3 (copy)
                v3(p5)
            end, 0, 1)
        end)

        return function() -- line: 41
            -- upvalues: v5 (copy)
            task.cancel(v5)
        end
    end)

    local t1 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0.5, 1),
        LayoutOrder = Theme.abilityActionBarPriority,
        Position = UIUtil:getActionBarPosition(),
        Text = p1.text,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
        TextColor3 = p1.textColor3 or ColorUtil.WHITE,
        TextStrokeColor3 = p1.textStrokeColor3 or Color3.fromRGB(0, 0, 0),
        TextTransparency = v2,
        Size = p1.size or Theme.actionBarButtonSize
    }
    local t2 = {
        src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = v4
        })
    }
    local v6 = #t2
    local v7 = p1.textColorGradient and src.createElement("UIGradient", {
        Rotation = -87,
        Color = p1.textColorGradient
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    return src.createElement("TextLabel", t1, t2)
end

return {
    StarCollectorNotification = src2.new(src)(v1)
}
