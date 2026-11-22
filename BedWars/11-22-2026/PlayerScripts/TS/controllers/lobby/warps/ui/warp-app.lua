-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, ColorUtil, DarkBackground = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.ColorUtil, out.DarkBackground
local DeviceUtil, Empty, IconButton, Padding = out.DeviceUtil, out.Empty, out.IconButton, out.Padding
local ScaleComponent, SlideIn = out.ScaleComponent, out.SlideIn
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lobby-warps", "lobby-warps")
local LobbyWarp, LobbyWarpMeta = v2.LobbyWarp, v2.LobbyWarpMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v3(p1, p2) -- line: 25
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), v1 (copy), src (copy), BedwarsImageId (copy), LobbyWarp (copy), LobbyWarpMeta (copy), default (copy), Theme (copy)
    local _ = p2.useState

    local function v4() -- line: 32
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v5 = #t2
    local t3 = {}
    local v6 = #t3
    local t4 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Modal = true,
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(190, 200),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(800, 459),
            ScreenPadding = Vector2.new(24, 24)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        }),
        Header = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.1)
        }, {
            src.createElement(Padding, {
                Padding = {
                    Top = 4,
                    Left = 6,
                    Right = 6
                }
            }),
            src.createElement("TextLabel", {
                Text = "Warps",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.5, 1),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            CloseButton = src.createElement(IconButton, {
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = "RelativeYY",
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(0.99, 0.01),
                Image = BedwarsImageId.X,
                [src.Event.Activated] = function() -- line: 91
                    -- upvalues: v4 (copy)
                    v4()
                end
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    }
    local _ = #t5
    local t8 = {
        Position = UDim2.fromScale(0, 0.1),
        Size = UDim2.fromScale(1, 0.75)
    }
    local t9 = {
        src.createElement(Padding, {
            Padding = {
                Top = 8,
                Left = 12,
                Right = 12
            }
        })
    }
    local v7 = #t9
    local v8 = v1.values(LobbyWarp)

    local function v9(p3) -- line: 117
        -- upvalues: v4 (copy), ButtonComponent (copy), src (copy), LobbyWarpMeta (copy), default (copy)
        local v10 = LobbyWarpMeta[p3]

        return src.createElement(ButtonComponent, {
            Size = UDim2.new(1, 0, 0, 18),
            Text = string.upper(v10.name),
            OnClick = function() -- OnClick | line: 122
                -- upvalues: p3 (copy), v4 (copy), default (copy)
                default.Client:Get("LobbyRequestTeleportToLocation"):SendToServer(p3)
                v4()
            end
        })
    end

    local v11 = table.create(#v8)

    for v12, v13 in v8 do
        v11[v12] = v9(v13, v12 - 1, v8)
    end

    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 6)
        })
    }
    local v14 = #t11

    for v15, v16 in v11 do
        t11[v14 + v15] = v16
    end

    t9[v7 + 1] = src.createElement(AutoCanvasScrollingFrame, {}, t11)
    t5.Body = src.createElement(Empty, t8, t9)
    t3[v6 + 1] = src.createElement("ImageButton", t4, t5)
    t2[v5 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        WarpAppScreenGui = src.createElement("ScreenGui", t1, t2)
    })
end

local v17 = src2.new(src)(v3)

return {
    WarpApp = src3.connect(function(_, p5) -- line: 153
        local t12 = {}

        for v18, v19 in p5 do
            t12[v18] = v19
        end

        return t12
    end)(v17)
}
