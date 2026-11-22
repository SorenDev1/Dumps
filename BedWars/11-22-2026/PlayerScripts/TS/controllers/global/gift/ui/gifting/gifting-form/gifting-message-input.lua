-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TextBoxCharacterCounter = RuntimeLib.import(script, script.Parent, "text-box-character-counter").TextBoxCharacterCounter

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy), TextBoxCharacterCounter (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = src.createRef()

    local function v3(p3) -- line: 13
        -- upvalues: p1 (copy)
        if #p3.Text > 100 then
            p3.Text = string.sub(p3.Text, 0, 100)

            return nil
        end

        p1.SetMessage(p3.Text)
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            Text = "Message",
            TextTransparency = 0.3,
            RichText = true,
            TextSize = 20,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.13, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            BackgroundColor3 = Theme.backgroundTertiary,
            Size = UDim2.fromScale(1, 0.7)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            }),
            src.createElement("TextBox", {
                Size = UDim2.fromScale(1, 1),
                Text = "",
                PlaceholderText = "message",
                BackgroundTransparency = 1,
                BackgroundColor3 = Theme.backgroundTertiary,
                BorderSizePixel = 0,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                PlaceholderColor3 = Color3.fromRGB(107, 110, 136),
                MultiLine = true,
                TextWrapped = true,
                TextSize = 20,
                Font = Enum.Font.Roboto,
                ClearTextOnFocus = false,
                [src.Ref] = v2,
                AutoLocalize = false,
                [src.Change.Text] = v3
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12)
                })
            })
        }),
        src.createElement(TextBoxCharacterCounter, {
            MaxCharCount = 100,
            LayoutOrder = 3,
            TextBox = v2
        })
    })
end

return {
    GiftingMessageInput = src2.new(src)(v1)
}
