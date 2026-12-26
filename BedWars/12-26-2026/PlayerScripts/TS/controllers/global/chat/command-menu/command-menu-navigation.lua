-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, UserInputService = services.GuiService, services.UserInputService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "CommandMenuNavigation"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 20
    p1.root = p2
    p1.targets = {}
    p1.destroyed = false
end

function self.destroy(p3) -- line: 25
    -- upvalues: GuiService (copy), UserInputService (copy)
    p3.destroyed = true

    local v3 = p3.root:getValue()
    local SelectedObject = GuiService.SelectedObject

    if v3 and SelectedObject and (SelectedObject == v3 or SelectedObject:IsDescendantOf(v3)) then
        GuiService.SelectedObject = nil
    end

    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if v3 and (if FocusedTextBox == nil then FocusedTextBox else FocusedTextBox:IsDescendantOf(v3)) then
        FocusedTextBox:ReleaseFocus()
    end

    table.clear(p3.targets)
    p3.activeOrder = nil
end

function self.register(p4, p5, p6) -- line: 47
    p4.targets[p5] = p6

    return function() -- line: 52
        -- upvalues: p4 (copy), p5 (copy), p6 (copy)
        if p4.targets[p5] == p6 then
            p4.targets[p5] = nil
        end
    end
end

function self.setActive(p7, p8) -- line: 62
    p7.activeOrder = p8
end

function self.focus(p9, p10, p11) -- line: 65
    -- upvalues: Flamework (copy), UILayers (copy), GuiService (copy), UserInputService (copy)
    local v4 = p11

    if p11 == nil then
        v4 = true
    end

    task.defer(function() -- line: 69
        -- upvalues: v4 (ref), p9 (copy), p10 (copy), Flamework (copy), UILayers (copy), GuiService (copy), UserInputService (copy)
        if p9.destroyed then
            return nil
        end

        local v5 = p9.root:getValue()
        local v6 = p9.targets[p10]
        local v7 = if v6 == nil then v6 else v6.ref:getValue()

        if not (if v5 == nil then v5 else v5.Parent) or not v7 or not v6 or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isLayerOpen(UILayers.OVERLAY) then
            return nil
        end

        local FocusedTextBox = UserInputService:GetFocusedTextBox()

        if FocusedTextBox ~= nil then
            FocusedTextBox:ReleaseFocus()
        end

        p9.activeOrder = p10
        GuiService.SelectedObject = v7

        local Parent = v7.Parent

        while Parent and Parent ~= v5 do
            if Parent:IsA("ScrollingFrame") then
                local v8 = v7.AbsolutePosition.Y - Parent.AbsolutePosition.Y + Parent.CanvasPosition.Y
                local v9 = v8 + v7.AbsoluteSize.Y
                local v10 = Parent.CanvasPosition.Y + Parent.AbsoluteWindowSize.Y

                if v8 < Parent.CanvasPosition.Y then
                    Parent.CanvasPosition = Vector2.new(0, v8)
                elseif v10 < v9 then
                    Parent.CanvasPosition = Vector2.new(0, v9 - Parent.AbsoluteWindowSize.Y)
                end

                break
            end

            Parent = Parent.Parent
        end

        if v7:IsA("TextBox") then
            v7:CaptureFocus()
        elseif v4 then
            local onFocus = v6.onFocus

            if onFocus ~= nil then
                onFocus()
            end
        end
    end)
end

function self.move(p12, p13, p14) -- line: 124
    local t4 = {}
    local v11 = #t4

    for v12, v13 in p12.targets do
        v11 += 1
        t4[v11] = { v12, v13 }
    end

    local function v14(p15) -- line: 131
        return p15[1]
    end

    local v16 = table.create(#t4)

    for v17, v18 in t4 do
        local _ = v17 - 1

        v16[v17] = v18[1]
    end

    local function v19(p16, p17) -- line: 141
        return p16 < p17
    end

    table.sort(v16, v19)

    local v20 = (table.find(v16, p13) or 0) - 1
    local v21 = v16[v20 + p14 + 1]

    if v20 >= 0 and v21 ~= nil then
        p12:focus(v21)
    end
end

function self.handleInput(p18, p19, p20) -- line: 153
    -- upvalues: Flamework (copy), UILayers (copy), GuiService (copy), UserInputService (copy)
    if p18.destroyed then
        return nil
    end

    local v22 = p18.root:getValue()

    if not v22 or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isLayerOpen(UILayers.OVERLAY) then
        return nil
    end

    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if FocusedTextBox and not FocusedTextBox:IsDescendantOf(v22) then
        return nil
    end

    local v23 = FocusedTextBox or GuiService.SelectedObject
    local t5 = {}
    local v24 = #t5

    for v25, v26 in p18.targets do
        v24 += 1
        t5[v24] = { v25, v26 }
    end

    local v27

    for v28, v29 in t5 do
        local _ = v28 - 1

        if v29[2].ref:getValue() == v23 == true then
            v27 = v29
            break
        end

        v27 = nil
    end

    if v27 ~= nil then
        v27 = v27[1]
    end

    if v27 == nil or not FocusedTextBox and v27 ~= p18.activeOrder then
        return nil
    end

    local v30 = p18.targets[v27]

    if p19.KeyCode ~= Enum.KeyCode.Up and p19.KeyCode ~= Enum.KeyCode.Down then
        if not FocusedTextBox and not p20 and (p19.KeyCode == Enum.KeyCode.Return or p19.KeyCode == Enum.KeyCode.KeypadEnter) then
            v30.onSubmit()
        end
    else
        local v31 = if p19.KeyCode == Enum.KeyCode.Up then -1 else 1

        if v30.onMove then
            v30.onMove(v31)
        else
            p18:move(v27, v31)
        end
    end
end

return {
    CommandMenuNavigation = self
}
