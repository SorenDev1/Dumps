-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), src (copy), TweenService (copy), AfkPlaceUtils (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(function() -- line: 14
        -- upvalues: p1 (copy)
        local AfkStartTime = p1.AfkStartTime
        local v5 = math.floor(AfkStartTime / 3600)
        local v7 = math.floor(AfkStartTime % 3600 / 60)
        local v8 = AfkStartTime % 60

        return string.format("%02i", v5) .. ":" .. string.format("%02i", v7) .. ":" .. string.format("%02i", v8)
    end)
    local v9 = src.createRef()
    local v10 = src.createRef()

    local function v11(p3) -- line: 23
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p3 then
            return nil
        end

        TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play()
    end

    useEffect(function() -- line: 33
        -- upvalues: p1 (copy), v3 (copy), v9 (copy), v10 (copy), v11 (copy), ColorUtil (copy)
        local v12 = p1.AfkStartTime
        local v13 = v9:getValue()
        local v14 = v10:getValue()

        if p1.ReturnButtonPressed then
            v11(v13)
            v11(v14)
        end

        local v15

        v15 = function() -- line: 42
            -- upvalues: v15 (ref), v12 (ref), p1 (copy), v3 (copy), ColorUtil (copy)
            task.delay(1, function() -- line: 43
                -- upvalues: v15 (ref), v12 (ref), p1 (copy), v3 (copy), ColorUtil (copy)
                v12 = os.time() - p1.MountedStartTime + p1.AfkStartTime

                local v17 = math.floor(v12 / 3600)
                local v19 = math.floor(v12 % 3600 / 60)
                local v20 = v12 % 60

                v3("<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" transparency=\"" .. tostring(0.3) .. "\">SESSION:</font> " .. string.format("%02i", v17) .. ":" .. string.format("%02i", v19) .. ":" .. string.format("%02i", v20))
                v15()
            end)
        end

        v15()

        return function() -- line: 53
        end
    end, {
        p1.AfkStartTime,
        p1.ReturnButtonPressed
    })

    return src.createElement("TextLabel", {
        [src.Ref] = v9,
        Text = v2,
        Size = UDim2.fromScale(p1.size.X, p1.size.Y),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Medium),
        TextScaled = true,
        Font = AfkPlaceUtils.Theme.font,
        TextStrokeTransparency = 1,
        TextSize = DeviceUtil.isSmallScreen() and 18 or 28,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        RichText = true,
        TextColor3 = Color3.fromRGB(255, 246, 165),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 3
    })
end

local v21 = src2.new(src)(v1)

return {
    AfkPlaceCurrentTimer = src3.connect(function(_, p5) -- line: 74
        local t2 = {}

        for v22, v23 in p5 do
            t2[v22] = v23
        end

        return t2
    end)(v21)
}
