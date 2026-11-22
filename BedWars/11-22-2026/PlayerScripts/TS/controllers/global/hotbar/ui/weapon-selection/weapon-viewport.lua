-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local getWeaponMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util").getWeaponMeta
local WeaponViewport = src.Component:extend("WeaponViewport")

function WeaponViewport.init(p1) -- line: 9
    -- upvalues: src (copy)
    p1.imageRef = src.createRef()
end

function WeaponViewport.didMount(p2) -- line: 12
    if not p2.props.IgnoreInitialPop then
        p2:popImage()
    end
end

function WeaponViewport.willUpdate(p3, p4) -- line: 17
    local Amount = p4.Amount

    if Amount == nil then
        Amount = 0
    end

    local Amount2 = p3.props.Amount

    if Amount2 == nil then
        Amount2 = 0
    end

    if Amount2 < Amount or p4.WeaponType ~= p3.props.WeaponType then
        p3:popImage()
    end
end

function WeaponViewport.popImage(p5) -- line: 34
    -- upvalues: RuntimeLib (copy), TweenService (copy)
    local v1 = p5.imageRef:getValue()

    if not v1 then
        return
    end

    local v2 = TweenService:Create(p5.imageRef:getValue(), TweenInfo.new(0.04), {
        Size = UDim2.fromScale(p5.props.ImageSize.X.Scale - 0.1, p5.props.ImageSize.Y.Scale + 0.3)
    })

    v2:Play()
    RuntimeLib.Promise.fromEvent(v2.Completed):andThen(function() -- line: 42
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

function WeaponViewport.render(p6) -- line: 56
    -- upvalues: src (copy), getWeaponMeta (copy)
    local t1 = {}

    for v4, v5 in p6.props do
        t1[v4] = v5
    end

    t1[src.Children] = nil
    t1.WeaponType = nil
    t1.Amount = nil
    t1.IgnoreInitialPop = nil
    t1.DisplayOneAmount = nil
    t1.ShowCooldownBar = nil
    t1.ImageSize = nil
    t1.ImageTransparency = nil
    t1.image = nil

    local v6 = getWeaponMeta(p6.props.WeaponType)
    local image = p6.props.image
    local image2 = if image == "" or not image then v6.image else p6.props.image
    local _ = v6.name
    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }

    for v7, v8 in t1 do
        t2[v7] = v8
    end

    local t3 = {}
    local v9 = #t3
    local v10 = p6.props[src.Children]

    if v10 then
        for v11, v12 in v10 do
            if type(v11) == "number" then
                t3[v9 + v11] = v12
            else
                t3[v11] = v12
            end
        end
    end

    t3[#t3 + 1] = src.createElement("ImageLabel", {
        [src.Ref] = p6.imageRef,
        Size = p6.props.ImageSize,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Image = image2,
        ImageTransparency = p6.props.ImageTransparency
    })

    return src.createElement("Frame", t2, t3)
end

WeaponViewport.defaultProps = {
    ImageTransparency = 0,
    ImageSize = UDim2.fromScale(1, 1)
}

return {
    WeaponViewport = WeaponViewport
}
