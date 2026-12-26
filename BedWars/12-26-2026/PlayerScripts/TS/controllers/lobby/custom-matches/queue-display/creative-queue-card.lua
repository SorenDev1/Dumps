-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), Maid (copy), src (copy), images (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v2, v3 = useState(false)
    local v4 = useState(src.createRef())
    local DisplayDto = p1.DisplayDto

    if DisplayDto ~= nil then
        DisplayDto = DisplayDto.blobData.thumbnailImage
    end

    local v5 = if DisplayDto == "" or not DisplayDto then images.ui.common.placeholders.no_image else "rbxassetid://" .. string.gsub(p1.DisplayDto.blobData.thumbnailImage, "rbxassetid://", "")

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), Maid (copy)
        v3(false)

        if not p1.DisplayDto then
            return nil
        end

        local v7 = Maid.new()

        v7:GiveTask(task.delay(0.5, function() -- line: 26
            -- upvalues: v7 (copy), v3 (copy), v4 (copy)
            local v8 = v4:getValue()

            if not v8 or v8.IsLoaded then
                return nil
            end

            v7:GiveTask(v8:GetPropertyChangedSignal("IsLoaded"):Once(function() -- line: 31
                -- upvalues: v3 (copy)
                return v3(false)
            end))
            v3(true)
        end))

        return function() -- line: 36
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {
        v5,
        p1.DisplayDto ~= nil
    })

    local DisplayDto2 = p1.DisplayDto

    if DisplayDto2 then
        local t2 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7213114754098361, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t5 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0.03278688524590164, 0)
            }),
            src.createElement("Frame", {
                LayoutOrder = 1,
                BackgroundTransparency = 0.45,
                Size = UDim2.fromScale(1, 0.09836065573770492),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0.045454545454545456, 0)
                }),
                src.createElement("Frame", {
                    LayoutOrder = 1,
                    BackgroundColor3 = ColorUtil.hexColor(16719390),
                    Size = UDim2.fromScale(0.2727272727272727, 1)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.08, 0)
                    }),
                    src.createElement("TextLabel", {
                        Text = "LIVE",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Font = Enum.Font.ArialBold,
                        Size = UDim2.fromScale(0.95, 0.95),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center
                    })
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 2,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Text = tostring(p1.DisplayDto.players) .. " playing",
                    Font = Enum.Font.ArialBold,
                    Size = UDim2.fromScale(0.7272727272727273, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        }
        local v13 = #t5
        local t6 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.7213114754098361)
        }
        local t7 = {}
        local t10 = {
            src.createElement("ImageLabel", {
                [src.Ref] = v4,
                Size = UDim2.fromScale(1, 1),
                Image = v5,
                ScaleType = Enum.ScaleType.Crop,
                BackgroundColor3 = ColorUtil.BLACK,
                BackgroundTransparency = v2 and 1 or 0.8,
                ImageTransparency = v2 and 1 or 0.2
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.08, 0)
                })
            })
        }

        for v14, v15 in t10 do
            t7[v14] = v15
        end

        local v16 = #t7
        local v17 = v2 and src.createElement("ImageLabel", {
            ImageTransparency = 0.2,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = images.ui.custom_match.creative_queue_card_background,
            ScaleType = Enum.ScaleType.Crop
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.08, 0)
            })
        })

        if v17 then
            t7[v16 + 1] = v17
        end

        t5[v13 + 1] = src.createElement(Empty, t6, t7)
        t5[v13 + 2] = src.createElement("TextLabel", {
            LayoutOrder = 3,
            TextScaled = true,
            BackgroundTransparency = 0.45,
            AutoLocalize = false,
            Text = p1.DisplayDto.blobData.mapTitle,
            Font = Enum.Font.ArialBold,
            Size = UDim2.fromScale(1, 0.19672131147540983),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            BackgroundColor3 = ColorUtil.BLACK
        })
        DisplayDto2 = src.createElement("Frame", t2, t5)
    end

    local t11 = {
        AlwaysOnTop = true,
        MaxDistance = 90,
        Adornee = p1.Adornee,
        Enabled = p1.DisplayDto ~= nil
    }
    local t12 = {}
    local v18 = #t12

    if DisplayDto2 then
        t12[v18 + 1] = DisplayDto2
    end

    return src.createElement("SurfaceGui", t11, t12)
end

return {
    CreativeQueueCard = src2.new(src)(v1)
}
