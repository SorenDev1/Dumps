-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TNTWarsBlockCounter = RuntimeLib.import(script, script.Parent, "tnt-wars-block-counter").TNTWarsBlockCounter
local TNTWarsHpBar = RuntimeLib.import(script, script.Parent, "tnt-wars-hp-bar").TNTWarsHpBar
local TNTWarsLogo = RuntimeLib.import(script, script.Parent, "tnt-wars-logo").TNTWarsLogo
local v1 = UDim2.fromScale(0.1, -2)
local v2 = UDim2.fromScale(0.175, 0.2)
local v3 = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local TNTWarsHud = src.Component:extend("TNTWarsHud")

function TNTWarsHud.init(p1) -- line: 18
    -- upvalues: src (copy)
    p1.hudRef = src.createRef()
end

function TNTWarsHud.render(p2) -- line: 21
    -- upvalues: src (copy), Theme (copy), TNTWarsBlockCounter (copy), TNTWarsHpBar (copy), TNTWarsLogo (copy), v1 (copy)
    return src.createFragment({
        TNTWarsHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            HudContainer = src.createElement("Frame", {
                [src.Ref] = p2.hudRef,
                Size = UDim2.fromScale(0.65, 0.4),
                Position = v1,
                BackgroundTransparency = 1,
                BorderSizePixel = 0
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                }),
                src.createElement(TNTWarsHpBar, {
                    teamLabel = "FRIENDLY",
                    cores = p2.props.friendlyCores,
                    containerPosition = UDim2.fromScale(0.2, 0.2),
                    barAnchorPoint = Vector2.new(0, 0),
                    barColor = Theme.mcGreen,
                    teamLabelPos = UDim2.fromScale(0.4, -0.085)
                }),
                src.createElement(TNTWarsLogo),
                src.createElement(TNTWarsBlockCounter),
                src.createElement(TNTWarsHpBar, {
                    teamLabel = "ENEMY",
                    cores = p2.props.enemyCores,
                    containerPosition = UDim2.fromScale(0.8, 0.2),
                    barAnchorPoint = Vector2.new(1, 0),
                    barColor = Theme.mcRed,
                    teamLabelPos = UDim2.fromScale(0.075, -0.085)
                })
            })
        })
    })
end

function TNTWarsHud.didMount(p3) -- line: 59
    -- upvalues: TweenService (copy), v2 (copy), v3 (copy)
    local v4 = p3.hudRef:getValue()

    if not v4 then
        return nil
    end

    TweenService:Create(v4, v3, {
        Position = v2
    }):Play()
end

return {
    TNTWarsHud = TNTWarsHud
}
