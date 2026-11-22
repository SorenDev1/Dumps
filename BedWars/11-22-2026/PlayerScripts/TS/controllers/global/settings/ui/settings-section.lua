-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Text = p1.Title,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 17,
                MinTextSize = 12
            })
        })
    }
    local v4 = #t2
    local v5 = p1[src.Children]

    if v5 then
        for v6, v7 in v5 do
            if type(v6) == "number" then
                t2[v4 + v6] = v7
            else
                t2[v6] = v7
            end
        end
    end

    return src.createElement(Empty, t1, t2)
end

return {
    SettingsSection = src2.new(src)(v1)
}
