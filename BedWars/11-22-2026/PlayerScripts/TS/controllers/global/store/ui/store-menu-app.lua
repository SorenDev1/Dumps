-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, EmptyButton = out.ColorUtil, out.DeviceUtil, out.Empty, out.EmptyButton
local Padding, ScaleComponent, SlideIn = out.Padding, out.ScaleComponent, out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Lighting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Lighting
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getEmoteAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").getEmoteAsset
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CloseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "close-button").CloseButton
local KitSkinStoreList = RuntimeLib.import(script, script.Parent, "kit-skins", "kit-skin-store-list").KitSkinStoreList
local AppNavbarVertical = RuntimeLib.import(script, script.Parent, "navbar", "app-navbar-vertical").AppNavbarVertical
local RobuxStore = RuntimeLib.import(script, script.Parent, "robux-store").RobuxStore
local UGCStoreList = RuntimeLib.import(script, script.Parent, "ugc-page", "ugc-store-list").UGCStoreList
local t1 = {
    Id = "RobuxStore",
    Element = src.createElement(RobuxStore, {
        AppId = "RobuxStore"
    })
}
local v1 = getEmoteAsset(EmoteType.LUCKY_GIFT)

t1.Icon = if v1 == nil then "" else v1
t1.Title = "Store"
t1.ElementProps = {
    FrameProps = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0)
    }
}

local t2 = {
    t1,
    {
        Id = "KitSkins",
        Title = "Kit Skins",
        Element = src.createElement(KitSkinStoreList, {
            AppId = "KitSkinList",
            FrameProps = {
                Size = UDim2.fromScale(0.95, 1),
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0)
            }
        }),
        Icon = BedwarsImageId.DODO_WHISPER_KIT_RENDER
    },
    {
        Id = "UGC",
        Title = "UGC",
        Element = src.createElement(UGCStoreList, {
            AppId = "UGCStoreList",
            FrameProps = {
                Size = UDim2.fromScale(0.95, 1),
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0)
            }
        }),
        Icon = BedwarsImageId.DODO_BIRD_SHOULDER_BUDDY_UGC_RENDER
    }
}

