-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local FrostyStaffUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "frosty-gun", "frosty-gun-util").FrostyStaffUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local _ = {
    progress = 0,
    color = Color3.fromRGB(0, 0, 0)
}
local FrostedCircleProgressBar = src.Component:extend("FrostedCircleProgressBar")

function FrostedCircleProgressBar.init(p1, _) -- line: 20
    -- upvalues: Maid (copy), src (copy)
    p1.connectionMaid = Maid.new()
    p1.leftCircleUIGradRef = src.createRef()
    p1.rightCircleUIGradRef = src.createRef()
    p1.idImage = src.createRef()
    p1:listenToUpdate()
end

function FrostedCircleProgressBar.render(p3) -- line: 27
    -- upvalues: src (copy)
    return src.createFragment({ p3:createBar() })
end

function FrostedCircleProgressBar.willUnmount(p4) -- line: 32
    p4.connectionMaid:DoCleaning()
end

function FrostedCircleProgressBar.listenToUpdate(p5) -- line: 35
    -- upvalues: Linear (copy), default (copy), ClientSyncEvents (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    ClientSyncEvents.StatusEffectChanged:connect(function(p6) -- line: 36
        -- upvalues: p5 (copy), Linear (copy), default (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p6.entityInstance ~= p5.props.entityInstance or p6.statusEffect ~= StatusEffectType.COLD then
            return nil
        end

        local v1 = StatusEffectUtil:getActive(p6.entityInstance, StatusEffectType.COLD)

        if not v1 then
            return nil
        end

        local v2 = p5.leftCircleUIGradRef:getValue()
        local v3 = p5.rightCircleUIGradRef:getValue()

        if not (v2 and v3) then
            return nil
        end

        local v4 = v1.stacks * 100 / FrostyStaffUtil.MAX_COLD_STACK
        local v7 = math.floor((math.clamp(v4 * 3.6, 0, 360)))
        local Rotation = v3.Rotation
        local Rotation2 = v2.Rotation
        local v8 = p5.idImage:getValue()

        if v4 == 100 then
            if v8 then
                v8.ImageColor3 = Color3.fromRGB(44, 111, 255)
            end
        elseif v8 then
            v8.ImageColor3 = Color3.fromRGB(255, 255, 255)
        end

        default(0.2, Linear, function(p7) -- line: 62
            -- upvalues: v3 (copy)
            v3.Rotation = p7
        end, Rotation, (math.clamp(v7, 0, 180)))
        default(0.2, Linear, function(p8) -- line: 65
            -- upvalues: v2 (copy)
            v2.Rotation = p8
        end, Rotation2, (math.clamp(v7, 180, 360)))
    end)
end

function FrostedCircleProgressBar.createLeftCircle(p9) -- line: 70
    -- upvalues: src (copy)
    local v11 = math.floor((math.clamp(p9.props.progress * 3.6, 0, 360)))

    return (src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AutomaticSize = Enum.AutomaticSize.None,
        AnchorPoint = Vector2.new(0.5, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(28, 176, 255)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.51, 0.5),
                NumberSequenceKeypoint.new(1, 0.5)
            }),
            Rotation = math.clamp(v11, 180, 360),
            [src.Ref] = p9.leftCircleUIGradRef
        })
    }))
end

function FrostedCircleProgressBar.createRightCircle(p10) -- line: 95
    -- upvalues: src (copy)
    local v14 = math.floor((math.clamp(p10.props.progress * 3.6, 0, 360)))

    return (src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AutomaticSize = Enum.AutomaticSize.None,
        AnchorPoint = Vector2.new(1, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(28, 176, 255)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.51, 0.5),
                NumberSequenceKeypoint.new(1, 0.5)
            }),
            Rotation = math.clamp(v14, 0, 180),
            [src.Ref] = p10.rightCircleUIGradRef
        })
    }))
end

function FrostedCircleProgressBar.createImage(p11) -- line: 120
    -- upvalues: src (copy), images (copy)
    return (src.createElement("ImageLabel", {
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Image = images.match_mechanics.status_effects.frost_status_icon,
        [src.Ref] = p11.idImage
    }))
end

function FrostedCircleProgressBar.createBar(p12) -- line: 131
    -- upvalues: src (copy)
    local v15 = UDim2.fromScale(1, 1)

    if p12.props.playerGUI then
        v15 = UDim2.fromOffset(15, 15)
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = v15,
        AnchorPoint = Vector2.new(0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.None,
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(94, 92, 92),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(0.5, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0, 0)
        }, { p12:createLeftCircle() }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.new(1, 0, 0, 0),
            Size = UDim2.new(0.5, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(1, 0)
        }, { p12:createRightCircle() }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            BackgroundColor3 = Color3.fromRGB(125, 122, 122),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            p12:createImage()
        })
    })
end

return {
    FrostedCircleProgressBar = FrostedCircleProgressBar
}
