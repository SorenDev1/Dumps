-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v1 = RuntimeLib.import(script, script.Parent.Parent, "halloween-ability-selection-constants")
local ClassSelectionColors, highlightNumbers = v1.ClassSelectionColors, v1.highlightNumbers

return {
    HalloweenClassInfoRow = function(p1) -- HalloweenClassInfoRow | line: 11
        -- upvalues: DeviceUtil (copy), src (copy), ClassSelectionColors (copy), highlightNumbers (copy)
        local v2 = p1.Icon ~= nil
        local v3 = if v2 then 54 else 0
        local v4 = UDim.new(0, if DeviceUtil.isSmallScreen() then 6 else 12)
        local t1 = {
            BorderSizePixel = 0,
            LayoutOrder = p1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = ClassSelectionColors.PANEL
        }
        local t3 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            src.createElement("UIPadding", {
                PaddingTop = v4,
                PaddingBottom = v4,
                PaddingLeft = UDim.new(0, v2 and 8 or 12),
                PaddingRight = UDim.new(0, 12)
            })
        }
        local v6 = #t3
        local v7 = v2 and src.createFragment({
            Icon = src.createElement("ImageLabel", {
                Size = UDim2.new(0, 44, 0, 44),
                BackgroundColor3 = ClassSelectionColors.CARD,
                Image = p1.Icon
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                })
            })
        })

        if v7 then
            t3[v6 + 1] = v7
        end

        local _ = #t3
        local v8 = p1.Description ~= nil

        if v8 then
            local t4 = {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                RichText = true,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = highlightNumbers(p1.Description),
                Font = Enum.Font.Gotham,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }
            local DescriptionTransparency = p1.DescriptionTransparency

            t4.TextTransparency = if DescriptionTransparency == nil then 0 else DescriptionTransparency
            t4.TextSize = 18
            t4.TextWrapped = true
            t4.TextXAlignment = Enum.TextXAlignment.Left
            v8 = src.createFragment({
                Description = src.createElement("TextLabel", t4)
            })
        end

        local t5 = {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, v3, 0, 0),
            Size = UDim2.new(1, -v3, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }
        local t6 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 2)
            }),
            Name = src.createElement("TextLabel", {
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                TextSize = 20,
                Size = UDim2.new(1, 0, 0, 24),
                Text = p1.Name,
                Font = Enum.Font.GothamBold,
                TextColor3 = ClassSelectionColors.CARD_NAME,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            })
        }
        local v9 = #t6

        if v8 then
            t6[v9 + 1] = v8
        end

        t3.Text = src.createElement("Frame", t5, t6)

        return src.createElement("Frame", t1, t3)
    end
}
