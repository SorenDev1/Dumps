-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, Empty, Padding = out.Countdown, out.Empty, out.Padding
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 18
    -- upvalues: Flamework (copy), Countdown (copy), Empty (copy), Padding (copy), Maid (copy), src (copy), RunService (copy), TweenService (copy), BedwarsAppIds (copy), BundleMeta (copy), BundleType (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = BundleMeta[p1.BundleType]

    useEffect(function() -- line: 26
        -- upvalues: v2 (copy), v3 (copy), Maid (copy), RunService (copy)
        local v7 = v2:getValue()
        local v8 = v3:getValue()

        if not v7 or not v8 then
            return nil
        end

        local v9 = Maid.new()

        v9:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 33
            -- upvalues: v7 (copy), v8 (copy)
            v7.Rotation += 0.5
            v8.Rotation -= 0.25
        end))

        return function() -- line: 37
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 41
        -- upvalues: v4 (copy), v5 (copy), Maid (copy), TweenService (copy)
        local v10 = v4:getValue()
        local v11 = v5:getValue()

        if not v10 or not v11 then
            return nil
        end

        local v12 = Maid.new()
        local v13 = TweenService:Create(v10, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 5,
            Size = UDim2.fromScale(1.1, 1.1),
            Position = UDim2.new(0.5, 0, 0.3, 0)
        })
        local v14 = TweenService:Create(v10, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.35)
        })

        v12:GiveTask(v10.MouseEnter:Connect(function() -- line: 74
            -- upvalues: v13 (copy)
            v13:Play()
        end))
        v12:GiveTask(v10.MouseLeave:Connect(function() -- line: 77
            -- upvalues: v14 (copy)
            v14:Play()
        end))

        return function() -- line: 90
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t4 = {
        src.createElement("ImageButton", {
            [src.Ref] = v4,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.35),
            AnchorPoint = Vector2.new(0.5, 0.5),
            [src.Event.Activated] = function() -- line: 105
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy), BundleType (copy)
                if p1.BundleType == BundleType.NEW_PLAYER_BUNDLE and p1.EndTime ~= nil then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL, {
                        expiresAt = p1.EndTime
                    })

                    return nil
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.STORE_MENU_APP, {})
            end,
            BackgroundTransparency = 1
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0.1, 0)
            }),
            Image = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 1,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = v6.image
                })
            }),
            BackgroundEffectsContainer = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 0,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1.5, 1.5),
                    Image = BedwarsImageId.SOLID_BLURRED_CIRCLE
                }),
                src.createElement("ImageLabel", {
                    [src.Ref] = v2,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(2.2, 2.2),
                    Image = BedwarsImageId.SOLID_BLURRED_12_POINT_STAR,
                    BackgroundTransparency = 1,
                    ZIndex = 0
                }),
                src.createElement("ImageLabel", {
                    [src.Ref] = v3,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(2.2, 2.2),
                    Image = BedwarsImageId.SOLID_BLURRED_7_POINT_STAR,
                    BackgroundTransparency = 1,
                    ZIndex = 0
                })
            })
        }),
        TextContainer = src.createElement("Frame", {
            [src.Ref] = v5,
            Position = UDim2.fromScale(0.5, 0.7),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.25),
            BackgroundColor3 = Color3.fromRGB(255, 55, 6),
            ZIndex = 2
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
                ZIndex = 2,
                BackgroundTransparency = 1,
                Text = "Limited Offer!",
                TextScaled = true,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.new(Font.fromEnum(Enum.Font.FredokaOne).Family, Enum.FontWeight.Bold)
            })
        })
    }
    local v15 = #t4
    local v16 = p1.EndTime ~= nil and src.createElement(Countdown, {
        EndTime = p1.EndTime,
        TextLabel = {
            ZIndex = 3,
            TextStrokeTransparency = 0.3,
            TextScaled = true,
            Size = UDim2.fromScale(1.25, 0.22),
            TextXAlignment = Enum.TextXAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(20, 0, 28),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.8)
        },
        CountdownConfig = {
            seconds = false,
            minutes = true,
            hours = true,
            days = true
        }
    })

    if v16 then
        t4[v15 + 1] = v16
    end

    return src.createFragment({
        BundleSideButton = src.createElement(Empty, t1, t4)
    })
end

return {
    BundleSideButton = src2.new(src)(v1)
}
