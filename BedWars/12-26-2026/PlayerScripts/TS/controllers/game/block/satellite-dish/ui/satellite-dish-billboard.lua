-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local DisruptorBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "disruptor-balance").DisruptorBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local billboard = images.ui.common.billboard
local iron_image, emerald_image = images.items.resources.iron_image, images.items.resources.emerald_image

local function v1(p1) -- line: 19
    -- upvalues: Workspace (copy), DisruptorBalance (copy)
    local DisruptorActivation = p1:GetAttribute("DisruptorActivation")

    if DisruptorActivation == nil then
        DisruptorActivation = false
    end

    local DisruptorShopTaxMaxChargeSeconds = p1:GetAttribute("DisruptorShopTaxMaxChargeSeconds")

    if DisruptorShopTaxMaxChargeSeconds == nil then
        DisruptorShopTaxMaxChargeSeconds = DisruptorBalance.SHOP_TAX_ACTIVE_DURATION_SECONDS
    end

    local DisruptorShopTaxChargeSeconds = p1:GetAttribute("DisruptorShopTaxChargeSeconds")

    if DisruptorShopTaxChargeSeconds == nil then
        DisruptorShopTaxChargeSeconds = DisruptorShopTaxMaxChargeSeconds
    end

    local DisruptorShopTaxChargeUpdatedAt = p1:GetAttribute("DisruptorShopTaxChargeUpdatedAt")

    if DisruptorShopTaxChargeUpdatedAt == nil then
        DisruptorShopTaxChargeUpdatedAt = Workspace:GetServerTimeNow()
    end

    local v3 = math.max(0, Workspace:GetServerTimeNow() - DisruptorShopTaxChargeUpdatedAt)

    return (math.clamp((if DisruptorActivation then math.max(0, DisruptorShopTaxChargeSeconds - v3) else math.min(DisruptorShopTaxMaxChargeSeconds, DisruptorShopTaxChargeSeconds + v3)) / DisruptorShopTaxMaxChargeSeconds, 0, 1))
end

