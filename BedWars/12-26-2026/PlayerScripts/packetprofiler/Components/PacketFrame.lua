-- https://lua.expert

local Packages = require(script.Parent.Parent.Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local PacketFrame = Roact.Component:extend("PacketFrame")

function PacketFrame.render(p1) -- line: 9
    -- upvalues: Roact (copy)
    local props = p1.props

    return Roact.createElement("ImageLabel", {
        Image = "rbxassetid://10370998310",
        BorderSizePixel = 0,
        Size = props.PacketsChanged:map(function(p2) -- line: 12
            -- upvalues: p1 (copy), props (copy), Roact (copy)
            local v1 = p2[props.Index]

            if not v1 then
                return Roact.Constant.SkipBindingUpdate
            end

            local v3 = math.min(v1.TotalSize / p1.props.MaxFrameSize, 1)
            local v4 = UDim2.fromScale(1 / props.MaxFrames, v3)

            if v4 == p1.PreviousFrameSize then
                return Roact.Constant.SkipBindingUpdate
            end

            p1.PreviousFrameSize = v4

            return v4
        end),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(1 - props.Index / props.MaxFrames, 1),
        Visible = props.PacketsChanged:map(function(p3) -- line: 31
            -- upvalues: p1 (copy), props (copy), Roact (copy)
            local v5 = p3[props.Index] ~= nil

            if v5 == p1.PreviousIsVisible then
                return Roact.Constant.SkipBindingUpdate
            end

            p1.PreviousIsVisible = v5

            return v5
        end),
        BorderColor3 = Color3.new(1, 1, 1)
    })
end

return PacketFrame
