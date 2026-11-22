-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GamepadAction = out.ColorUtil, out.GamepadAction
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, TweenService = services.ContextActionService, services.TweenService
local TNT_WARS_IMAGE_ID = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants").TNT_WARS_IMAGE_ID
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local ActiveCannonHud = src.Component:extend("ActiveCannonHud")

function ActiveCannonHud.init(p1) -- line: 18
    -- upvalues: Maid (copy), src (copy)
    p1.hpOuterRef = src.createRef()
    p1.autoOuterRef = src.createRef()
    p1.ammoCounterRef = src.createRef()
    p1.autoFireMaid = Maid.new()
end

function ActiveCannonHud.render(p2) -- line: 24
    -- upvalues: ColorUtil (copy), src (copy), TNT_WARS_IMAGE_ID (copy), Theme (copy)
    local t1 = {
        ResetOnSpawn = true
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 0.1,
        BackgroundColor3 = ColorUtil.darken(Theme.Gray, 0.25),
        Size = UDim2.fromScale(0.2, 0.4),
        Position = UDim2.fromScale(0.8, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t4 = {
        src.createElement("UICorner"),
        src.createElement("UIStroke", {
            Thickness = 6,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        HpContainer = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.05, 0),
            Size = UDim2.fromScale(0.9, 0.15)
        }, {
            HpLabel = src.createElement("TextLabel", {
                Text = "HP",
                TextScaled = true,
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0,
                Font = Enum.Font.Arcade,
                Size = UDim2.fromScale(0.25, 1),
                Position = UDim2.fromScale(0, 0.15),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            }),
            HpBarInner = src.createElement("Frame", {
                BackgroundTransparency = 0.25,
                Size = UDim2.fromScale(0.7, 0.4),
                Position = UDim2.fromScale(0.28, 0.5),
                BackgroundColor3 = Theme.Gray
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement("UICorner"),
                HpBarOuter = src.createElement("Frame", {
                    [src.Ref] = p2.hpOuterRef,
                    Size = p2:getCurrentDurability(),
                    BackgroundColor3 = Theme.mcGreen
                }, { src.createElement("UICorner") })
            })
        }),
        AmmoContainer = src.createElement("Frame", {
            BackgroundTransparency = 0.25,
            Size = UDim2.fromScale(0.8, 0.25),
            Position = UDim2.fromScale(0.1, 0.2),
            BackgroundColor3 = Theme.Gray
        }, {
            src.createElement("UICorner"),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = Color3.fromRGB(255, 255, 255)
            }),
            TNTIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = TNT_WARS_IMAGE_ID.LOGO,
                Size = UDim2.fromScale(0.4, 0.4),
                Position = UDim2.fromScale(0.225, 0.5),
                SizeConstraint = Enum.SizeConstraint.RelativeXX
            }),
            Counter = src.createElement("TextLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                [src.Ref] = p2.ammoCounterRef,
                Text = tostring(p2.props.cannon:GetAttribute("CannonAmmo")) .. "/" .. tostring(p2.props.config.ammoCapacity),
                Font = Enum.Font.Arcade,
                Size = UDim2.fromScale(0.5, 0.6),
                Position = UDim2.fromScale(0.7, 0.5),
                TextStrokeTransparency = 0,
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextScaled = true,
                BackgroundTransparency = 1
            })
        })
    }
    local v3 = #t4
    local autoFire = p2.props.config.autoFire

    autoFire = autoFire and src.createFragment({
        AutoFireBarInner = src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            Position = UDim2.fromScale(0.05, 0.5),
            Size = UDim2.fromScale(0.9, 0.075),
            BackgroundColor3 = Theme.Gray
        }, {
            src.createElement("UICorner"),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = Color3.fromRGB(255, 255, 255)
            }),
            AutoFireBarOuter = src.createElement("Frame", {
                [src.Ref] = p2.autoOuterRef,
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = Theme.mcBlue
            }, { src.createElement("UICorner") })
        })
    })

    if autoFire then
        t4[v3 + 1] = autoFire
    end

    local _ = #t4
    local t15 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.4),
        Position = if p2.props.config.autoFire then UDim2.fromScale(0.05, 0.6) else UDim2.fromScale(0.05, 0.525)
    }
    local t16 = {}
    local v4 = #t16
    local v5 = not p2.props.config.autoFire

    v5 = v5 and src.createFragment({
        FireControl = src.createElement("Frame", {
            Active = true,
            Size = UDim2.fromScale(0.5, 1),
            Position = UDim2.fromScale(0, 0),
            BackgroundTransparency = 1,
            [src.Event.TouchTap] = function() -- line: 154
                -- upvalues: p2 (copy)
                p2.props.requestFire(p2.props.cannon)
            end
        }, {
            FireOutline = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement("UICorner"),
                FireButton = src.createElement("TextLabel", {
                    Text = "X",
                    TextStrokeTransparency = 0,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Font = Enum.Font.RobotoMono,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                    Size = UDim2.fromScale(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.4),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }),
                FireText = src.createElement("TextLabel", {
                    Text = "Fire",
                    TextStrokeTransparency = 0,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Font = Enum.Font.RobotoMono,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                    Size = UDim2.fromScale(0.9, 0.4),
                    Position = UDim2.fromScale(0.5, 0.75),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                })
            })
        })
    })

    if v5 then
        t16[v4 + 1] = v5
    end

    local _ = #t16

    t16.UnmountControl = src.createElement("Frame", {
        Active = true,
        Size = UDim2.fromScale(0.5, 1),
        Position = if p2.props.config.autoFire then UDim2.fromScale(0.25, 0) else UDim2.fromScale(0.5, 0),
        BackgroundTransparency = 1,
        [src.Event.TouchTap] = function() -- line: 205
            -- upvalues: p2 (copy)
            p2.props.unmount()
        end
    }, {
        UnmountOutline = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = Color3.fromRGB(255, 255, 255)
            }),
            src.createElement("UICorner"),
            UnmountButton = src.createElement("TextLabel", {
                Text = "F",
                TextStrokeTransparency = 0,
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.4),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }),
            UnmountText = src.createElement("TextLabel", {
                Text = "Unmount",
                TextStrokeTransparency = 0,
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                Size = UDim2.fromScale(0.9, 0.4),
                Position = UDim2.fromScale(0.5, 0.75),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        })
    })
    t4.ControlContainer = src.createElement("Frame", t15, t16)
    t2.ActiveHudContainer = src.createElement("Frame", t3, t4)

    return src.createFragment({
        ActiveCannonHud = src.createElement("ScreenGui", t1, t2)
    })
