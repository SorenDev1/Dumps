-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local UgcMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-meta").UgcMeta

local function v1(p1, p2) -- line: 13
    -- upvalues: Empty (copy), Maid (copy), src (copy), RunService (copy), TweenService (copy), BedwarsImageId (copy), default (copy), UgcMeta (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = UgcMeta[p1.UgcType]

    if not v2 then
        return src.createFragment()
    end

    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = src.createRef()

    useEffect(function() -- line: 24
        -- upvalues: v3 (copy), v4 (copy), Maid (copy), RunService (copy)
        local v7 = v3:getValue()
        local v8 = v4:getValue()

        if not v7 or not v8 then
            return nil
        end

        local v9 = Maid.new()

        v9:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 31
            -- upvalues: v7 (copy), v8 (copy)
            v7.Rotation += 10 * p3
            v8.Rotation -= 5 * p3
        end))

        return function() -- line: 35
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 39
        -- upvalues: v5 (copy), v6 (copy), Maid (copy), TweenService (copy)
        local v10 = v5:getValue()
        local v11 = v6:getValue()

        if not v10 or not v11 then
            return nil
        end

        local v12 = Maid.new()
        local v13 = TweenService:Create(v10, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 5,
            Size = UDim2.fromScale(1.1, 1.1),
            Position = UDim2.new(0.5, 0, 0.45, 0)
        })
        local v14 = TweenService:Create(v10, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5)
        })
        local v15 = TweenService:Create(v11, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 5,
            Size = UDim2.fromScale(0.77, 0.22)
        })
        local v16 = TweenService:Create(v11, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = -10,
            Size = UDim2.fromScale(0.7, 0.2)
        })

        v12:GiveTask(v10.MouseEnter:Connect(function() -- line: 64
            -- upvalues: v13 (copy)
            v13:Play()
        end))
        v12:GiveTask(v10.MouseLeave:Connect(function() -- line: 67
            -- upvalues: v14 (copy)
            v14:Play()
        end))
        v12:GiveTask(v10.MouseEnter:Connect(function() -- line: 70
            -- upvalues: v15 (copy)
            v15:Play()
        end))
        v12:GiveTask(v10.MouseLeave:Connect(function() -- line: 73
            -- upvalues: v16 (copy)
            v16:Play()
        end))

        return function() -- line: 76
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v17 = #t2
    local t3 = {
        [src.Ref] = v5,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src.Event.Activated] = function() -- line: 96
            -- upvalues: p1 (copy), default (copy)
            default.Client:Get("PurchaseUGCRequest"):SendToServer({
                ugcType = p1.UgcType
            })
        end,
        BackgroundTransparency = 1
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 1,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = v2.image.render
        })
    }
    local v18 = #t6
    local v19 = v2.image.stroke ~= nil and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Image = v2.image.stroke
    })

    if v19 then
        t6[v18 + 1] = v19
    end

    t4.KitImagesContainer = src.createElement(Empty, t5, t6)
    t4.BackgroundEffectsContainer = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.SOLID_BLURRED_CIRCLE
        }),
        src.createElement("ImageLabel", {
            [src.Ref] = v3,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1.5, 1.5),
            Image = BedwarsImageId.SOLID_BLURRED_12_POINT_STAR,
            BackgroundTransparency = 1,
            ZIndex = 0
        }),
        src.createElement("ImageLabel", {
            [src.Ref] = v4,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1.5, 1.5),
            Image = BedwarsImageId.SOLID_BLURRED_7_POINT_STAR,
            BackgroundTransparency = 1,
            ZIndex = 0
        })
    })
    t4.TextContainer = src.createElement("Frame", {
        [src.Ref] = v6,
        Position = UDim2.fromScale(0.7, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.7, 0.2),
        Rotation = -10,
        BackgroundColor3 = Color3.fromRGB(255, 55, 6)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        }),
        src.createElement("UIStroke", {
            Color = Color3.fromRGB(255, 179, 52)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingTop = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = v2.limited and "LIMITED" or "UGC",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.new(Font.fromEnum(Enum.Font.FredokaOne).Family, Enum.FontWeight.Bold)
        })
    })
    t2[v17 + 1] = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        UgcShopLobbySideButton = src.createElement(Empty, t1, t2)
    })
end

return {
    UgcShopLobbySideButton = src2.new(src)(v1)
}
