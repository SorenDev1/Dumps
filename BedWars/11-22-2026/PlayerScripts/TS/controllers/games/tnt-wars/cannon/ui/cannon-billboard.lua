-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, TweenService = services.CollectionService, services.TweenService
local CANNON_COLLECTION_TAGS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "cannon-constants").CANNON_COLLECTION_TAGS
local TNT_WARS_IMAGE_ID = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants").TNT_WARS_IMAGE_ID
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local CannonBillboard = src.Component:extend("CannonBillboard")

function CannonBillboard.init(p1) -- line: 16
    -- upvalues: Maid (copy), src (copy)
    p1.billboardRef = src.createRef()
    p1.hpOuterRef = src.createRef()
    p1.autoOuterRef = src.createRef()
    p1.ammoCounterRef = src.createRef()
    p1.autoFireMaid = Maid.new()
end

function CannonBillboard.render(p2) -- line: 23
    -- upvalues: src (copy), TNT_WARS_IMAGE_ID (copy), Theme (copy)
    local v2 = p2.camera or p2.props.cannon:WaitForChild("Camera", 3)

    if not (if v2 == nil then v2 else v2:IsA("Part")) then
        return src.createFragment()
    end

    p2.camera = v2

    local t1 = {
        [src.Ref] = p2.billboardRef,
        Adornee = v2,
        ExtentsOffset = Vector3.new(0, 7.5, 0),
        Size = UDim2.fromScale(4, 5),
        MaxDistance = 25
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = TNT_WARS_IMAGE_ID.BILLBOARD
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.6),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.7)
    }
    local t6 = {
        HpContainer = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.25)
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
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = Theme.mcGreen
                }, { src.createElement("UICorner") })
            })
        }),
        AmmoContainer = src.createElement("Frame", {
            BackgroundTransparency = 0.25,
            Size = UDim2.fromScale(1, 0.45),
            Position = if p2.props.config.autoFire then UDim2.fromScale(0, 0.32) else UDim2.fromScale(0, 0.42),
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
                [src.Ref] = p2.ammoCounterRef,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "0/" .. tostring(p2.props.config.ammoCapacity),
                Font = Enum.Font.Arcade,
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.7, 0.5),
                TextStrokeTransparency = 0,
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextScaled = true,
                BackgroundTransparency = 1
            })
        })
    }
    local v3 = #t6
    local autoFire = p2.props.config.autoFire

    autoFire = autoFire and src.createFragment({
        AutoFireBarInner = src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            Position = UDim2.fromScale(0, 0.85),
            Size = UDim2.fromScale(1, 0.1),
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
        t6[v3 + 1] = autoFire
    end

    t4.UsableArea = src.createElement("Frame", t5, t6)
    t2.BillboardFrame = src.createElement("ImageLabel", t3, t4)

    return src.createFragment({
        CannonBillboard = src.createElement("BillboardGui", t1, t2)
    })
end

function CannonBillboard.didMount(p3) -- line: 159
    p3:addTag()
    p3:startAutoFireTween()
    p3:setupDamageListener()
    p3:setupAmmoListener()
end

function CannonBillboard.willUnmount(p4) -- line: 165
    p4.autoFireMaid:DoCleaning()
end

function CannonBillboard.addTag(p5) -- line: 168
    -- upvalues: CollectionService (copy), CANNON_COLLECTION_TAGS (copy)
    local v4 = p5.billboardRef:getValue()

    if not v4 then
        return nil
    end

    CollectionService:AddTag(v4, CANNON_COLLECTION_TAGS.billboard)
end

function CannonBillboard.startAutoFireTween(p6) -- line: 175
    -- upvalues: TweenService (copy)
    if not p6.props.config.autoFire then
        return nil
    end

    local v5 = p6.autoOuterRef:getValue()

    if not v5 then
        return nil
    end

    local v7 = TweenService:Create(v5, TweenInfo.new(p6.props.config.autoFire.fireInterval, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 1e999), {
        Size = UDim2.fromScale(1, 1)
    })

    v7:Play()
    p6.autoFireMaid:GiveTask(function() -- line: 188
        -- upvalues: v7 (copy)
        v7:Destroy()
    end)
end

function CannonBillboard.setupDamageListener(p7) -- line: 192
    -- upvalues: TweenService (copy), v1 (copy)
    local v8 = p7.hpOuterRef:getValue()

    if not v8 then
        return nil
    end

    p7.props.cannon:GetAttributeChangedSignal("CannonDurability"):Connect(function() -- line: 197
        -- upvalues: p7 (copy), v8 (copy), TweenService (copy), v1 (copy)
        local v9 = p7.props.cannon:GetAttribute("CannonDurability") / p7.props.cannon:GetAttribute("MaxHealth")

        TweenService:Create(v8, v1, {
            Size = UDim2.fromScale(v9, v8.Size.Y.Scale)
        }):Play()
    end)
end

function CannonBillboard.setupAmmoListener(p8) -- line: 207
    local v11 = p8.ammoCounterRef:getValue()

    if not v11 then
        return nil
    end

    p8.props.cannon:GetAttributeChangedSignal("CannonAmmo"):Connect(function() -- line: 212
        -- upvalues: p8 (copy), v11 (copy)
        local CannonAmmo = p8.props.cannon:GetAttribute("CannonAmmo")
        local ammoCapacity = p8.props.config.ammoCapacity

        v11.Text = tostring(CannonAmmo) .. "/" .. tostring(ammoCapacity)
    end)
end

return {
    CannonBillboard = CannonBillboard
}
