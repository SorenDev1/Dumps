-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ActionButton, GamepadAction = out.ActionButton, out.GamepadAction
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(p1, p2) -- line: 9
    -- upvalues: ActionButton (copy), GamepadAction (copy), src (copy), default (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v2, v3 = useState(0)
    local v4 = useValue(-1)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy)
        local AmountStoredTNT = p1.Drone:GetAttribute("AmountStoredTNT")

        if AmountStoredTNT == nil then
            AmountStoredTNT = 0
        end

        v3(AmountStoredTNT)

        local connection = p1.Drone:GetAttributeChangedSignal("AmountStoredTNT"):Connect(function() -- line: 22
            -- upvalues: p1 (copy), v3 (copy)
            local AmountStoredTNT = p1.Drone:GetAttribute("AmountStoredTNT")

            if AmountStoredTNT == nil then
                AmountStoredTNT = 0
            end

            v3(AmountStoredTNT)
        end)

        return function() -- line: 30
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    if not (v2 > 0) then
        return src.createFragment()
    end

    return src.createElement(ActionButton, {
        actionName = "drop-tnt",
        priority = 80,
        onActivated = function() -- onActivated | line: 37
            -- upvalues: v4 (copy), default (copy)
            if time() - v4.value > 0.3 then
                v4.value = time()
                default.Client:Get("DropTnt"):SendToServer()
            end
        end,
        interactionKey = Enum.KeyCode.Z,
        gamepadInteractionKey = GamepadAction.CloseMenu,
        text = "Drop TNT (" .. tostring(v2) .. ") "
    })
end

return {
    DroneTntUi = src2.new(src)(v1)
}
