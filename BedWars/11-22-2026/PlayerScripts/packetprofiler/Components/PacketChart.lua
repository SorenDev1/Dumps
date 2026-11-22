-- https://lua.expert

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ParentParent = script.Parent.Parent
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local Signal = require(Packages.Directory.Signal)
local PacketSizeCounter = require(Packages.Directory.PacketSizeCounter)
local StudioTheme = require(Components.StudioTheme)
local PacketCircleArcs = require(Components.PacketCircleArcs)
local PacketChartItems = require(Components.PacketChartItems)
local ChartResize = require(Components.ChartResize)
local TableToSyntaxString = require(Modules.TableToSyntaxString)
local v1 = not RunService:IsRunning()
local n1 = 0

local function GetRemoteColor() -- line: 29
    -- upvalues: n1 (ref)
    n1 = (n1 + 0.6180339887498949) % 1

    return (Color3.fromHSV(n1, 0.5, 0.95))
end

local v2 = ReplicatedStorage:FindFirstChild("RemoteName.profiler", true)
local v3

if v2 == nil then
    local connection

    connection = ReplicatedStorage.DescendantAdded:Connect(function(p1) -- line: 41
        -- upvalues: v3 (ref), connection (ref)
        if p1.Name == "RemoteName.profiler" then
            assert(typeof(require(p1)) == "function", "Return of RemoteName.profiler must be a function")
            v3 = require(p1)
            connection:Disconnect()
        end
    end)
else
    assert(typeof(require(v2)) == "function", "Return of RemoteName.profiler must be a function")
    v3 = require(v2)
end

local function GetRemoteData(p2, ...) -- line: 53
    -- upvalues: v3 (ref)
    local v6 = v3 and v3(p2, ...)

    if v6 then
        return v6
    end

    local Name = p2.Name

    return (("%*.%*"):format(p2.Parent, Name))
end

local PacketChart = Roact.Component:extend("PacketChart")

function PacketChart.init(p3) -- line: 65
    -- upvalues: Roact (copy), Signal (copy)
    p3.ArcsUpdated = Signal.new()

    local v7, v8 = Roact.createBinding(false)

    p3.ChartEnabled = v7
    p3.SetChartEnabled = v8

    local v9, v10 = Roact.createBinding({
        Size = 0,
        Visible = false
    })

    p3.ScrollBarChanged = v9
    p3.SetScrollBarChanged = v10
    p3.OpenRemoteData = Signal.new()
    p3:setState({
        Arcs = {}
    })
end

