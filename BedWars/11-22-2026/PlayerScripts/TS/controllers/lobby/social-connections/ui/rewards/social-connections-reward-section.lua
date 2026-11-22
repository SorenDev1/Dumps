-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ImageId = out.ColorUtil, out.DeviceUtil, out.ImageId
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ImageId (copy), KnitClient (copy), src (copy), BattlePassUtils (copy), Theme (copy)
    local _ = p2.useState
    local v2 = if DeviceUtil.isHoarceKat() or KnitClient.Controllers.SocialConnectionsController.policyDiscordAllowed then 2 else 1
    local v3 = p1.CompletedCount == v2

    return src.createElement("Frame", {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.1, 0.5),
            Size = UDim2.fromOffset(36, 36),
            Image = if v3 then ImageId.UNLOCK_SOLID else ImageId.LOCK_SOLID
        }),
        src.createElement("Frame", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8)
            }),
            src.createElement("TextLabel", {
                RichText = true,
                TextSize = 16,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = (if v3 then "<b><font color=\"#30C35C\">Unlocked</font></b>" else "Complete all tasks to unlock") .. " (<font color=\"#FFFFFF\">" .. tostring(p1.CompletedCount) .. "</font>/" .. tostring(v2) .. ")",
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Center,
                Font = Enum.Font.Roboto
            }),
            src.createElement("Frame", {
                AutomaticSize = "XY",
                BackgroundTransparency = 0.7,
                LayoutOrder = 2,
                Size = UDim2.new(DeviceUtil.isSmallScreen() and 0.5 or 0, 0, 0, 0),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10)
                }),
                src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(16, 16),
                    Image = BattlePassUtils.BATTLE_PASS_SEASON_ICON
                }),
                src.createElement("TextLabel", {
                    Text = "<b>+20%</b> Battle Pass XP",
                    RichText = true,
                    TextSize = 16,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 28, 0.5, 0),
                    Size = UDim2.new(0, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = Enum.Font.Roboto
                })
            })
        })
    })
end

return {
    SocialConnectionsRewardSection = src2.new(src)(v1)
}
