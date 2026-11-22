-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), Workspace (copy), getItemMeta (copy), StatusEffectMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(false)
    local v5, v6 = useState(if p1.ActiveStatusEffect.expireTime == nil then -1 else math.max(0, p1.ActiveStatusEffect.expireTime - Workspace:GetServerTimeNow()))
    local v7 = useState(false)
    local v8 = StatusEffectMeta[p1.ActiveStatusEffect.statusEffect]
    local image = v8.image

    if v8.item then
        local v9 = getItemMeta(v8.item)

        if v8.image == nil then
            image = v9.image
        end
    end

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v6 (copy), Workspace (copy)
        local v10 = true

        if p1.ActiveStatusEffect.expireTime ~= nil then
            task.spawn(function() -- line: 30
                -- upvalues: v10 (ref), p1 (copy), v6 (copy), Workspace (copy)
                repeat
                    local v13 = math.floor((math.max(0, p1.ActiveStatusEffect.expireTime - Workspace:GetServerTimeNow())))

                    if v10 then
                        v6(v13)
                    end

                    local v14 = v10 and task.wait(1)
                until v14 == 0 or v14 ~= v14 or not v14
            end)
        end

        return function() -- line: 46
            -- upvalues: v10 (ref)
            v10 = false
        end
    end, { p1.ActiveStatusEffect })

    local v15 = v5

    if v7 then
        v15 = math.floor(v5 / 60)
    end

    local v17 = v5 ~= -1

    if v5 > 600 then
        v17 = false
    end

    local stacks = p1.ActiveStatusEffect.stacks

    if stacks == nil then
        stacks = 0
    end

    local v18 = stacks >= 1

    if v8.showZeroStacks then
        v18 = true
    end

    local stacks2 = p1.ActiveStatusEffect.stacks

    local function v19() -- line: 69
        -- upvalues: v15 (ref), ColorUtil (copy)
        if not (v15 >= 60) then
            if v15 >= 10 then
                return ColorUtil.hexColor(16754518)
            end

            if v15 >= 0 then
                return Color3.fromRGB(255, 41, 41)
            end
        end

        return ColorUtil.hexColor(16777215)
    end

    local t1 = {
        Size = UDim2.new(1, 0, 1, 0),
        SizeConstraint = "RelativeYY",
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        [src.Event.MouseEnter] = function() -- line: 86
            -- upvalues: v2 (copy)
            v2(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 89
            -- upvalues: v2 (copy)
            v2(false)
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Transparency = 0.5,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 1,
            Size = UDim2.new(0.75, 0, 0.75, 0),
            Image = image,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        })
    }
    local v20 = #t2

    v17 = v17 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Right",
        TextYAlignment = "Bottom",
        TextScaled = true,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(0.925, 0.925),
        Size = UDim2.fromScale(0.5, 0.35),
        Text = tostring(v15),
        TextColor3 = v19(),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    })

    if v17 then
        t2[v20 + 1] = v17
    end

    local v22 = #t2

    if v18 then
        local t4 = {
            Position = UDim2.fromScale(0.5, -0.25),
            Size = UDim2.fromScale(0.75, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            Text = tostring(if stacks2 == nil then 0 else stacks2)
        }

        t4.TextColor3 = ColorUtil.WHITE
        t4.BackgroundTransparency = 1
        t4.FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
        t4.TextXAlignment = "Center"
        t4.TextYAlignment = "Top"
        t4.TextScaled = true
        t4.TextStrokeTransparency = 0
        v18 = src.createElement("TextLabel", t4)
    end

    if v18 then
        t2[v22 + 1] = v18
    end

    local v24 = #t2
    local t5 = {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v8.displayName,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v25 = #t5
    local v26 = v8.description ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = v8.description,
        Font = Enum.Font.SourceSans,
        Limits = Vector2.new(300, 60)
    })

    if v26 then
        t5[v25 + 1] = v26
    end

    t2[v24 + 1] = src.createElement(TooltipContainer, {}, t5)

    return src.createElement("ImageLabel", t1, t2)
end

return {
    StatusEffectHudTile = src2.new(src)(v1)
}