function PacketChart.didMount(p4) -- line: 80
    -- upvalues: PacketSizeCounter (copy), TableToSyntaxString (copy), n1 (ref), GetRemoteData (copy)
    p4.props.Signals.ProfilerFrameSelected:Connect(function(p5) -- line: 81
        -- upvalues: p4 (copy), PacketSizeCounter (copy), TableToSyntaxString (copy), n1 (ref), GetRemoteData (copy)
        local t1 = {}

        for _, v11 in p5.Packets do
            local v12 = GetRemoteData(v11.Remote, unpack(v11.RawData))
            local Size = v11.Size

            if typeof(v12) == "string" then
                if not t1[v12] then
                    t1[v12] = {
                        Size = 0,
                        Data = {}
                    }
                end

                t1[v12].Size += Size

                local v13 = #t1[v12].Data + 1

                t1[v12].Data[v13] = {
                    Name = ("Remote call %*:"):format(v13),
                    Packet = ("%*"):format(v11.Data and TableToSyntaxString(v11.Data) or "[None]")
                }
            else
                local t3 = {}
                local n2 = 0

                for v14, v15 in v12 do
                    local v16 = PacketSizeCounter.GetPacketSize({
                        RemoteType = "RemoteEvent",
                        RunContext = v11.RunContext,
                        PacketData = v15.Arguments
                    }) - PacketSizeCounter.BaseRemoteOverhead

                    if v11.RunContext == "Client" then
                        v16 -= PacketSizeCounter.ClientToServerOverhead
                    end

                    t3[v14] = v16
                    n2 += v16
                end

                for v17, v18 in v12 do
                    local Name = v18.Name

                    if not t1[Name] then
                        t1[Name] = {
                            Size = 0,
                            Data = {}
                        }
                    end

                    t1[Name].Size += t3[v17] / n2 * Size

                    local v19 = #t1[Name].Data + 1

                    t1[Name].Data[v19] = {
                        Name = v18.Name,
                        Packet = TableToSyntaxString(v18.Arguments, true)
                    }
                end
            end
        end

        local t4 = {}
        local TotalSize = p5.TotalSize

        for v20, v21 in t1 do
            local v22 = v21.Size / TotalSize

            n1 = (n1 + 0.6180339887498949) % 1

            local v23 = Color3.fromHSV(n1, 0.5, 0.95)

            table.insert(t4, {
                Name = v20,
                DataSize = v21.Size,
                Percent = v22 * 100,
                Color = v23,
                RemoteData = v21.Data
            })
        end

        table.sort(t4, function(p6, p7) -- line: 158
            return p6.Percent > p7.Percent
        end)
        p4:setState({
            Arcs = t4
        })
    end)
    p4.props.Signals.ProfilerPaused:Connect(function(p8) -- line: 166
        -- upvalues: p4 (copy)
        p4.SetChartEnabled(p8)
    end)
    p4.props.OnEnabled:Connect(function(p9) -- line: 169
        -- upvalues: p4 (copy)
        p4.SetChartEnabled(p9)
    end)
end

