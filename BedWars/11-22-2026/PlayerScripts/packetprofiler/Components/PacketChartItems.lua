-- https://lua.expert

local ParentParent = script.Parent.Parent
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local StudioTheme = require(Components.StudioTheme)

local function GetSizeUnit(p1) -- line: 10
    if p1 < 1000 then
        return p1, "bytes"
    end

    if p1 < 1E+06 then
        return p1 / 1000, "kilobytes"
    end

    return p1 / 1E+06, "megabytes"
end

local DataChartItem = Roact.Component:extend("DataChartItem")

function DataChartItem.init(p2) -- line: 22
    -- upvalues: Roact (copy)
    local v1, v2 = Roact.createBinding(false)

    p2.RemoteData = v1
    p2.ShowRemoteData = v2

    local v3, v4 = Roact.createBinding(Vector2.zero)

    p2.Size = v3
    p2.SetSize = v4
end

function DataChartItem.render(p3) -- line: 27
    -- upvalues: Roact (copy), StudioTheme (copy), GetSizeUnit (copy)
    local Arc = p3.props.Arc
    local t1 = {}

    for v5, v6 in p3.props.RemoteData do
        t1[v5] = StudioTheme(function(p4) -- line: 31
            -- upvalues: p3 (copy), v5 (copy), v6 (copy), Roact (copy)
            local v7 = v5 * 2
            local v8 = v5 * 2 + 1
            local v9 = Roact.createElement("TextButton", {
                AutoLocalize = false,
                RichText = true,
                TextSize = 14,
                BackgroundTransparency = 1,
                Selectable = false,
                LayoutOrder = v7,
                Font = Enum.Font.SourceSans,
                Text = v6.Name,
                TextColor3 = p4:GetColor("BrightText"),
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, 0, 0, 20),
                Visible = p3.RemoteData
            }, {
                Padding = Roact.createElement("UIPadding", {
                    PaddingBottom = UDim.new(0, 4)
                })
            })
            local v10 = Roact.createElement("ScrollingFrame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                LayoutOrder = v8,
                BackgroundColor3 = p4:GetColor("ScrollBarBackground"),
                Position = UDim2.fromOffset(0, 20),
                Size = UDim2.new(1, -12, 0, 0),
                ClipsDescendants = true,
                BorderSizePixel = 0,
                ScrollBarImageColor3 = p4:GetColor("ScrollBar"),
                ScrollBarThickness = 4,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Visible = p3.RemoteData,
                [Roact.Ref] = function(p5) -- line: 66
                    if p5 ~= nil then
                        task.delay(0.1, function() -- line: 71
                            -- upvalues: p5 (copy)
                            local UICorner = Instance.new("UICorner")

                            UICorner.CornerRadius = UDim.new(0, 4)
                            UICorner.Parent = p5
                        end)
                    end
                end
            }, {
                UIStroke = Roact.createElement("UIStroke", {
                    Transparency = 0.5,
                    Color = p4:GetColor("DropShadow"),
                    LineJoinMode = Enum.LineJoinMode.Round
                }),
                Text = Roact.createElement("TextLabel", {
                    AutoLocalize = false,
                    RichText = true,
                    TextSize = 12,
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Font = Enum.Font.Code,
                    Text = v6.Packet,
                    TextColor3 = p4:GetColor("BrightText"),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    Padding = Roact.createElement("UIPadding", {
                        PaddingBottom = UDim.new(0, 8),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 4),
                        PaddingTop = UDim.new(0, 4)
                    })
                })
            })

            return Roact.createFragment({ v9, v10 })
        end)
    end

    return StudioTheme(function(p6) -- line: 111
        -- upvalues: p3 (copy), Arc (copy), t1 (copy), Roact (copy), GetSizeUnit (copy)
        return Roact.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 22),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            Information = Roact.createElement("TextButton", {
                AutoLocalize = false,
                Font = Enum.Font.SourceSans,
                Text = string.format("<font color=\"#%s\"><b>%s</b></font>: %.1f%%, %d %s", Arc.Color:ToHex(), Arc.Name, Arc.Percent, GetSizeUnit(Arc.DataSize)),
                RichText = true,
                TextColor3 = p6:GetColor("BrightText"),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -18, 0, 20),
                Position = UDim2.fromOffset(18, 0),
                ZIndex = 3,
                [Roact.Event.Activated] = function() -- line: 129
                    -- upvalues: p3 (copy)
                    p3.ShowRemoteData(not p3.RemoteData:getValue())
                end
            }, {
                Padding = Roact.createElement("UIPadding", {
                    PaddingBottom = UDim.new(0, 4)
                })
            }),
            Chevron = Roact.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = p3.RemoteData:map(function(p7) -- line: 139
                    if p7 then
                        return "rbxassetid://18699144520"
                    end

                    return "rbxassetid://18699113012"
                end),
                ImageColor3 = p6:GetColor("BrightText"),
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromOffset(0, 2)
            }),
            Container = Roact.createElement("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = p3.props.ScrollBarChanged:map(function(p8) -- line: 148
                    return UDim2.new(1, if p8.Visible then -12 else 0, 0, 0)
                end),
                Position = UDim2.fromOffset(8, 24),
                Transparency = 1,
                [Roact.Change.AbsoluteSize] = function(p9) -- line: 153
                    -- upvalues: p3 (copy)
                    p3.SetSize(p9.AbsoluteSize)
                end
            }, {
                RemoteData = Roact.createFragment(t1),
                UIListLayout = Roact.createElement("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, 0)
                })
            }),
            Divider = Roact.createElement("Frame", {
                Transparency = 0.5,
                BorderSizePixel = 0,
                ZIndex = 2,
                BackgroundColor3 = p6:GetColor("DropShadow"),
                Size = p3.Size:map(function(p10) -- line: 170
                    return UDim2.new(0, 1, 0, p10.Y)
                end),
                Position = UDim2.fromOffset(0, 26)
            })
        })
    end)
end

local function DataChartItems(p11) -- line: 180
    -- upvalues: Roact (copy), DataChartItem (copy)
    local t8 = {}
    local n1 = 0

    for _, v11 in p11.Arcs do
        n1 -= v11.Percent
        t8[n1] = Roact.createElement(DataChartItem, {
            Arc = v11,
            RemoteData = v11.RemoteData,
            ScrollBarChanged = p11.ScrollBarChanged
        })
    end

    return Roact.createFragment(t8)
end

return DataChartItems
