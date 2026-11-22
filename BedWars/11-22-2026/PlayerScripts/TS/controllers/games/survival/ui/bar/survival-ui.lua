-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local useSpring = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-spring", "src").useSpring
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), useSpring (copy), RunService (copy), Workspace (copy), images (copy)
    local v2 = p2.useMemo(function() -- line: 14
        -- upvalues: p1 (copy)
        return p1.health / p1.maxHealth
    end, {
        p1.health,
        p1.maxHealth
    })
    local v3 = p2.useMemo(function() -- line: 17
        -- upvalues: v2 (copy)
        return 1 / v2
    end, { v2 })
    local v4 = useSpring(p2, {
        config = {
            tension = 440,
            friction = 26,
            mass = 0.6
        },
        to = {
            size1 = UDim2.fromScale(v2, 1),
            size2 = UDim2.fromScale(v3, 1)
        }
    }, { v2, v3 })
    local v5, v6 = useSpring(p2, function() -- line: 31
        return {
            alpha = 0
        }
    end)

    p2.useEffect(function() -- line: 36
        -- upvalues: v6 (copy)
        v6.start({
            alpha = 0.9,
            config = {
                tension = 250,
                friction = 14,
                mass = 1
            }
        })
        task.delay(0.1, function() -- line: 45
            -- upvalues: v6 (copy)
            v6.start({
                alpha = 0,
                config = {
                    tension = 300,
                    friction = 14,
                    mass = 1
                }
            })
        end)
    end, { p1.health })

    local v7, v8 = p2.useBinding(0)

    p2.useEffect(function() -- line: 57
        -- upvalues: p1 (copy), v8 (copy), RunService (copy), Workspace (copy)
        local connection = RunService.Heartbeat:Connect(function() -- line: 59
            -- upvalues: p1 (copy), v8 (copy), Workspace (copy)
            if not (os.clock() - -1 > 1) then
                return
            end

            local v9 = p1.endTime - Workspace:GetServerTimeNow()

            v8(if v9 < 0 then 0 else math.floor(v9))
        end)

        return function() -- line: 65
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, { p1.endTime })

    local v11 = p2.useMemo(function() -- line: 69
        -- upvalues: p1 (copy)
        if p1.state ~= 1 and p1.state == 0 then
            return "INTERMISSION"
        end

        return "DEFENDING"
    end, { p1.state })

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.08),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.05)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 6.069306930693069
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 3,
            Image = images.ui.hud.healthbars.healthbarstroke,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0.8,
            Image = images.ui.hud.healthbars.healthbarfill,
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0, 0.5),
            ImageColor3 = Color3.fromRGB(41, 41, 41)
        }),
        HealthBarIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = images.game_modes.survival.survival_bar_resource_icon,
            Size = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.1, 0.5)
        }),
        HealthBarText = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Font = "RobotoCondensed",
            ZIndex = 2,
            Size = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.56),
            Text = if p1.health > 0 then "<b>" .. tostring(p1.health) .. "<font transparency=\".3\"> / " .. tostring(p1.maxHealth) .. "</font></b>" else "<stroke color=\"#000000\" thickness=\"2\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromHex("FC4545")) .. "\"><b>BED GONE! RUN!</b></font></stroke>",
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("Frame", {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            Size = v4.size1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = images.ui.hud.healthbars.healthbarfill,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = v4.size2,
                Position = UDim2.fromScale(0, 0.5),
                ImageColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = v5.alpha:map(function(p3) -- line: 142
                        return ColorSequence.new(Color3.fromRGB(252, 48, 85):Lerp(Color3.fromRGB(255, 0, 0), p3), Color3.fromRGB(255, 101, 138):Lerp(Color3.fromRGB(255, 0, 0), p3))
                    end)
                })
            })
        }),
        WaveCount = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Rotation = -1,
            Image = images.ui.common.shapes.purple_rounded_panel_shape,
            Size = UDim2.fromScale(0.7, 0.6),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.07, 1.1),
            ImageColor3 = ColorUtil.hexColor(16632616)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 2.5247524752475248
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                Font = "GothamBold",
                Size = UDim2.fromScale(0.8, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "<b>WAVE <font color=\"" .. ColorUtil.richTextColor(Color3.fromHex("fdcb28")) .. "\">" .. tostring(p1.waveCount) .. "</font></b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }),
        Timer = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Image = images.ui.common.shapes.cyan_right_arrow_shape,
            Size = UDim2.fromScale(0.45, 0.45),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 1.02),
            ImageColor3 = ColorUtil.hexColor(1037307)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 2.1363636363636362
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Font = "GothamBold",
                Size = UDim2.fromScale(1, 0.6),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = v7:map(function(p4) -- line: 188
                    return tostring(p4) .. "s"
                end),
                TextColor3 = Color3.fromHex("363636") or Color3.fromRGB(255, 255, 255)
            })
        }),
        WaveStatus = src.createElement(Empty, {
            Size = UDim2.fromScale(0.6, 0.45),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(0.83, 1.02)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.3333333333333335
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Font = "GothamBold",
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = v11,
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = Color3.fromRGB(0, 0, 0)
                })
            })
        })
    })
end

return {
    SurvivalUi = src2.new(src)(v1, {
        componentType = "PureComponent"
    })
}