function PacketChart.render(p10) -- line: 174
    -- upvalues: Components (copy), Packages (copy), Roact (copy), StudioTheme (copy), PacketCircleArcs (copy), PacketChartItems (copy), ChartResize (copy), v1 (copy)
    return Roact.createElement(Packages.IsPlugin and require(Components.StudioWidget) or "ScreenGui", ({
        Plugin = {
            WidgetId = "PacketChart",
            WidgetTitle = "Packet Chart",
            InitialDockState = Enum.InitialDockState.Float,
            Enabled = p10.props.Enabled,
            OnEnabled = p10.props.OnEnabled,
            DefaultSize = Vector2.new(350, 200),
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            MinimumSize = Vector2.new(300, 100)
        },
        Client = {
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            Enabled = p10.ChartEnabled,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        }
    })[if Packages.IsPlugin then "Plugin" else "Client"], {
        Holder = StudioTheme(function(p11) -- line: 193
            -- upvalues: p10 (copy), Packages (copy), Roact (copy), PacketCircleArcs (copy), PacketChartItems (copy), ChartResize (copy), v1 (copy)
            return ChartResize(function(p12) -- line: 194
                -- upvalues: p11 (copy), p10 (copy), Packages (copy), Roact (copy), PacketCircleArcs (copy), PacketChartItems (copy), v1 (copy)
                return Roact.createElement("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Packages.IsPlugin and Vector2.new() or Vector2.new(1, 0),
                    Position = Packages.IsPlugin and UDim2.new() or UDim2.new(1, 0, 0, 61),
                    Size = Packages.IsPlugin and UDim2.fromScale(1, 1) or p12.UISize,
                    [Roact.Ref] = not Packages.IsPlugin and p12.SetSizeTarget or nil
                }, {
                    Background = Roact.createElement("Frame", {
                        BorderSizePixel = 0,
                        ZIndex = 0,
                        BackgroundColor3 = p11:GetColor("MainBackground"),
                        Size = UDim2.fromScale(1, 1)
                    }, {
                        Notches = Roact.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            Image = "rbxassetid://18701486909",
                            ImageTransparency = 0.5,
                            AnchorPoint = Vector2.new(0, 1),
                            ImageColor3 = p11:GetColor("BrightText"),
                            Position = UDim2.fromScale(0, 1),
                            Size = UDim2.fromOffset(16, 16)
                        })
                    }),
                    UIStroke = Roact.createElement("UIStroke", {
                        Thickness = 1,
                        Color = p11:GetColor("DropShadow")
                    }),
                    BackgroundCircle = Roact.createElement("Frame", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(100, 100),
                        Visible = not v1,
                        Position = UDim2.fromOffset(8, 8)
                    }, {
                        BackgroundUI = Roact.createElement("Frame", {
                            BackgroundColor3 = p11:GetColor("ScrollBarBackground"),
                            Size = UDim2.fromScale(1, 1),
                            Visible = #p10.state.Arcs > 0
                        }, {
                            UIStroke = Roact.createElement("UIStroke", {
                                Transparency = 0.5,
                                Color = p11:GetColor("DropShadow"),
                                LineJoinMode = Enum.LineJoinMode.Round
                            }),
                            UICorner = Roact.createElement("UICorner", {
                                CornerRadius = UDim.new(0, 4)
                            })
                        }),
                        PacketCircle = Roact.createElement(PacketCircleArcs, {
                            Arcs = p10.state.Arcs,
                            PluginMouse = p10.props.PluginMouse
                        })
                    }),
                    DataList = Roact.createElement("ScrollingFrame", {
                        BackgroundColor3 = p11:GetColor("MainBackground"),
                        Size = UDim2.new(1, -121, 1, -1),
                        Position = UDim2.new(1, -1, 0, 0),
                        AnchorPoint = Vector2.new(1, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Visible = not v1,
                        ZIndex = 2,
                        BottomImage = "rbxassetid://5234388158",
                        MidImage = "rbxassetid://5234388158",
                        TopImage = "rbxassetid://5234388158",
                        ScrollBarImageColor3 = p11:GetColor("Light"),
                        ScrollBarThickness = 10,
                        [Roact.Change.AbsoluteCanvasSize] = function(p13) -- line: 265
                            -- upvalues: p10 (copy)
                            p10.SetScrollBarChanged({
                                Size = p13.AbsoluteSize.Y,
                                Visible = p13.AbsoluteSize.Y < p13.AbsoluteCanvasSize.Y
                            })
                        end,
                        [Roact.Change.AbsoluteSize] = function(p14) -- line: 271
                            -- upvalues: p10 (copy)
                            p10.SetScrollBarChanged({
                                Size = p14.AbsoluteSize.Y,
                                Visible = p14.AbsoluteSize.Y < p14.AbsoluteCanvasSize.Y
                            })
                        end
                    }, {
                        UIListLayout = Roact.createElement("UIListLayout", {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            [Roact.Change.AbsoluteContentSize] = function(p15) -- line: 283
                                p15.Parent.CanvasSize = UDim2.fromOffset(0, p15.AbsoluteContentSize.Y)
                            end
                        }),
                        Items = Roact.createElement(PacketChartItems, {
                            Arcs = p10.state.Arcs,
                            ScrollBarChanged = p10.ScrollBarChanged
                        }),
                        UIPadding = Roact.createElement("UIPadding", {
                            PaddingTop = UDim.new(0, 8),
                            PaddingBottom = UDim.new(0, 8)
                        })
                    }),
                    EditModeNotifier = Roact.createElement("TextLabel", {
                        AutoLocalize = false,
                        BackgroundTransparency = 1,
                        Text = "Start session to begin",
                        TextSize = 20,
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        TextColor3 = p11:GetColor("WarningText"),
                        Font = Enum.Font.SourceSans,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Visible = v1
                    }),
                    ScrollBarOutline = Roact.createElement("Frame", {
                        BorderSizePixel = 0,
                        BackgroundColor3 = p11:GetColor("ScrollBarBackground"),
                        Size = p10.ScrollBarChanged:map(function(p16) -- line: 313
                            return UDim2.fromOffset(12, p16.Size)
                        end),
                        Position = UDim2.new(1, 0, 0, 0),
                        AnchorPoint = Vector2.new(1, 0),
                        Visible = p10.ScrollBarChanged:map(function(p17) -- line: 318
                            return p17.Visible
                        end)
                    })
                })
            end)
        end)
    })
end

return PacketChart
