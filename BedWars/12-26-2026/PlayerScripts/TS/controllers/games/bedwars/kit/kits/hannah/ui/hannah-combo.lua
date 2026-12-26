-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameTheme, ProgressBar = out.ColorUtil, out.GameTheme, out.ProgressBar
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), GameTheme (copy), ProgressBar (copy), Linear (copy), Maid (copy), src (copy), default (copy), BalanceFile (copy)
    local useEffect = p2.useEffect
    local v2, v3 = p2.useState(BalanceFile.HANNAH_COMBO_EXPIRATION_SEC)

    useEffect(function() -- line: 18
        -- upvalues: v3 (copy), Linear (copy), Maid (copy), default (copy), BalanceFile (copy)
        local v4 = Maid.new()
        local v5 = default(BalanceFile.HANNAH_COMBO_EXPIRATION_SEC, Linear, function(p3) -- line: 20
            -- upvalues: v3 (copy)
            v3(1 - p3)
        end)

        v4:GiveTask(function() -- line: 23
            -- upvalues: v5 (copy)
            v5:Cancel()
        end)

        return function() -- line: 26
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, { p1.combo })

    local v6 = ColorUtil.hexColor(16686918)

    if p1.combo > 1 then
        v6 = ColorUtil.hexColor(16676678)
    end

    if p1.combo > 2 then
        v6 = ColorUtil.hexColor(16664149)
    end

    local t1 = {
        BorderSizePixel = 0,
        Size = GameTheme.actionBarButtonSize,
        BackgroundTransparency = p1.combo == 0 and 1 or 0.4,
        BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    }
    local t2 = {}
    local v7 = #t2
    local v8 = p1.combo > 0 and src.createFragment({
        HannahCombo = src.createFragment({
            HannahCombo = src.createElement("TextLabel", {
                RichText = true,
                LayoutOrder = 100,
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.9, 0.9),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.WHITE) .. "\">COMBO:</font> <b><font color=\"" .. ColorUtil.richTextColor(v6) .. "\">" .. tostring(p1.combo) .. "</font></b>",
                Font = Enum.Font.JosefinSans,
                TextColor3 = ColorUtil.WHITE
            })
        }),
        src.createElement(ProgressBar, {
            Size = UDim2.fromScale(1, 0.12),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 0),
            BarColor = ColorUtil.hexColor(16772019),
            Progress = v2
        })
    })

    if v8 then
        t2[v7 + 1] = v8
    end

    t2[#t2 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 4
    })

    return src.createElement("ImageLabel", t1, t2)
end

local v11 = src2.new(src)(v1)

return {
    HannahCombo = src3.connect(function(p4, p5) -- line: 78
        local t5 = {}

        for v12, v13 in p5 do
            t5[v12] = v13
        end

        t5.combo = p4.Kit.hannahCombo

        return t5
    end)(v11)
}
