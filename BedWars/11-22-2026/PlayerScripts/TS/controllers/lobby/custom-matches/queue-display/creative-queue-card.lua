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
        -- upvalues: v3 (copy), v4 (copy), Maid (copy)
        local v6 = Maid.new()
        local v7 = true

        v6:GiveTask(function() -- line: 23
            -- upvalues: v7 (ref)
            v7 = false

            return v7
        end)
        v3(false)
        task.delay(0.5, function() -- line: 28
            -- upvalues: v7 (ref), v3 (copy), v4 (copy)
            if not v7 then
                return nil
            end

            local v8 = v4:getValue()

            if v8 ~= nil then
                v8 = v8.IsLoaded
            end

            if v8 == true then
                return
            end

            v3(true)

            while true do
                local v9 = task.wait(0.05)

                if v9 ~= 0 and v9 == v9 then
                    v9 = v9 and v7
                end

                if v9 ~= 0 and v9 == v9 and v9 then
                    local v10 = v4:getValue()

                    if v10 ~= nil then
                        v10 = v10.IsLoaded
                    end

                    if v10 == true then
                        break
                    end

                    continue
                end

                return
            end

            v3(false)
        end)

        return function() -- line: 59
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, { p1.DisplayDto })

    local DisplayDto2 = p1.DisplayDto

    if DisplayDto2 then
        local t1 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7213114754098361, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t4 = {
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
        local v14 = #t4
        local t5 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.7213114754098361)
        }
        local t6 = {}
        local t9 = {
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

        for v15, v16 in t9 do
            t6[v15] = v16
        end

        local v17 = #t6
        local v18 = v2 and src.createElement("ImageLabel", {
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

        if v18 then
            t6[v17 + 1] = v18
        end

        t4[v14 + 1] = src.createElement(Empty, t5, t6)
        t4[v14 + 2] = src.createElement("TextLabel", {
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
        DisplayDto2 = src.createElement("Frame", t1, t4)
    end

    local t10 = {
        AlwaysOnTop = true,
        MaxDistance = 90,
        Adornee = p1.Adornee,
        Enabled = p1.DisplayDto ~= nil
    }
    local t11 = {}
    local v19 = #t11

    if DisplayDto2 then
        t11[v19 + 1] = DisplayDto2
    end

    return src.createElement("SurfaceGui", t10, t11)
end

return {
    CreativeQueueCard = src2.new(src)(v1)
}
