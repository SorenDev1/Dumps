-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CooldownBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").CooldownBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local UIGlitchEffect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "glitch-effect", "ui-glitch-effect").UIGlitchEffect
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local ItemViewport = src.PureComponent:extend("ItemViewport")

function ItemViewport.init(p1) -- line: 12
    -- upvalues: src (copy)
    p1.imageRef = src.createRef()
end

function ItemViewport.didMount(p2) -- line: 15
    if not p2.props.IgnoreInitialPop then
        p2:popImage()
    end
end

function ItemViewport.willUpdate(p3, p4) -- line: 20
    local Amount = p4.Amount

    if Amount == nil then
        Amount = 0
    end

    local Amount2 = p3.props.Amount

    if Amount2 == nil then
        Amount2 = 0
    end

    if Amount2 < Amount or p4.ItemType ~= p3.props.ItemType then
        p3:popImage()
    end
end

function ItemViewport.popImage(p5) -- line: 37
    -- upvalues: RuntimeLib (copy), TweenService (copy)
    local v1 = p5.imageRef:getValue()

    if not v1 then
        return
    end

    local v2 = TweenService:Create(p5.imageRef:getValue(), TweenInfo.new(0.04), {
        Size = UDim2.fromScale(p5.props.ImageSize.X.Scale - 0.1, p5.props.ImageSize.Y.Scale + 0.3)
    })

    v2:Play()
    RuntimeLib.Promise.fromEvent(v2.Completed):andThen(function() -- line: 45
        -- upvalues: p5 (copy), v1 (copy), TweenService (copy)
        local v3 = v1

        if v1 ~= nil then
            v3 = v1.Parent
        end

        if v3 then
            TweenService:Create(p5.imageRef:getValue(), TweenInfo.new(0.07), {
                Size = p5.props.ImageSize
            }):Play()
        end
    end)
end

function ItemViewport.render(p6) -- line: 59
    -- upvalues: CooldownBar (copy), src (copy), UIGlitchEffect (copy), getItemMeta (copy), ItemUtil (copy)
    local t1 = {}

    for v4, v5 in p6.props do
        t1[v4] = v5
    end

    t1[src.Children] = nil
    t1.ItemType = nil
    t1.Amount = nil
    t1.IgnoreInitialPop = nil
    t1.DisplayOneAmount = nil
    t1.ShowCooldownBar = nil
    t1.ImageSize = nil
    t1.ImageTransparency = nil
    t1.ImageColor3 = nil

    local v6 = getItemMeta(p6.props.ItemType)
    local image = v6.image
    local v7 = ItemUtil.getDisplayName(p6.props.ItemType)
    local cooldownId = v6.cooldownId
    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }

    for v8, v9 in t1 do
        t2[v8] = v9
    end

    local t3 = {}
    local v10 = #t3
    local v11 = p6.props[src.Children]

    if v11 then
        for v12, v13 in v11 do
            if type(v12) == "number" then
                t3[v10 + v12] = v13
            else
                t3[v12] = v13
            end
        end
    end

    local v14 = #t3
    local v15

    if image ~= nil then
        local t5 = {}
        local Ref = src.Ref

        if v6.glitched then
            t5[Ref] = nil
        else
            t5[Ref] = p6.imageRef
        end

        t5.Size = p6.props.ImageSize
        t5.Position = UDim2.fromScale(0.5, 0.5)
        t5.AnchorPoint = Vector2.new(0.5, 0.5)
        t5.BorderSizePixel = 0
        t5.BackgroundTransparency = 1
        t5.Image = image

        local imageRect = v6.imageRect

        t5.ImageRectOffset = if imageRect ~= nil then imageRect.offset else imageRect

        local imageRect2 = v6.imageRect

        t5.ImageRectSize = if imageRect2 ~= nil then imageRect2.size else imageRect2
        t5.ImageTransparency = p6.props.ImageTransparency
        t5.ImageColor3 = p6.props.ImageColor3
        v15 = src.createElement("ImageLabel", t5)
    else
        v15 = src.createElement("TextLabel", {
            Font = "RobotoMono",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = v7,
            TextColor3 = p6.props.ImageColor3 or Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.8, 0.6),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    end

    local t6 = {
        Disabled = not v6.glitched
    }
    local t7 = {}

    t7[#t7 + 1] = v15
    t3[v14 + 1] = src.createElement(UIGlitchEffect, t6, t7)

    local v16 = p6.props.ShowCooldownBar == true and cooldownId ~= nil and src.createElement(CooldownBar, {
        cooldownId = cooldownId,
        Position = UDim2.fromScale(0.5, 0.96),
        AnchorPoint = Vector2.new(0.5, 0.96),
        Size = UDim2.fromScale(1, 0.08)
    })

    if v16 then
        t3[v14 + 2] = v16
    end

    local v17 = #t3
    local v18, v19

    if p6.props.Amount ~= nil then
        if p6.props.Amount > 1 then
            v19 = false
        else
            local DisplayOneAmount = p6.props.DisplayOneAmount

            if DisplayOneAmount then
                v19 = false
            else
                v18 = DisplayOneAmount
                v19 = true
            end
        end
    else
        v18 = false
        v19 = true
    end

    if not v19 then
        v18 = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            TextXAlignment = "Right",
            Text = tostring(p6.props.Amount),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.5, 0.3),
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(0.98, 1)
        })
    end

    if v18 then
        t3[v17 + 1] = v18
    end

    return src.createElement("Frame", t2, t3)
end

ItemViewport.defaultProps = {
    ImageTransparency = 0,
    ImageSize = UDim2.fromScale(1, 1)
}

return {
    ItemViewport = ItemViewport
}