local function v2(p1, p2) -- line: 75
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Lighting (copy), ClientStore (copy), BedwarsAppIds (copy), getEmoteAsset (copy), getBedwarsKitMeta (copy), EmoteType (copy), Theme (copy), CloseButton (copy), AppNavbarVertical (copy), t2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(if p1.DefaultPageId == "KitSkins" then t2[2] else t2[1])
    local v5 = UDim2.fromOffset(820, 520)
    local v6 = src.createRef()
    local v7 = src.createRef()

    useEffect(function() -- line: 82
        -- upvalues: DeviceUtil (copy), KnitClient (copy), Maid (copy), make (copy), Lighting (copy)
        local v8 = Maid.new()
        local v9 = make("BlurEffect", {
            Name = "UIBlurEffect",
            Parent = Lighting
        })

        v9.Size = 12
        v8:GiveTask(v9)

        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.FovController:playUIOpenFOVTween()
            KnitClient.Controllers.HotbarController:hideHotbar("store-menu-app")
            KnitClient.Controllers.LobbyHudController:hideLobbyHud("store-menu-app")

            if DeviceUtil.isMobileControls() then
                KnitClient.Controllers.MobileUiController:hideUi("store-menu-app")
            end
        end

        return function() -- line: 101
            -- upvalues: v8 (copy), DeviceUtil (copy), KnitClient (copy)
            v8:DoCleaning()

            if DeviceUtil.isMobileControls() then
                KnitClient.Controllers.MobileUiController:unhideUi("store-menu-app")
            end

            KnitClient.Controllers.FovController:playUICloseFOVTween()
            KnitClient.Controllers.HotbarController:unhideHotbar("store-menu-app")
            KnitClient.Controllers.LobbyHudController:unhideLobbyHud("store-menu-app")
        end
    end, {})

    local function v10() -- line: 112
        -- upvalues: v3 (copy)
        return v3.Element
    end

    local function v11() -- line: 115
        -- upvalues: v3 (copy), v7 (copy), v10 (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), src (copy)
        local t3 = {
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 1 or 1, 1),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        }
        local t4 = {}
        local _ = #t4
        local t5 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            AutomaticCanvasSize = "Y",
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 4,
            ScrollBarImageTransparency = 0.3,
            ScrollBarImageColor3 = ColorUtil.WHITE,
            ClipsDescendants = false,
            [src.Ref] = v7
        }
        local t6 = {
            src.createElement(Padding, {
                Padding = {
                    Right = 16
                }
            })
        }
        local v12 = #t6
        local t7 = {}
        local ElementProps = v3.ElementProps

        if ElementProps then
            for v13, v14 in ElementProps do
                t7[v13] = v14
            end
        end

        t6[v12 + 1] = src.createElement(v10, t7)
        t4.ContentScrollingFrame = src.createElement("ScrollingFrame", t5, t6)

        return src.createFragment({
            Content = src.createElement(Empty, t3, t4)
        })
    end

    local function v15() -- line: 155
        -- upvalues: v11 (copy), SlideIn (copy), src (copy)
        return src.createElement(SlideIn, {
            TweenInfo = TweenInfo.new(0.12, Enum.EasingStyle.Cubic),
            StartPosition = UDim2.fromScale(0, 0.15)
        }, { src.createElement(v11) })
    end

    local t8 = {
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        [src.Ref] = v6
    }
    local t9 = {
        DarkBackground = src.createElement("Frame", {
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 48))
                })
            })
        })
    }
    local _ = #t9
    local t10 = {
        Modal = true,
        Size = v5,
        Position = UDim2.new(0.5, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t11 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.8,
            MaximumSize = Vector2.new(v5.X.Offset * 2.25, v5.Y.Offset * 2.25),
            ScreenPadding = Vector2.new(24, 24)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.07, Theme.topBarGuiInset),
            PaddingBottom = UDim.new(0.04, 0)
        })
    }
    local _ = #t11
    local t12 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t13 = {}
    local v16 = #t13
    local t14 = {}
    local t15 = {}
    local v17 = #t15
    local v18 = #t2

    table.move(t2, 1, v18, v17 + 1, t15)

    local v19 = v17 + v18
    local t16 = {
        Id = "Kits"
    }
    local v20

    if ClientStore:getState().Bedwars.kit then
        v20 = getBedwarsKitMeta(ClientStore:getState().Bedwars.kit).renderImage
    else
        v20 = getEmoteAsset(EmoteType.LUCKY_GIFT)

        if v20 == nil then
            v20 = ""
        end
    end

    t16.Icon = v20
    t16.Title = "Kits"
    t15[v19 + 1] = t16
    t14.NavButtons = t15
    t14.ActiveAppId = v3.Id

    t14.SetActiveAppId = function(p3) -- line: 232
        -- upvalues: v3 (copy), v4 (copy), v7 (copy), Flamework (copy), BedwarsAppIds (copy), t2 (copy)
        local v21

        for v22, v23 in t2 do
            local _ = v22 - 1

            if v23.Id == p3 == true then
                v21 = v23
                break
            end

            v21 = nil
        end

        if v21 then
            v4(v21)
        end

        local v24 = v7:getValue()

        if p3 == "Kits" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {})
        elseif p3 == "Daily" and v24 then
            local function v25(p4) -- line: 253
                -- upvalues: v24 (copy)
                local v26 = v24

                if v24 ~= nil then
                    v26 = v24:FindFirstChild(p4)
                end

                if v26 then
                    v24.CanvasPosition = Vector2.new(0, v26.AbsolutePosition.Y - v24.AbsolutePosition.Y)
                end
            end

            if v3.Id == "RobuxStore" then
                local v27 = if v24 == nil then v24 else v24:FindFirstChild("BedCoinsTitle")

                if v27 then
                    v24.CanvasPosition = Vector2.new(0, v27.AbsolutePosition.Y - v24.AbsolutePosition.Y)
                end
            else
                local function v28(p5) -- line: 265
                    return p5.Id == "RobuxStore"
                end

                local v29

                for v30, v31 in t2 do
                    local _ = v30 - 1

                    if v31.Id == "RobuxStore" == true then
                        v29 = v31
                        break
                    end

                    v29 = nil
                end

                if v29 then
                    v4(v29)
                    task.delay(1, function() -- line: 280
                        -- upvalues: v25 (copy)
                        return v25("BedCoinsTitle")
                    end)
                end
            end
        end
    end

    t14.FrameProps = {
        Position = UDim2.fromScale(-0.085, 0.6),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    t13[v16 + 1] = src.createElement(AppNavbarVertical, t14)
    t13[v16 + 2] = src.createElement(CloseButton, {
        OnClick = function() -- OnClick | line: 295
            -- upvalues: p1 (copy), v6 (copy), Flamework (copy), KnitClient (copy), Lighting (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
            task.delay(3, function() -- line: 297
                -- upvalues: v6 (copy), KnitClient (copy), Lighting (copy)
                if not v6:getValue() then
                    return
                end

                local v33 = v6:getValue()

                if v33 ~= nil then
                    v33:Destroy()
                end

                local UIBlurEffect = Lighting:FindFirstChild("UIBlurEffect")

                if UIBlurEffect ~= nil then
                    UIBlurEffect:Destroy()
                end

                KnitClient.Controllers.FovController:playUICloseFOVTween()
                KnitClient.Controllers.HotbarController:mountHotbar()
                KnitClient.Controllers.LobbyHudController:mountLobbyHud()
            end)
        end,
        ButtonProps = {
            Position = UDim2.fromScale(1.02, 0),
            AnchorPoint = Vector2.new(0, 0),
            Size = UDim2.fromScale(0.1, 0.1)
        }
    })
    t13.Content = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0, 0),
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0.05, 0)
        }),
        src.createElement(v15)
    })
    t11.Body = src.createElement(Empty, t12, t13)
    t9.StoreApp = src.createElement(EmptyButton, t10, t11)

    return src.createElement("ScreenGui", t8, t9)
end

local v34 = src2.new(src)(v2)

return {
    StoreMenuApp = src3.connect(function(_, p7) -- line: 337
        local t18 = {}

        for v35, v36 in p7 do
            t18[v35] = v36
        end

        return t18
    end)(v34)
}
