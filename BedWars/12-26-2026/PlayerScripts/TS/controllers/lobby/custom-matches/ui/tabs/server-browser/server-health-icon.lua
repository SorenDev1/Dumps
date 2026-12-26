-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ImageId, TooltipContainer = out.AutoSizedText, out.ImageId, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ServerHealthMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "server-health", "server-health-state").ServerHealthMeta

local function v1(p1, p2) -- line: 10
    -- upvalues: AutoSizedText (copy), ImageId (copy), TooltipContainer (copy), src (copy), ServerHealthMeta (copy)
    local _ = p2.useState

    return src.createFragment({
        ServerHealthStateIcon = src.createElement("ImageLabel", {
            ImageTransparency = 0,
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = ImageId.WIFI_SOLID,
            ImageColor3 = ServerHealthMeta[p1.serverHealthState].color,
            LayoutOrder = p1.layoutOrder
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    TextSize = 16,
                    Text = "Server Health: " .. p1.serverHealthState,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    })
end

return {
    ServerHealthIcon = src2.new(src)(v1)
}
