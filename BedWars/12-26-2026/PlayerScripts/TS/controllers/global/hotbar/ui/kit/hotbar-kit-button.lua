-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ImageId = out.ColorUtil, out.Empty, out.ImageId
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HotbarKitButton = src.Component:extend("HotbarKitButton")

function HotbarKitButton.init(p1) -- line: 17
    -- upvalues: Maid (copy), src (copy)
    p1.bgRef = src.createRef()
    p1.hoverMaid = Maid.new()
end

function HotbarKitButton.openKitShop(_) -- line: 21
    -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
        SelectedKit = ClientStore:getState().Bedwars.kit
    })
end

function HotbarKitButton.render(p3) -- line: 26
    -- upvalues: ColorUtil (copy), Empty (copy), ImageId (copy), src (copy), TweenService (copy), Theme (copy)
    return src.createElement(Empty, {
        Size = UDim2.fromScale(0.3, 0.5),
        LayoutOrder = p3.props.LayoutOrder
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.061224489795918
        }),
        src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundPrimary,
            BorderSizePixel = 0,
            [src.Event.MouseEnter] = function(_) -- line: 39
                -- upvalues: p3 (copy), TweenService (copy)
                p3.hoverMaid:DoCleaning()

                local v2 = TweenService:Create(p3.bgRef:getValue(), TweenInfo.new(0.12), {
                    BackgroundTransparency = 0.9
                })

                v2:Play()
                p3.hoverMaid:GiveTask(function() -- line: 45
                    -- upvalues: v2 (copy)
                    v2:Cancel()
                end)
            end,
            [src.Event.MouseLeave] = function(_) -- line: 49
                -- upvalues: p3 (copy), TweenService (copy)
                p3.hoverMaid:DoCleaning()

                local v3 = TweenService:Create(p3.bgRef:getValue(), TweenInfo.new(0.12), {
                    BackgroundTransparency = 1
                })

                v3:Play()
                p3.hoverMaid:GiveTask(function() -- line: 55
                    -- upvalues: v3 (copy)
                    v3:Cancel()
                end)
            end,
            [src.Event.MouseButton1Click] = function() -- line: 59
                -- upvalues: p3 (copy)
                p3:openKitShop()
            end,
            AutoButtonColor = false
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("Frame", {
                [src.Ref] = p3.bgRef,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE,
                BackgroundTransparency = 1,
                BorderSizePixel = 0
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.05, 0)
                })
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center"
                }),
                src.createElement(Empty, {
                    SizeConstraint = "RelativeYY",
                    Size = UDim2.fromScale(0.5, 0)
                }),
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0.6, 0.6),
                    Image = ImageId.SHIELD
                }),
                src.createElement("TextLabel", {
                    Text = "Kit",
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    Size = UDim2.fromScale(1.611224489795918, 0.55),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                }),
                src.createElement(Empty, {
                    SizeConstraint = "RelativeYY",
                    Size = UDim2.fromScale(0.2, 0)
                })
            })
        })
    })
end

return {
    HotbarKitButton = HotbarKitButton
}
