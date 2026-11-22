-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ButtonComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ButtonComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ButtonComponent (copy), KnitClient (copy), src (copy), UserInputService (copy), Theme (copy)
    local useValue, useEffect = p2.useValue, p2.useEffect
    local v2 = useValue(src.createRef())
    local v3 = useValue(true)
    local v4 = useValue(false)

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), v4 (copy), KnitClient (copy)
        return function() -- line: 16
            -- upvalues: v3 (copy), v4 (copy), KnitClient (copy)
            v3.value = false

            if v4.value then
                KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
            end
        end
    end, {})

    local function v5(p3) -- line: 23
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), KnitClient (copy), UserInputService (copy)
        p1.navigation:setActive(p1.order)
        v4.value = true
        KnitClient.Controllers.AutoCompleteDropdownController:openAutoCompleteDropdownMenu(p1.items, p1.describeItem or function(p4) -- line: 26
            return {
                displayName = if #p4 > 0 then p4 else "None"
            }
        end, function(p5) -- line: 30
            -- upvalues: p3 (copy), p1 (copy), v3 (copy), v4 (copy), UserInputService (copy)
            v4.value = false

            if not v3.value then
                return nil
            end

            if p5 ~= nil then
                p1.onChanged(p5)
            end

            if p3 or UserInputService:GetLastInputType() == Enum.UserInputType.Keyboard then
                if p5 ~= nil then
                    p1.navigation:move(p1.order, 1)
                else
                    p1.navigation:focus(p1.order, false)
                end
            end
        end, {
            backgroundTransparency = 0,
            placeholderText = p1.placeholder,
            onNavigateBack = function() -- onNavigateBack | line: 48
                -- upvalues: p1 (copy)
                return p1.navigation:move(p1.order, -1)
            end
        })
    end

    useEffect(function() -- line: 53
        -- upvalues: p1 (copy), v2 (copy), v5 (copy)
        return p1.navigation:register(p1.order, {
            ref = v2.value,
            onFocus = function() -- onFocus | line: 56
                -- upvalues: v5 (copy)
                return v5(true)
            end,
            onSubmit = function() -- onSubmit | line: 59
                -- upvalues: v5 (copy)
                return v5(true)
            end
        })
    end, { p1 })

    local t2 = {
        [src.Ref] = v2.value
    }
    local height = p1.height

    if height == nil then
        height = 42
    end

    t2.Size = UDim2.new(1, 0, 0, height)
    t2.LayoutOrder = p1.layoutOrder
    t2.BackgroundColor3 = Theme.interactionPrimary
    t2.CornerRadius = UDim.new(0, 6)
    t2.Text = p1.text
    t2.TextSize = 16

    t2.OnClick = function() -- line: 77
        -- upvalues: v5 (copy)
        return v5(false)
    end

    return src.createElement(ButtonComponent, t2)
end

return {
    CommandMenuDropdown = src2.new(src)(v1)
}
