-- https://lua.expert

local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")
local Packages = require(script.Parent.Parent.Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local v1 = not RunService:IsRunning()

local function TopbarOptionsButton(p1) -- line: 13
    -- upvalues: Roact (copy)
    return Roact.createElement("TextButton", {
        AutoLocalize = false,
        Text = p1.ButtonName,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Enum.Font.Code,
        TextColor3 = p1.Theme.Name == "Light" and Color3.new(0, 0, 0) or Color3.new(1, 1, 1),
        TextSize = 12,
        BackgroundColor3 = p1.Theme:GetColor("ScrollBarBackground"),
        Size = p1.Size,
        BorderSizePixel = 0,
        [Roact.Event.Activated] = p1.OnClick
    })
end

local TopbarButtonsGroup = Roact.Component:extend("TopbarButtonsGroup")

function TopbarButtonsGroup.init(p2) -- line: 31
    -- upvalues: Roact (copy)
    local v2, v3 = Roact.createBinding(0)

    p2.MouseHovering = v2
    p2.SetMouseHovering = v3
    p2.TopbarRef = Roact.createRef()
end

function TopbarButtonsGroup.render(p3) -- line: 36
    -- upvalues: TextService (copy), Roact (copy), v1 (copy), TopbarOptionsButton (copy)
    local props = p3.props
    local t2 = {}
    local TextSize = TextService:GetTextSize(props.Text, 12, Enum.Font.Code, Vector2.new(10000, 11))
    local v4 = TextSize.X

    for _, v5 in props.Options do
        v4 = math.max(v4, TextService:GetTextSize(v5.Name, 11, Enum.Font.Code, Vector2.new(10000, 11)).X)
    end

    for _, v6 in props.Options do
        table.insert(t2, TopbarOptionsButton({
            ButtonName = v6.Name,
            OnClick = v6.Callback,
            Theme = props.Theme,
            Size = UDim2.fromOffset(v4, 11)
        }))
    end

    return Roact.createElement("TextLabel", {
        AutoLocalize = false,
        Text = props.Text,
        TextColor3 = props.Theme.Name == "Light" and Color3.new(0, 0, 0) or Color3.new(1, 1, 1),
        BackgroundColor3 = p3.MouseHovering:map(function(p4) -- line: 60
            -- upvalues: props (copy)
            return p4 > 0 and props.Theme:GetColor("Light") or props.Theme:GetColor("ScrollBarBackground")
        end),
        TextSize = 12,
        Font = Enum.Font.Code,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(TextSize.X, 10),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        LayoutOrder = props.LayoutOrder,
        Visible = not v1,
        [Roact.Event.MouseEnter] = function() -- line: 71
            -- upvalues: p3 (copy)
            p3.SetMouseHovering(1)
        end,
        [Roact.Event.MouseLeave] = function() -- line: 74
            -- upvalues: p3 (copy)
            task.defer(function() -- line: 75
                -- upvalues: p3 (copy)
                if p3.MouseHovering:getValue() == 1 then
                    p3.SetMouseHovering(0)
                end
            end)
        end,
        [Roact.Ref] = p3.TopbarRef
    }, {
        OptionsHolder = Roact.createElement("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Visible = p3.MouseHovering:map(function(p5) -- line: 86
                return p5 > 0
            end),
            Position = UDim2.fromOffset(0, 10),
            [Roact.Event.MouseEnter] = function() -- line: 90
                -- upvalues: p3 (copy)
                p3.SetMouseHovering(2)
            end,
            [Roact.Event.MouseLeave] = function() -- line: 93
                -- upvalues: p3 (copy)
                task.defer(function() -- line: 94
                    -- upvalues: p3 (copy)
                    if p3.MouseHovering:getValue() == 2 then
                        p3.SetMouseHovering(0)
                    end
                end)
            end,
            Size = UDim2.fromOffset(v4, 0)
        }, {
            OptionsListLayout = Roact.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top
            }),
            Buttons = Roact.createFragment(t2)
        })
    })
end

return TopbarButtonsGroup