local function v8(p2, p3) -- line: 44
    -- upvalues: Empty (copy), Maid (copy), src (copy), DisruptorBalance (copy), ItemType (copy), default (copy), Theme (copy), billboard (copy), iron_image (copy), emerald_image (copy), v1 (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local n1 = 0
    local n2 = 0
    local v9, v10 = useState(0)
    local v11, v12 = useState(0)
    local v13, v14 = useState(1)
    local v15, v16 = useState(nil)

    useEffect(function() -- line: 55
        -- upvalues: p2 (copy), n1 (ref), n2 (ref), v10 (copy), v12 (copy), v14 (copy), v16 (copy), Maid (copy), DisruptorBalance (copy), ItemType (copy), default (copy), v1 (copy)
        local n3 = 0
        local v17 = Maid.new()

        v17:GiveTask((default.Client:WaitFor("DisruptionCollect"):expect():Connect(function(p4) -- line: 58
            -- upvalues: n1 (ref), n2 (ref), v10 (copy), v12 (copy), ItemType (copy)
            if p4.resource == ItemType.IRON then
                n1 += p4.amount
                v10(n1)
            elseif p4.resource == ItemType.EMERALD then
                n2 += p4.amount
                v12(n2)
            end
        end)))

        local v20 = true

        v17:GiveTask(function() -- line: 69
            -- upvalues: v20 (ref)
            v20 = false
        end)
        task.spawn(function() -- line: 72
            -- upvalues: n3 (ref), v20 (ref), p2 (copy), v14 (copy), DisruptorBalance (copy), v1 (copy)
            while true do
                local v21 = v20 and task.wait(1)
                local v22, DisabledEndTime, v23

                if v21 == 0 then
                    v23 = true
                elseif v21 == v21 and v21 then
                    v22 = os.time()
                    DisabledEndTime = p2.satelliteInstance:GetAttribute("DisabledEndTime")

                    if DisabledEndTime == nil then
                        DisabledEndTime = 0
                    end

                    v23 = false
                else
                    v23 = true
                end

                if v23 then
                    break
                end

                if v22 <= DisabledEndTime then
                    n3 += 1

                    local v25 = n3

                    v14((math.clamp(v25 / DisruptorBalance.SATELLITE_DISABLED_DURATION, 0, 1)))
                else
                    v14((v1(p2.player)))
                end
            end
        end)
        v17:GiveTask(p2.satelliteInstance:GetAttributeChangedSignal("DisabledEndTime"):Connect(function() -- line: 91
            -- upvalues: n3 (ref), p2 (copy), v14 (copy), v16 (copy), v1 (copy)
            n3 = 0

            local DisabledEndTime = p2.satelliteInstance:GetAttribute("DisabledEndTime")
            local v26 = os.time()

            if DisabledEndTime ~= nil and v26 <= DisabledEndTime then
                v16(DisabledEndTime)

                local v27 = DisabledEndTime - v26

                task.delay(v27, function() -- line: 98
                    -- upvalues: DisabledEndTime (copy), p2 (copy), v14 (copy), v16 (copy), v1 (copy)
                    if DisabledEndTime == p2.satelliteInstance:GetAttribute("DisabledEndTime") then
                        v16(nil)
                        v14((v1(p2.player)))
                    end
                end)
            end
        end))

        return function() -- line: 106
            -- upvalues: v17 (copy)
            v17:Destroy()
        end
    end, {})

    local v28

    if v15 ~= 0 and v15 == v15 and v15 then
        v28 = math.round(DisruptorBalance.SATELLITE_DISABLED_DURATION - v13 * DisruptorBalance.SATELLITE_DISABLED_DURATION)
    else
        local DisruptorShopTaxMaxChargeSeconds = p2.player:GetAttribute("DisruptorShopTaxMaxChargeSeconds")

        if DisruptorShopTaxMaxChargeSeconds == nil then
            DisruptorShopTaxMaxChargeSeconds = DisruptorBalance.SHOP_TAX_ACTIVE_DURATION_SECONDS
        end

        v28 = math.round(v13 * DisruptorShopTaxMaxChargeSeconds)
    end

    local v32 = math.floor(v28 / 60)

    local function v33(p5) -- line: 124
        if p5 == 0 then
            return "00"
        end

        if #tostring(p5) > 1 then
            return p5
        end

        return "0" .. tostring(p5)
    end

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        ExtentsOffset = Vector3.new(0, 3.5, 0),
        MaxDistance = 30,
        Adornee = p2.satelliteInstance,
        Size = UDim2.fromScale(5, 6)
    }
    local t3 = {}
    local createElement2 = src.createElement
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = billboard,
        ImageColor3 = Color3.fromRGB(0, 255, 204)
    }
    local t5 = {}
    local createElement3 = src.createElement
    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.6),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.7)
    }
    local t7 = {}

    t7.InterceptedHeader = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        RichText = true,
        TextScaled = true,
        Text = "<b>" .. (v15 ~= 0 and v15 == v15 and not not v15 and "DISABLED" or "INTERCEPTED") .. "</b>",
        Size = UDim2.fromScale(1, 0.225),
        Font = Enum.Font.RobotoMono,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    local createElement5 = src.createElement
    local t9 = {
        Size = UDim2.fromScale(1, 0.05),
        Position = UDim2.fromScale(0, 0.25)
    }
    local createElement6 = src.createElement
    local t10 = {
        Size = UDim2.fromScale(0.3, 1)
    }
    local t11 = {}
    local createElement7 = src.createElement
    local t12 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        RichText = true,
        TextScaled = true
    }

    if v32 == 0 then
        v32 = "00"
    elseif not (#tostring(v32) > 1) then
        v32 = "0" .. tostring(v32)
    end

    local v34 = tostring(v32)
    local v35 = v28 % 60

    if v35 == 0 then
        v35 = "00"
    elseif not (#tostring(v35) > 1) then
        v35 = "0" .. tostring(v35)
    end

    t12.Text = "<b>" .. v34 .. ":" .. tostring(v35) .. "</b>"
    t12.Size = UDim2.fromScale(1.75, 1.75)
    t12.Position = UDim2.fromScale(0.5, 0.5)
    t12.AnchorPoint = Vector2.new(0.5, 0.5)
    t12.TextXAlignment = Enum.TextXAlignment.Center
    t12.TextYAlignment = Enum.TextYAlignment.Center
    t12.Font = Enum.Font.RobotoMono
    t12.TextColor3 = Color3.fromRGB(255, 255, 255)
    t11.InterceptedHeader = createElement7("TextLabel", t12)
    t7[1] = createElement5(Empty, t9, {
        createElement6(Empty, t10, t11),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.Gray,
            Size = UDim2.fromScale(0.7, 1),
            Position = UDim2.fromScale(0.3, 0)
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundColor3 = if v15 ~= 0 and v15 == v15 and v15 then Color3.fromRGB(255, 54, 54) else Color3.fromRGB((1 - v13) * 205 + 50, v13 * 205 + 50, 50),
                Size = UDim2.fromScale(v13, 1)
            })
        })
    })
    t7.InterceptedContainer = src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.725),
        Position = UDim2.fromScale(0, 0.3725)
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.15, 0)
        }),
        IronIntercepted = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.35)
        }, {
            IronIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Image = iron_image,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.4, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.75
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }),
            IronCounter = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                Text = "x<b>" .. tostring(v9) .. "</b>",
                Position = UDim2.fromScale(0.4, 0.15),
                Size = UDim2.fromScale(0.6, 0.8),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.RobotoMono
            })
        }),
        EmeraldsIntercepted = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.35),
            Position = UDim2.fromScale(0, 0.4)
        }, {
            EmeraldIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Image = emerald_image,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.4, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.75
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }),
            EmeraldCounter = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                Text = "x<b>" .. tostring(v11) .. "</b>",
                Position = UDim2.fromScale(0.4, 0.15),
                Size = UDim2.fromScale(0.6, 0.8),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.RobotoMono
            })
        })
    })
    t5.UsableArea = createElement3("Frame", t6, t7)
    t3.BillboardFrame = createElement2("ImageLabel", t4, t5)
    t1.SatelliteBillboard = createElement("BillboardGui", t2, t3)

    return createFragment(t1)
end

return {
    SatelliteDishBillboard = src2.new(src)(v8)
}
