-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, _) -- line: 8
    -- upvalues: src (copy), Players (copy), Theme (copy), images (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.DisplayName
    end

    if LocalPlayer == nil then
        LocalPlayer = "ology"
    end

    return src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        Image = images.ui.leaderboard.leaderboard_header,
        Size = p1.Size
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            AutoLocalize = false,
            Text = LocalPlayer .. "'s Stats",
            Size = UDim2.fromScale(1, 0.5),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("TextLabel", {
            Text = "All-Time",
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(1, 0.35),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Theme.textPrimary
        })
    })
end

return {
    StatsBoardHeader = src2.new(src)(v1)
}
