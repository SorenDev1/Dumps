-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local DrillBillboard = src.Component:extend("DrillBillboard")

function DrillBillboard.init(p1) -- line: 11
    -- upvalues: src (copy), images (copy)
    p1.billboardRef = src.createRef()
    p1.resourceCounterRef = src.createRef()
    p1.image = images.items.resources.emerald_image
end

function DrillBillboard.render(p2) -- line: 16
    -- upvalues: default (copy), src (copy), getItemMeta (copy), Theme (copy)
    local v1 = p2.head or p2.props.drill:WaitForChild("Head", 5)

    if v1 then
        p2.head = v1

        local image = getItemMeta(p2.props.itemtype).image

        if image ~= "" and image then
            p2.image = image
        end

        return src.createFragment({
            CannonBillboard = src.createElement("BillboardGui", {
                [src.Ref] = p2.billboardRef,
                Adornee = v1,
                ExtentsOffset = Vector3.new(0, 7.5, 0),
                Size = UDim2.fromScale(4, 5),
                MaxDistance = 25
            }, {
                UsableArea = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.6),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.8, 0.7)
                }, {
                    ResourceContainer = src.createElement("Frame", {
                        BackgroundTransparency = 0.25,
                        Size = UDim2.fromScale(1, 0.45),
                        Position = UDim2.fromScale(0, 0.42),
                        BackgroundColor3 = Theme.Gray
                    }, {
                        src.createElement("UICorner"),
                        src.createElement("UIStroke", {
                            Thickness = 2,
                            Color = Color3.fromRGB(255, 255, 255)
                        }),
                        ResourceIcon = src.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = p2.image,
                            Size = UDim2.fromScale(0.4, 0.4),
                            Position = UDim2.fromScale(0.225, 0.5),
                            SizeConstraint = Enum.SizeConstraint.RelativeXX
                        }),
                        Counter = src.createElement("TextLabel", {
                            [src.Ref] = p2.resourceCounterRef,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Text = "0",
                            Font = Enum.Font.Arcade,
                            Size = UDim2.fromScale(0.5, 0.5),
                            Position = UDim2.fromScale(0.7, 0.5),
                            TextStrokeTransparency = 0,
                            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextScaled = true,
                            BackgroundTransparency = 1
                        })
                    })
                })
            })
        })
    end

    default.Warn("DrillBillboard: \"Head\" did not appear under " .. p2.props.drill:GetFullName())

    return src.createFragment()
end

function DrillBillboard.didMount(p3) -- line: 80
    p3:setupResourceListener()
end

function DrillBillboard.setupResourceListener(p4) -- line: 83
    local v2 = p4.resourceCounterRef:getValue()

    if not v2 then
        return nil
    end

    p4.props.drill:GetAttributeChangedSignal(p4.props.itemtype):Connect(function() -- line: 88
        -- upvalues: p4 (copy), v2 (copy)
        v2.Text = tostring((p4.props.drill:GetAttribute(p4.props.itemtype)))
    end)
end

return {
    DrillBillboard = DrillBillboard
}
