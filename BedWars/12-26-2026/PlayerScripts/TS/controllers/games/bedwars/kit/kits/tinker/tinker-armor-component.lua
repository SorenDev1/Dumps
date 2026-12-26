-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local TinkerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "tinker", "tinker-util").TinkerBalance
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), ProgressBar (copy), Maid (copy), src (copy), EntityUtil (copy), TinkerBalance (copy), ShieldType (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4 = EntityUtil:getEntity(p1.player)

    if not v4 then
        return src.createElement(ProgressBar, {
            AcceptZero = true,
            Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
            Progress = 0 / TinkerBalance:getMaxShield(p1.player),
            BarGradient = ColorSequence.new(ColorUtil.hexColor(16773050), ColorUtil.hexColor(16777215))
        })
    end

    useEffect(function() -- line: 26
        -- upvalues: v3 (copy), v4 (copy), Maid (copy), ShieldType (copy)
        local v5 = Maid.new()

        if v4 then
            v5:GiveTask(v4:onShieldChanged(ShieldType.TINKER_MACHINE):Connect(function() -- line: 29
                -- upvalues: v3 (copy), v4 (copy), ShieldType (copy)
                local v6 = v4:getShield(ShieldType.TINKER_MACHINE)

                if v6 == nil then
                    v6 = 0
                end

                v3(v6)
            end))
        end

        return function() -- line: 37
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.fromScale(0.5, -0.2),
        AnchorPoint = Vector2.new(0.5, 1)
    }, {
        src.createElement(ProgressBar, {
            AcceptZero = true,
            Size = UDim2.new(0.7, 0, 0.1, 0),
            Progress = v2 / TinkerBalance:getMaxShield(p1.player),
            BarGradient = ColorSequence.new(Color3.new(1, 0.53, 0.04), Color3.new(1, 0.53, 0.04))
        }),
        Progress = src.createElement("TextLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            RichText = true,
            TextScaled = true,
            Font = "LuckiestGuy",
            ZIndex = 11,
            Text = tostring((math.round(v2))) .. "/" .. tostring(TinkerBalance:getMaxShield(p1.player)) .. " SHIELD",
            Size = UDim2.fromScale(0.4, 0.15),
            Position = UDim2.fromScale(0.5, 0.75),
            AnchorPoint = Vector2.new(0.5, 0.35),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    TinkerArmorComponent = src2.new(src)(v1)
}
