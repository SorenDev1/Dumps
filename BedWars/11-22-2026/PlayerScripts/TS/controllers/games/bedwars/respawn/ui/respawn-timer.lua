-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager = out.ColorUtil, out.Empty, out.AudioManager
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, Workspace = services.Lighting, services.Players, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local RespawnTimer = src.Component:extend("RespawnTimer")

function RespawnTimer.init(p1, _) -- line: 23
    -- upvalues: RuntimeLib (copy), AudioManager (copy), Maid (copy), Players (copy), Workspace (copy), default2 (copy), GameSound (copy)
    p1.alive = true
    p1.maid = Maid.new()

    local RespawnDuration = p1.props.RespawnDuration
    local v1 = RespawnDuration

    p1:setState({
        countdownText = p1:getCountdown(RespawnDuration)
    })

    if Players.LocalPlayer then
        p1.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("RespawningAtTime"):Connect(function() -- line: 31
            -- upvalues: v1 (ref), Players (copy), Workspace (copy)
            local RespawningAtTime = Players.LocalPlayer:GetAttribute("RespawningAtTime")

            if RespawningAtTime == nil then
                return nil
            end

            v1 = math.max(RespawningAtTime - Workspace:GetServerTimeNow(), 0)
        end))
        p1.maid:GiveTask(default2.Client:Get("JailorImprisonSoul"):Connect(function(_, _, p5) -- line: 38
            -- upvalues: p1 (copy), AudioManager (copy), Players (copy), GameSound (copy)
            if p5 == Players.LocalPlayer.UserId then
                AudioManager:playAudio(GameSound.JAILOR_IMPRISON_SLAM)
                p1:setState({
                    imprisoned = true
                })
            end
        end))
    end

    RuntimeLib.Promise.defer(function() -- line: 47
        -- upvalues: p1 (copy), v1 (ref)
        while true do
            local v3 = task.wait(0.1)

            if v3 ~= 0 and v3 == v3 then
                v3 = v3 and p1.alive
            end

            if v3 ~= 0 and v3 == v3 and v3 then
                v1 -= 0.1
                p1:setState({
                    countdownText = p1:getCountdown(v1)
                })
                continue
            end

            break
        end
    end)
end

function RespawnTimer.getCountdown(_, p7) -- line: 63
    local v4 = math.max(0, p7)

    return string.format("%.1f", v4)
end

function RespawnTimer.didUpdate(p8, _, p10) -- line: 67
    -- upvalues: InOutQuad (copy), make (copy), Lighting (copy), default (copy)
    if p10.imprisoned ~= p8.state.imprisoned and p8.state.imprisoned then
        local v5 = make("ColorCorrectionEffect", {
            Parent = Lighting
        })
        local v6 = default(0.4, InOutQuad, function(p11) -- line: 72
            -- upvalues: v5 (copy)
            if not v5.Parent then
                return nil
            end

            v5.Brightness = -0.1 * p11
            v5.Saturation = -0.8 * p11
        end)

        p8.maid:GiveTask(function() -- line: 79
            -- upvalues: v6 (copy)
            return v6:Cancel()
        end)
        p8.maid:GiveTask(v5)
    end
end

function RespawnTimer.render(p12) -- line: 85
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), DamageType (copy), GamePlayerUtil (copy)
    local v7 = "<b>Respawning in <font color=\"#55FFFF\">" .. p12.state.countdownText .. "</font>s</b>"
    local v8

    if p12.props.KilledByPlayer then
        v8 = GamePlayerUtil.getGamePlayer(p12.props.KilledByPlayer):getDisplayName()

        if p12.props.DamageType == DamageType.FLAMETHROWER then
            v8 ..= "'s Flamethrower"
        end
    else
        v8 = if p12.props.DamageType == DamageType.TNT then "TNT"
            elseif p12.props.DamageType == DamageType.INVISIBLE_LANDMINE then "Invisible Landmine"
            elseif p12.props.DamageType == DamageType.MAGMA_BLOCK then "Magma Block"
            elseif p12.props.DamageType == DamageType.TENNIS_BALL then "Tennis Ball"
            else "Void"
    end

    local v9 = "Killed by " .. v8
    local t1 = {
        Size = UDim2.fromScale(0.6, 0.4),
        Position = UDim2.fromScale(0.5, 0.2),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 5.478947368421053,
            DominantAxis = "Height"
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            RichText = true,
            TextScaled = true,
            Text = v9,
            Size = UDim2.fromScale(1, 0.5),
            Font = Enum.Font.SourceSansBold,
            TextColor3 = ColorUtil.hexColor(16733525),
            AutoLocalize = p12.props.KilledByPlayer == nil
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            RichText = true,
            TextScaled = true,
            Font = "RobotoMono",
            Text = v7,
            Size = UDim2.fromScale(1, 0.25),
            Position = UDim2.fromScale(0, 0.7),
            TextColor3 = ColorUtil.hexColor(5635925)
        })
    }
    local v10 = #t2
    local v11 = p12.state.imprisoned and src.createElement("TextLabel", {
        Text = "[IMPRISONED]",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        Size = UDim2.fromScale(1, 0.18),
        Position = UDim2.fromScale(0, 1),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = ColorUtil.hexColor(16733525)
    })

    if v11 then
        t2[v10 + 1] = v11
    end

    return src.createElement(Empty, t1, t2)
end

function RespawnTimer.willUnmount(p13) -- line: 155
    p13.alive = false
    p13.maid:DoCleaning()
end

return {
    RespawnTimerWrapper = function(p14) -- RespawnTimerWrapper | line: 160
        -- upvalues: src (copy), RespawnTimer (copy)
        local t3 = {}
        local v12 = #t3
        local t4 = {}

        for v13, v14 in p14 do
            t4[v13] = v14
        end

        t3[v12 + 1] = src.createElement(RespawnTimer, t4)

        return src.createElement("ScreenGui", {}, t3)
    end,
    RespawnTimer = RespawnTimer
}
