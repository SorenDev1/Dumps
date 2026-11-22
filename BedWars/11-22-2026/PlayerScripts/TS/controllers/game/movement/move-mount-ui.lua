-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MobileButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent, "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v2(_, _) -- line: 13
    -- upvalues: Flamework (copy), MobileButton (copy), src (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), BedwarsUI (copy), BedwarsImageId (copy)
    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController")
    local v4 = string.gsub(v3:getActionKeycodes("MoveMountUp")[1].Name, "Button", "")
    local v5 = string.gsub(v3:getActionKeycodes("MoveMountDown")[1].Name, "Button", "")

    return src.createFragment({
        src.createElement(MobileButton, {
            Image = BedwarsImageId.UP_MOBILE,
            Position = UDim2.fromScale(0.2, BedwarsUI:getActionBarPosition().Y.Scale),
            OnPressDown = function() -- OnPressDown | line: 21
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.UP, InputActionType.PRESS)
            end,
            OnPressUp = function() -- OnPressUp | line: 24
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.UP, InputActionType.RELEASE)
            end
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Font = "RobotoCondensed",
                TextStrokeTransparency = 0,
                TextXAlignment = "Left",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.3, 0.3),
                Position = UDim2.fromScale(1.2, 0.5),
                Text = v4,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
            })
        }),
        src.createElement(MobileButton, {
            Image = BedwarsImageId.DOWN_MOBILE,
            Position = UDim2.fromScale(0.8, BedwarsUI:getActionBarPosition().Y.Scale),
            OnPressDown = function() -- OnPressDown | line: 45
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.DOWN, InputActionType.PRESS)
            end,
            OnPressUp = function() -- OnPressUp | line: 48
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.DOWN, InputActionType.RELEASE)
            end
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Font = "RobotoCondensed",
                TextXAlignment = "Right",
                TextStrokeTransparency = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.3, 0.3),
                Position = UDim2.fromScale(-0.2, 0.5),
                Text = v5,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
            })
        })
    })
end

return {
    MoveMountUI = src2.new(src)(v2)
}
