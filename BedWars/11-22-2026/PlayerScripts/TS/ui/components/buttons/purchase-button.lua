-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager, UILayers = out.ColorUtil, out.Empty, out.AudioManager, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent, "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), UILayers (copy), src (copy), BedwarsAppIds (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), PlaceUtil (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local t1 = {}

    for v4, v5 in p1 do
        t1[v4] = v5
    end

    t1.OnClick = nil
    t1.Title = nil
    t1.Cost = nil

    local t2 = {
        ImageTransparency = 1,
        BackgroundColor3 = Theme.mcGreen,
        BorderSizePixel = 0,
        [src.Event.MouseEnter] = function() -- line: 32
            -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
            v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 36
            -- upvalues: v3 (copy)
            v3(false)
        end,
        [src.Event.Activated] = function() -- line: 39
            -- upvalues: p1 (copy), Flamework (copy), UILayers (copy), BedwarsAppIds (copy), Theme (copy), PlaceUtil (copy)
            if not p1.EnablePurchaseNotInLobby and PlaceUtil.isLobbyServer() then
                if p1.OnClick then
                    p1.OnClick()
                end

                return nil
            end

            local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            local CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
            local t3 = {
                Title = "Purchase Error"
            }
            local Title = p1.Title

            if Title ~= nil then
                Title = string.lower(Title)
            end

            t3.Body = "Please go to the lobby in order to " .. tostring(Title) .. "."
            t3.PrimaryBtnProps = {
                Text = "OK",
                BackgroundColor3 = Theme.mcGreen
            }

            t3.OnPrimaryBtnClick = function() -- line: 61
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end

            t3.OnSecondaryBtnClick = function() -- line: 64
            end

            v6:openApp(CONFIRMATION_MODAL, t3)

            return nil
        end
    }

    for v7, v8 in t1 do
        t2[v7] = v8
    end

    local t4 = {}
    local v9 = #t4

    v2 = v2 and src.createElement("UIStroke", {
        Transparency = 0.35,
        Thickness = 2,
        Color = ColorUtil.brighten(p1.BackgroundColor3 or Theme.mcGreen, 0.3)
    }, {
        src.createElement("UIGradient", {
            Rotation = -90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 1),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })

    if v2 then
        t4[v9 + 1] = v2
    end

    local v10 = #t4

    t4[v10 + 1] = src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(1, 0.5)
            })
        })
    })
    t4[v10 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })

    local t6 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.075, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingBottom = UDim.new(0.075, 0),
            PaddingTop = UDim.new(0.075, 0)
        })
    }
    local v11 = #t7
    local v12 = p1.Title ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 0.4,
        Size = UDim2.fromScale(0.9, 0.375),
        Text = p1.Title,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v12 then
        t7[v11 + 1] = v12
    end

    local v13 = #t7
    local v14 = p1.Cost ~= nil

    if v14 then
        local Cost = p1.Cost

        local function v15(p3, p4) -- line: 143
            -- upvalues: p1 (copy), ColorUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy)
            local v16 = if p3 == nil then p3 else p3.Image
            local v17

            if v16 ~= nil then
                v17 = v16
            else
                local v18 = if p3 == nil then p3 else p3.bedcoin
                local BED_COIN_ICON = if v18 ~= 0 and v18 == v18 and v18 then BedwarsImageId.BED_COIN_ICON else nil

                if BED_COIN_ICON ~= nil then
                    v17 = BED_COIN_ICON
                else
                    local v19 = if p3 == nil then p3 else p3.robux

                    if v19 ~= 0 and v19 == v19 and v19 then
                        v17 = BedwarsImageId.ROBUX
                    end
                end
            end

            local custom = p3.custom

            if custom == nil then
                custom = p3.bedcoin

                if custom == nil then
                    custom = p3.robux
                end
            end

            local v20 = #p1.Cost
            local t8, v21, v22, v23

            if v17 == "" then
                v23 = true
            elseif not v17 or custom == 0 then
                v23 = true
            elseif custom == custom and custom then
                t8 = {
                    src.createElement(Empty, {
                        Size = UDim2.fromScale(1 / v20, 1)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0.03, 0)
                        }),
                        src.createElement("ImageLabel", {
                            LayoutOrder = 0,
                            SizeConstraint = "RelativeYY",
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            Image = v17
                        }, {
                            src.createElement("UIAspectRatioConstraint", {
                                AspectRatio = 1
                            })
                        }),
                        src.createElement("TextLabel", {
                            AutomaticSize = "X",
                            BackgroundTransparency = 1,
                            TextScaled = true,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(0, 1),
                            Text = tostring(custom),
                            TextColor3 = ColorUtil.WHITE,
                            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 1,
                                Transparency = 0.7,
                                Color = ColorUtil.BLACK
                            })
                        })
                    })
                }
                v21 = #t8
                v22 = p4 < v20 - 1 and src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Text = "or",
                    Size = UDim2.fromScale(0.1, 1),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }, {
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Transparency = 0.7,
                        Color = ColorUtil.BLACK
                    })
                })
                v23 = false
            else
                v23 = true
            end

            if v23 then
                return nil
            end

            if v22 then
                t8[v21 + 1] = v22
            end

            return src.createFragment(t8)
        end

        v14 = {}

        local n1 = 0

        for v24, v25 in Cost do
            local v26 = v15(v25, v24 - 1, Cost)

            if v26 ~= nil then
                n1 += 1
                v14[n1] = v26
            end
        end
    end

    local t9 = {
        Size = UDim2.fromScale(1, 0.6)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v27 = #t10

    if v14 then
        for v28, v29 in v14 do
            t10[v27 + v28] = v29
        end
    end

    t7[v13 + 1] = src.createElement(Empty, t9, t10)
    t4[v10 + 3] = src.createElement(Empty, t6, t7)

    return src.createElement("ImageButton", t2, t4)
end

return {
    PurchaseButton = src2.new(src)(v1)
}