end

function ActiveCannonHud.didMount(p3) -- line: 252
    p3:startAutoFireTween()
    p3:setupDamageListener()
    p3:setupAmmoListener()
    p3:setupKeybinds()
end

function ActiveCannonHud.willUnmount(p4) -- line: 258
    p4:cleanupKeybinds()
end

function ActiveCannonHud.setupKeybinds(p5) -- line: 261
    -- upvalues: GamepadAction (copy), ContextActionService (copy)
    if not p5.props.config.autoFire then
        ContextActionService:BindAction("fire-cannon", function(_, p7, _) -- line: 263
            -- upvalues: p5 (copy)
            if p7 == Enum.UserInputState.Begin then
                p5.props.requestFire(p5.props.cannon)
            end
        end, false, Enum.KeyCode.X, GamepadAction.Interact)
    end

    ContextActionService:BindAction("unmount-cannon", function(_, p10, _) -- line: 269
        -- upvalues: p5 (copy)
        if p10 == Enum.UserInputState.Begin then
            p5.props.unmount()
        end
    end, false, Enum.KeyCode.F)
end

function ActiveCannonHud.cleanupKeybinds(_) -- line: 275
    -- upvalues: ContextActionService (copy)
    ContextActionService:UnbindAction("fire-cannon")
    ContextActionService:UnbindAction("unmount-cannon")
end

function ActiveCannonHud.getCurrentDurability(p13) -- line: 279
    local v6 = p13.props.cannon:GetAttribute("CannonDurability") / p13.props.cannon:GetAttribute("MaxHealth")

    return UDim2.fromScale(v6, 1)
end

function ActiveCannonHud.startAutoFireTween(p14) -- line: 285
    -- upvalues: TweenService (copy)
    if not p14.props.config.autoFire then
        return nil
    end

    local v7 = p14.autoOuterRef:getValue()

    if not v7 then
        return nil
    end

    local v9 = TweenService:Create(v7, TweenInfo.new(p14.props.config.autoFire.fireInterval, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 1e999), {
        Size = UDim2.fromScale(1, 1)
    })

    v9:Play()
    p14.autoFireMaid:GiveTask(function() -- line: 298
        -- upvalues: v9 (copy)
        v9:Destroy()
    end)
end

function ActiveCannonHud.setupDamageListener(p15) -- line: 302
    -- upvalues: TweenService (copy), v1 (copy)
    local v10 = p15.hpOuterRef:getValue()

    if not v10 then
        return nil
    end

    p15.props.cannon:GetAttributeChangedSignal("CannonDurability"):Connect(function() -- line: 307
        -- upvalues: p15 (copy), v10 (copy), TweenService (copy), v1 (copy)
        local v11 = p15.props.cannon:GetAttribute("CannonDurability") / p15.props.cannon:GetAttribute("MaxHealth")

        TweenService:Create(v10, v1, {
            Size = UDim2.fromScale(v11, v10.Size.Y.Scale)
        }):Play()
    end)
end

function ActiveCannonHud.setupAmmoListener(p16) -- line: 317
    local v13 = p16.ammoCounterRef:getValue()

    if not v13 then
        return nil
    end

    p16.props.cannon:GetAttributeChangedSignal("CannonAmmo"):Connect(function() -- line: 322
        -- upvalues: p16 (copy), v13 (copy)
        local CannonAmmo = p16.props.cannon:GetAttribute("CannonAmmo")
        local ammoCapacity = p16.props.config.ammoCapacity

        v13.Text = tostring(CannonAmmo) .. "/" .. tostring(ammoCapacity)
    end)
end

return {
    ActiveCannonHud = ActiveCannonHud
}
