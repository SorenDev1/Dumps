-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, KeyboardKeycodes = out.ButtonComponent, out.ColorUtil, out.KeyboardKeycodes
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local UserInputService, Workspace = services.UserInputService, services.Workspace
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), KeyboardKeycodes (copy), src (copy), UserInputService (copy), Workspace (copy), Theme (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v2, v3 = useState(p1.Keybind)
    local v4, v5 = useState(false)
    local v6 = useValue(-1)
    local v7 = useValue(nil)
    local v8 = useValue(nil)

    local function v9() -- line: 22
        -- upvalues: v7 (copy), v8 (copy)
        local value = v7.value

        if value ~= nil then
            value:Disconnect()
        end

        v7.value = nil

        if v8.value ~= nil then
            task.cancel(v8.value)
        end

        v8.value = nil
    end

    useEffect(function() -- line: 33
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v8 (copy)
        local value = v7.value

        if value ~= nil then
            value:Disconnect()
        end

        v7.value = nil

        if v8.value ~= nil then
            task.cancel(v8.value)
        end

        v8.value = nil
        v3(p1.Keybind)
        v5(false)
    end, { p1.Keybind })
    useEffect(function() -- line: 38
        -- upvalues: v9 (copy)
        return v9
    end, {})

    local t1 = {}
    local v10 = #t1
    local t2 = {
        BackgroundTransparency = 0.18,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v11, v12 in FrameProps do
            t2[v11] = v12
        end
    end

    local t3 = {}
    local v13 = #t3
    local t4 = {
        Size = UDim2.new(1, 0, 1, 0)
    }

    t4.Text = if v4 then "Choose your key" else tostring(if v2 == nil then v2 else v2.Name)
    t4.TextScaled = true
    t4.RichText = true
    t4.Font = "ArialBold"
    t4.TextColor3 = ColorUtil.WHITE
    t4.BackgroundColor3 = Theme.backgroundTertiary
    t4.BackgroundTransparency = 0.18
    t4.BorderSizePixel = p1.IsInvalid and 3 or 0
    t4.BorderColor3 = if p1.IsInvalid then Theme.backgroundError else nil
    t4.AutoLocalize = false

    t4[src.Event.MouseButton1Up] = function(_) -- line: 105
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), KeyboardKeycodes (copy), UserInputService (copy), Workspace (copy)
        if v4 then
            return nil
        end

        v5(true)
        v6.value = Workspace:GetServerTimeNow()
        v8.value = task.delay(0.001, function() -- line: 112
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v8 (copy), KeyboardKeycodes (copy), UserInputService (copy)
            v8.value = nil

            local InputEnded = UserInputService.InputEnded
            local v15

            v7.value = InputEnded:Once(function(p4) -- line: 48
                -- upvalues: v15 (copy), p1 (copy), v3 (copy), v5 (copy), v7 (copy), v8 (copy), KeyboardKeycodes (copy)
                v7.value = nil

                local v16 = p4.UserInputType == Enum.UserInputType.Keyboard

                if v16 then
                    local v17 = p1.AllowedKeycodes or KeyboardKeycodes
                    local KeyCode = p4.KeyCode

                    v16 = table.find(v17, KeyCode) ~= nil
                end

                if v16 then
                    local KeyCode = p4.KeyCode
                    local value = v7.value

                    if value ~= nil then
                        value:Disconnect()
                    end

                    v7.value = nil

                    if v8.value ~= nil then
                        task.cancel(v8.value)
                    end

                    v8.value = nil
                    v5(false)
                    p1.UpdateProfileDataKeybind(KeyCode)
                    v3(KeyCode)

                    if v15 ~= nil then
                        v15()
                    end
                end

                v5(false)
            end)
        end)
    end

    t4[src.Event.InputEnded] = function(_, p6) -- line: 117
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), Workspace (copy)
        if not v4 or p6.UserInputType ~= Enum.UserInputType.MouseButton1 and p6.UserInputType ~= Enum.UserInputType.MouseButton2 and p6.UserInputType ~= Enum.UserInputType.MouseButton3 then
            return nil
        end

        local AllowedKeycodes = p1.AllowedKeycodes

        if AllowedKeycodes then
            local AllowedKeycodes2 = p1.AllowedKeycodes
            local UserInputType = p6.UserInputType

            AllowedKeycodes = table.find(AllowedKeycodes2, UserInputType) == nil
        end

        if AllowedKeycodes or Workspace:GetServerTimeNow() - v6.value < 0.001 then
            return nil
        end

        local UserInputType = p6.UserInputType
        local value = v7.value

        if value ~= nil then
            value:Disconnect()
        end

        v7.value = nil

        if v8.value ~= nil then
            task.cancel(v8.value)
        end

        v8.value = nil
        v5(false)
        p1.UpdateProfileDataKeybind(UserInputType)
        v3(UserInputType)
    end

    t3[v13 + 1] = src.createElement("TextButton", t4, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })

    local IsInvalid = p1.IsInvalid

    if IsInvalid then
        local t5 = {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0.27)
        }

        if p1.IsInvalid.overlappedActions then
            local overlappedActions = p1.IsInvalid.overlappedActions

            if overlappedActions ~= nil then
                overlappedActions = table.concat(overlappedActions, ", ")
            end

            t5.Text = "Overlapping with " .. overlappedActions
        else
            t5.Text = "Invalid"
        end

        t5.TextColor3 = ColorUtil.WHITE
        t5.BackgroundColor3 = ColorUtil.BLACK
        t5.BackgroundTransparency = 0.4
        t5.BorderSizePixel = 0
        t5.TextScaled = true
        IsInvalid = src.createFragment({
            InvalidMessage = src.createElement("TextLabel", t5, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0),
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                })
            })
        })
    end

    if IsInvalid then
        t3[v13 + 2] = IsInvalid
    end

    t1[v10 + 1] = src.createElement("Frame", t2, t3)
    t1[v10 + 2] = src.createElement(ButtonComponent, {
        Text = "Reset",
        Size = UDim2.fromScale(0.3, 0.65),
        OnClick = function() -- OnClick | line: 192
            -- upvalues: p1 (copy), v5 (copy), v7 (copy), v8 (copy)
            local value = v7.value

            if value ~= nil then
                value:Disconnect()
            end

            v7.value = nil

            if v8.value ~= nil then
                task.cancel(v8.value)
            end

            v8.value = nil
            v5(false)
            p1.ResetKeybind()
        end,
        BackgroundColor3 = Theme.backgroundSecondary
    })

    return src.createFragment(t1)
end

return {
    SettingKeybindSelect = src2.new(src)(v1)
}
