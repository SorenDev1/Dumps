-- https://lua.expert

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ParentParent = script.Parent.Parent
local Components, Modules = ParentParent.Components, ParentParent.Modules
local Packages = require(Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local PacketSizeCounter = require(Packages.Directory.PacketSizeCounter)
local StudioTheme = require(Components.StudioTheme)
local CircularBuffer = require(Modules.CircularBuffer)
local PacketFrame = require(Components.PacketFrame)
local GuiInset = GuiService:GetGuiInset()
local PacketFrames = Roact.Component:extend("PacketFrames")
local v1 = not RunService:IsRunning()
local v2 = if RunService:IsClient() then "OnClientEvent" else "OnServerEvent"
local v3 = ReplicatedStorage:FindFirstChild("RemoteFunctionEvent.profiler", true)

function PacketFrames.init(p1) -- line: 31
    -- upvalues: RunService (copy), Roact (copy), PacketSizeCounter (copy), CircularBuffer (copy), GuiInset (copy), PacketFrames (copy), v1 (copy)
    p1.Cleanup = {}
    p1.ProfilerBackgroundRef = Roact.createRef()
    p1.Enabled = not v1
    p1.PacketFrames = CircularBuffer.new(256)
    p1:setState({
        PacketFrames = PacketFrames
    })

    local v4, v5 = Roact.createBinding(p1.PacketFrames)

    p1.PacketsChanged = v4
    p1.SetPacketsChanged = v5

    function p1.RemoteCallback(p2, p3, ...) -- line: 43
        -- upvalues: p1 (copy), RunService (copy), PacketSizeCounter (copy)
        if p1.Enabled then
            local v6 = if RunService:IsClient() then PacketSizeCounter.GetPacketSize({
                RunContext = "Client",
                RemoteType = p2.ClassName,
                PacketData = {
                    p3,
                    ...
                }
            }) else PacketSizeCounter.GetPacketSize({
                RunContext = "Server",
                RemoteType = p2.ClassName,
                PacketData = { ... }
            })

            p1.CurrentFrame.TotalSize += v6
            table.insert(p1.CurrentFrame.Packets, {
                Remote = p2,
                Data = RunService:IsClient() and {
                    p3,
                    ...
                } or { ... },
                RawData = {
                    p3,
                    ...
                },
                Size = v6,
                RunContext = RunService:IsClient() and "Client" or "Server"
            })
        end
    end

    function p1.InputBegan(_, p5) -- line: 73
        -- upvalues: p1 (copy), GuiInset (copy)
        if p5.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end

        local v7 = p1.UpdateMouseData(p5.Position.X, p5.Position.Y + GuiInset.Y, true)

        if v7 then
            p1.props.Signals.ProfilerFrameSelected:Fire(v7)
        end

        p1.props.OnPacketProfilerPaused:Fire(true)
    end

    local v8, v9 = Roact.createBinding(Vector2.new(0, 0))

    p1.MousePosition = v8
    p1.SetMousePosition = v9

    local v10, v11 = Roact.createBinding(false)

    p1.MouseOver = v10
    p1.SetMouseOver = v11

    local t2 = {
        Selected = false,
        Index = 0,
        TotalSize = 0,
        Packets = {}
    }
    local v12, v13 = Roact.createBinding(t2)

    p1.SelectedFrameData = v12
    p1.SetSelectedFrameData = v13

    local v14, v15 = Roact.createBinding(t2)

    p1.MouseFrameData = v14
    p1.SetMouseFrameData = v15

    function p1.UpdateMouseData(p6, p7, p8) -- line: 96
        -- upvalues: p1 (copy), t2 (copy)
        p1.SetMousePosition(Vector2.new(p6, p7))

        local v17 = 256 - math.floor(p6 / (p1.ProfilerBackgroundRef:getValue().AbsoluteSize.X * 0.00390625))
        local v18 = p6 > 0 and p1.PacketFrames[v17] or nil

        if not v18 then
            p1.SetMouseFrameData(t2)

            return v18
        end

        local t3 = {
            Selected = p8,
            Index = v17,
            TotalSize = v18.TotalSize,
            Packets = v18.Packets
        }

        if p8 then
            p1.SetSelectedFrameData(t3)
        end

        p1.SetMouseFrameData(t3)

        return v18
    end

    function p1.MouseEnter(_, p10, p11) -- line: 126
        -- upvalues: p1 (copy), v1 (copy)
        if not v1 then
            p1.UpdateMouseData(p10, p11, false)
            p1.SetMouseOver(true)
        end
    end

    function p1.MouseMoved(_, p13, p14) -- line: 134
        -- upvalues: p1 (copy), v1 (copy)
        if not v1 then
            p1.UpdateMouseData(p13, p14, false)
        end
    end

    function p1.MouseLeave(_) -- line: 141
        -- upvalues: p1 (copy), v1 (copy)
        if not v1 then
            p1.UpdateMouseData(-1, -1, false)
            p1.SetMouseOver(false)
        end
    end

    local v19, v20 = Roact.createBinding(Vector2.zero)

    p1.TooltipSize = v19
    p1.SetTooltipSize = v20
end

function PacketFrames.didMount(p16) -- line: 153
    -- upvalues: RunService (copy), ReplicatedStorage (copy), v1 (copy), v3 (ref), v2 (copy)
    if v1 then
        return
    end

    table.insert(p16.Cleanup, p16.props.OnPacketProfilerPaused:Connect(function(p17) -- line: 155
        -- upvalues: p16 (copy)
        p16.Enabled = not p17
    end))
    p16.CurrentFrame = {
        TotalSize = 0,
        Time = os.clock(),
        Packets = {}
    }
    task.spawn(function() -- line: 165
        -- upvalues: p16 (copy), RunService (copy), ReplicatedStorage (copy), v3 (ref), v2 (copy)
        for _, descendant in game:GetDescendants() do
            if descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent") then
                table.insert(p16.Cleanup, descendant[v2]:Connect(function(...) -- line: 168
                    -- upvalues: descendant (copy), p16 (copy)
                    p16.RemoteCallback(descendant, ...)
                end))
            end
        end

        table.insert(p16.Cleanup, game.DescendantAdded:Connect(function(p18) -- line: 174
            -- upvalues: p16 (copy), v2 (copy)
            if not (p18:IsA("RemoteEvent") or p18:IsA("UnreliableRemoteEvent")) then
                return
            end

            table.insert(p16.Cleanup, p18[v2]:Connect(function(...) -- line: 176
                -- upvalues: p18 (copy), p16 (copy)
                p16.RemoteCallback(p18, ...)
            end))
        end))

        if v3 ~= nil then
            table.insert(p16.Cleanup, v3.Event:Connect(p16.RemoteCallback))
        else
            local connection

            connection = ReplicatedStorage.DescendantAdded:Connect(function(p19) -- line: 183
                -- upvalues: connection (ref), p16 (copy), v3 (ref)
                if not p19:IsA("BindableEvent") or p19.Name ~= "RemoteFunctionEvent.profiler" then
                    return
                end

                v3 = p19
                table.insert(p16.Cleanup, v3.Event:Connect(p16.RemoteCallback))
                connection:Disconnect()
            end)
        end

        table.insert(p16.Cleanup, RunService.RenderStepped:Connect(function() -- line: 194
            -- upvalues: p16 (copy)
            if p16.Enabled then
                p16.PacketFrames:push(p16.CurrentFrame)
                p16.SetPacketsChanged(p16.PacketFrames)
                p16.CurrentFrame = {
                    TotalSize = 0,
                    Time = os.clock(),
                    Packets = {}
                }

                if p16.MouseOver:getValue() then
                    local v28 = p16.MousePosition:getValue()

                    p16.UpdateMouseData(v28.X, v28.Y, p16.SelectedFrameData:getValue().Selected)
                end
            end
        end))
    end)
end

function PacketFrames.willUnmount(p20) -- line: 216
    for _, v29 in p20.Cleanup do
        v29:Disconnect()
    end
end

function PacketFrames.render(p21) -- line: 222
    -- upvalues: Roact (copy), StudioTheme (copy), PacketFrame (copy), v1 (copy)
    local t4 = {}

    for i = 1, 256 do
        t4[i] = Roact.createElement(PacketFrame, {
            MaxFrames = 256,
            Index = i,
            PacketsChanged = p21.PacketsChanged,
            MaxFrameSize = p21.props.MaxFrameSize
        })
    end

    return Roact.createElement("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [Roact.Event.InputBegan] = p21.InputBegan,
        [Roact.Event.MouseEnter] = p21.MouseEnter,
        [Roact.Event.MouseMoved] = p21.MouseMoved,
        [Roact.Event.MouseLeave] = p21.MouseLeave,
        [Roact.Ref] = p21.ProfilerBackgroundRef
    }, {
        Frames = Roact.createFragment(t4),
        SelectedHighlight = Roact.createElement("Frame", {
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(0.00390625, 1),
            Position = p21.SelectedFrameData:map(function(p22) -- line: 249
                return UDim2.fromScale(1 - p22.Index / 256, 0)
            end),
            Visible = p21.SelectedFrameData:map(function(p23) -- line: 253
                return p23 and p23.Selected
            end),
            BackgroundColor3 = Color3.fromHex("#34ff30")
        }),
        FrameHighlight = Roact.createElement("Frame", {
            BackgroundTransparency = 0.25,
            ZIndex = 2,
            BorderSizePixel = 0,
            Size = p21.MouseFrameData:map(function(p24) -- line: 260
                -- upvalues: p21 (copy)
                local v31 = math.min(p24.TotalSize / p21.props.MaxFrameSize, 1)

                return UDim2.fromScale(0.00390625, v31)
            end),
            AnchorPoint = Vector2.new(0, 1),
            Position = p21.MouseFrameData:map(function(p25) -- line: 266
                return UDim2.fromScale(1 - p25.Index / 256, 1)
            end),
            Visible = p21.MouseFrameData:map(function(p26) -- line: 271
                return p26.Index ~= 0
            end),
            BackgroundColor3 = Color3.fromHex("#e8e8e8")
        }),
        FrameTooltip = StudioTheme(function(p27) -- line: 276
            -- upvalues: p21 (copy), Roact (copy)
            return Roact.createElement("Frame", {
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundColor3 = p27:GetColor("Dropdown"),
                BorderColor3 = p27:GetColor("Border"),
                Position = p21.MousePosition:map(function(p28) -- line: 281
                    -- upvalues: p21 (copy)
                    local CurrentCamera = workspace.CurrentCamera
                    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(0, 0)
                    local v32 = p21.TooltipSize:getValue()

                    return UDim2.fromOffset(math.min(p28.X, ViewportSize.X - v32.X), p28.Y + 12)
                end),
                Visible = p21.MouseOver,
                ZIndex = 2,
                [Roact.Change.AbsoluteSize] = function(p29) -- line: 293
                    -- upvalues: p21 (copy)
                    p21.SetTooltipSize(p29.AbsoluteSize)
                end,
                [Roact.Ref] = function(p30) -- line: 296
                    -- upvalues: p21 (copy)
                    if p30 then
                        p21.SetTooltipSize(p30.AbsoluteSize)
                    end
                end
            }, {
                UIListLayout = Roact.createElement("UIListLayout", {}),
                FrameLabel = Roact.createElement("TextLabel", {
                    AutoLocalize = false,
                    TextSize = 16,
                    BackgroundTransparency = 1,
                    Text = p21.MouseFrameData:map(function(p31) -- line: 305
                        return string.format("%d packets, %d bytes", #p31.Packets, p31.TotalSize)
                    end),
                    TextColor3 = p27:GetColor("BrightText"),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Font = Enum.Font.SourceSans,
                    Size = UDim2.fromOffset(200, 16)
                }),
                KBSent = Roact.createElement("TextLabel", {
                    AutoLocalize = false,
                    TextSize = 16,
                    BackgroundTransparency = 1,
                    Text = p21.MouseFrameData:map(function(p32) -- line: 318
                        return string.format("%.3f KB sent", p32.TotalSize / 1000)
                    end),
                    TextColor3 = p27:GetColor("BrightText"),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Font = Enum.Font.SourceSans,
                    Size = UDim2.fromOffset(200, 16)
                })
            })
        end),
        EditModeNotifier = StudioTheme(function(p33) -- line: 331
            -- upvalues: Roact (copy), v1 (copy)
            return Roact.createElement("TextLabel", {
                AutoLocalize = false,
                BackgroundTransparency = 1,
                Text = "Start session to begin",
                TextSize = 20,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = p33:GetColor("WarningText"),
                Font = Enum.Font.SourceSans,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                Visible = v1
            })
        end)
    })
end

return PacketFrames
