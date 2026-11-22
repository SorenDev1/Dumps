-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local UIGlitchEffect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "glitch-effect", "ui-glitch-effect").UIGlitchEffect
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), TweenService (copy), Workspace (copy), UIGlitchEffect (copy), BedwarsImageId (copy), getItemMeta (copy), StatusEffectMeta (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(false)
    local v3 = useState(false)
    local v6, v7 = useState(if p1.ActiveStatusEffect.expireTime == nil then -1 else math.max(0, p1.ActiveStatusEffect.expireTime - Workspace:GetServerTimeNow()))
    local v8 = v6 ~= -1

    if v6 > 600 then
        v8 = false
    end

    local v9 = StatusEffectMeta[p1.ActiveStatusEffect.statusEffect]
    local image = v9.image

    if v9.item then
        local v10 = getItemMeta(v9.item)

        if v9.image == nil then
            image = v10.image
        end
    end

    local stacks = p1.ActiveStatusEffect.stacks
    local v11 = not not (stacks ~= 0 and stacks == stacks and stacks and p1.ActiveStatusEffect.stacks > 1)

    if v9.showZeroStacks then
        v11 = true
    end

    local stacks2 = p1.ActiveStatusEffect.stacks

    useEffect(function() -- line: 43
        -- upvalues: p1 (copy), v7 (copy), Workspace (copy)
        local v12 = true

        if p1.ActiveStatusEffect.expireTime ~= nil then
            task.spawn(function() -- line: 46
                -- upvalues: v12 (ref), p1 (copy), v7 (copy), Workspace (copy)
                repeat
                    local v15 = math.floor((math.max(0, p1.ActiveStatusEffect.expireTime - Workspace:GetServerTimeNow())))

                    if v12 then
                        v7(v15)
                    end

                    local v16 = v12 and task.wait(1)
                until v16 == 0 or v16 ~= v16 or not v16
            end)
        end

        return function() -- line: 62
            -- upvalues: v12 (ref)
            v12 = false
        end
    end, { p1.ActiveStatusEffect })

    local function v17() -- line: 66
        -- upvalues: v6 (copy), ColorUtil (copy)
        if not (v6 >= 60) then
            if v6 >= 10 then
                return ColorUtil.hexColor(16754518)
            end

            if v6 >= 0 then
                return Color3.fromRGB(255, 41, 41)
            end
        end

        return ColorUtil.hexColor(16777215)
    end

    local t1 = {
        Size = UDim2.new(1.2, 0, 1.2, 0),
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.STATUS_EFFECT_FRAME_2,
        ImageColor3 = ColorUtil.BLACK,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.MouseEnter] = function(p3) -- line: 85
            -- upvalues: v2 (copy), TweenService (copy), Theme (copy)
            v2(true)
            TweenService:Create(p3, TweenInfo.new(0.3), {
                ImageColor3 = Theme.textPrimary
            }):Play()
        end,
        [src.Event.MouseLeave] = function(p4) -- line: 91
            -- upvalues: v2 (copy), ColorUtil (copy), TweenService (copy)
            v2(false)
            TweenService:Create(p4, TweenInfo.new(0.3), {
                ImageColor3 = ColorUtil.BLACK
            }):Play()
        end
    }
    local t2 = {
        src.createElement(UIGlitchEffect, {
            Disabled = not v3
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Image = image,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0)
            })
        })
    }
    local v18 = #t2
    local v19 = v8 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Right",
        TextYAlignment = "Bottom",
        TextScaled = true,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.7, 0.925),
        Size = UDim2.fromScale(0.5, 0.35),
        Text = tostring(v6),
        TextColor3 = v17(),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    })

    if v19 then
        t2[v18 + 1] = v19
    end

    local v20 = #t2
    local v21 = v11 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextXAlignment = "Center",
        TextYAlignment = "Top",
        TextScaled = true,
        TextStrokeTransparency = 0,
        Position = UDim2.fromScale(0.5, -0.25),
        Size = UDim2.fromScale(0.75, 0.5),
        AnchorPoint = Vector2.new(0.5, 0),
        Text = tostring(stacks2),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    })

    if v21 then
        t2[v20 + 1] = v21
    end

    local v22 = #t2
    local t3 = {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v9.displayName,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v23 = #t3
    local v24 = v3 and src.createElement(AutoSizedText, {
        Text = "Glitched",
        TextSize = 14,
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(56, 255, 247),
        Limits = Vector2.new(300, 60)
    })

    if v24 then
        t3[v23 + 1] = v24
    end

    local v25 = #t3
    local v26 = v9.description ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = v9.description,
        Font = Enum.Font.SourceSans,
        Limits = Vector2.new(300, 60)
    })

    if v26 then
        t3[v25 + 1] = v26
    end

    t2[v22 + 1] = src.createElement(TooltipContainer, {}, t3)

    return src.createElement("ImageLabel", t1, t2)
end

return {
    StatusEffectHudEnchantTile = src2.new(src)(v1)
}
