-- https://lua.expert

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Packages = require(script.Parent.Parent.Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local ChartResize = Roact.Component:extend("ChartResize")

function ChartResize.init(p1) -- line: 13
    -- upvalues: RunService (copy), UserInputService (copy), GuiService (copy), Packages (copy), Roact (copy)
    local v1, v2 = Roact.createBinding(UDim2.fromOffset(650, 290))

    p1.Size = v1
    p1.SetSize = v2

    if Packages.IsPlugin then
        return
    end

    p1.Connections = {}

    local MouseIcon = UserInputService.MouseIcon
    local connection
    local v3 = false
    local v4 = false
    local t1 = {
        SizeWE = "rbxassetid://18699453492",
        SizeNS = "rbxassetid://18700045701",
        SizeAll = "rbxassetid://18700129047"
    }

    function p1.AddIcon(p2) -- line: 29
        -- upvalues: MouseIcon (ref), v3 (ref), v4 (ref), t1 (copy), UserInputService (copy)
        if v4 or v3 == p2 then
            return
        end

        if v3 == false then
            MouseIcon = UserInputService.MouseIcon
        end

        v3 = p2
        UserInputService.MouseIcon = t1[p2]
    end

    function p1.RemoveIcon() -- line: 40
        -- upvalues: MouseIcon (ref), v3 (ref), v4 (ref), UserInputService (copy)
        if not v4 and v3 then
            v3 = false
            UserInputService.MouseIcon = MouseIcon
        end
    end

    function p1.SetSizeTarget(p3) -- line: 50
        -- upvalues: p1 (copy), v3 (ref), RunService (copy), UserInputService (copy), GuiService (copy)
        if not p3 then
            return
        end

        for _, v6 in p1.Connections do
            v6:Disconnect()
        end

        table.clear(p1.Connections)
        table.insert(p1.Connections, RunService.RenderStepped:Connect(function() -- line: 60
            -- upvalues: p3 (copy), p1 (copy), UserInputService (copy), GuiService (copy)
            local GuiInset = GuiService:GetGuiInset()
            local MouseLocation = UserInputService:GetMouseLocation()
            local v8 = p3.AbsolutePosition + GuiInset
            local AbsoluteSize = p3.AbsoluteSize
            local v9 = v8.Y + AbsoluteSize.Y + 8
            local v10 = v8.X + AbsoluteSize.X

            if MouseLocation.X < v8.X - 8 or v10 < MouseLocation.X or MouseLocation.Y < v8.Y or v9 < MouseLocation.Y then
                p1.RemoveIcon()
            else
                local v11 = MouseLocation.Y > v9 - 8 and MouseLocation.Y < v9 + 8
                local v12 = MouseLocation.X < v8.X + 8 and MouseLocation.X > v8.X - 8

                if v11 or v12 then
                    local v13 = if not v11 then "SizeWE" elseif v12 then "SizeAll" else "SizeNS"

                    p1.AddIcon(v13)
                else
                    p1.RemoveIcon()
                end
            end
        end))
        table.insert(p1.Connections, UserInputService.InputBegan:Connect(function(p4) -- line: 87
            -- upvalues: p1 (copy), v3 (ref)
            if p4.UserInputType == Enum.UserInputType.MouseButton1 and v3 then
                p1.StartResizing()
            end
        end))
        table.insert(p1.Connections, UserInputService.InputEnded:Connect(function(p5) -- line: 92
            -- upvalues: p1 (copy)
            if p5.UserInputType == Enum.UserInputType.MouseButton1 then
                p1.StopResizing()
            end
        end))
    end

    function p1.StartResizing() -- line: 99
        -- upvalues: p1 (copy), connection (ref), v3 (ref), v4 (ref), RunService (copy), UserInputService (copy)
        if v4 then
            return
        end

        v4 = true

        local v16 = p1.Size:getValue()
        local MouseLocation = UserInputService:GetMouseLocation()
        local v17 = Vector2.new(MouseLocation.X, MouseLocation.Y)

        connection = RunService.RenderStepped:Connect(function() -- line: 110
            -- upvalues: v16 (copy), v17 (copy), p1 (copy), v3 (ref), UserInputService (copy)
            local v18 = UserInputService:GetMouseLocation() - v17

            if v3 == "SizeNS" then
                v18 *= Vector2.new(0, 1)
            elseif v3 == "SizeWE" then
                v18 *= Vector2.new(1, 0)
            end

            local v22 = UDim2.fromOffset(math.max(v16.X.Offset - v18.X, 300), (math.max(v16.Y.Offset + v18.Y, 100)))

            p1.SetSize(v22)
        end)
    end

    function p1.StopResizing() -- line: 126
        -- upvalues: p1 (copy), connection (ref), v4 (ref)
        if not v4 then
            return
        end

        v4 = false
        p1.RemoveIcon()
        connection:Disconnect()
        connection = nil
    end
end

function ChartResize.render(p6) -- line: 140
    -- upvalues: Roact (copy)
    return Roact.oneChild(p6.props[Roact.Children])({
        UISize = p6.Size,
        StartResizing = p6.StartResizing,
        StopResizing = p6.StopResizing,
        AddIcon = p6.AddIcon,
        RemoveIcon = p6.RemoveIcon,
        SetSizeTarget = p6.SetSizeTarget
    })
end

function ChartResize.willUnmount(p7) -- line: 152
    if p7.StopResizing then
        p7.StopResizing()
    end

    if p7.Connections then
        for _, v23 in p7.Connections do
            v23:Disconnect()
        end

        table.clear(p7.Connections)
    end
end

local function ChartResizeInit(p8) -- line: 166
    -- upvalues: Roact (copy), ChartResize (copy)
    return Roact.createElement(ChartResize, {}, {
        PacketChart = p8
    })
end

return ChartResizeInit
