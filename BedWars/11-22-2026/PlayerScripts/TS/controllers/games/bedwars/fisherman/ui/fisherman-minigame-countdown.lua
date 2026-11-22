-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local FishermanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "fisherman", "fisherman-util").FishermanUtil

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), FishermanUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local Duration = p1.Duration

    if Duration == nil then
        Duration = FishermanUtil.minigameDuration
    end

    local v2, v3 = useState(Duration)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), FishermanUtil (copy)
        local v4 = true

        task.spawn(function() -- line: 17
            -- upvalues: v4 (ref), p1 (copy), v2 (copy), v3 (copy), FishermanUtil (copy)
            local Duration = p1.Duration

            if Duration == nil then
                Duration = FishermanUtil.minigameDuration
            end

            while v4 and not p1.GameOver do
                if Duration == 0 then
                    local Duration = p1.Duration

                    if Duration == nil then
                        Duration = FishermanUtil.minigameDuration
                    end

                    p1.HandleRanOutOfTime(Duration - v2)
                    v4 = false
                end

                if v4 and not p1.GameOver then
                    local v5 = Duration - 1

                    v3(Duration)
                    Duration = v5
                end

                task.wait(1)
            end
        end)

        return function() -- line: 41
            -- upvalues: v4 (ref)
            v4 = false
        end
    end, { p1.GameOver })

    return src.createFragment({
        CountdownTimer = src.createElement("TextLabel", {
            AutomaticSize = "X",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextYAlignment = "Center",
            TextScaled = true,
            RichText = true,
            LayoutOrder = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromScale(0, 1),
            BackgroundColor3 = ColorUtil.BLACK,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            Text = "⌛ " .. tostring(v2)
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.2,
                Thickness = 1,
                Color = ColorUtil.BLACK
            })
        })
    })
end

return {
    FishermanMinigameCountdown = src2.new(src)(v1)
}
