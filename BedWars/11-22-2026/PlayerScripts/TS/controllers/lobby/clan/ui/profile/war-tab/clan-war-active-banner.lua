-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, Empty = out.ColorUtil, out.Countdown, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Countdown (copy), Empty (copy), src (copy), ClanWarUtils (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.22),
        BackgroundColor3 = Color3.fromRGB(51, 53, 94)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    return src.createFragment({
        Header = src.createElement("Frame", t1, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.175, 0),
                PaddingBottom = UDim.new(0.175, 0),
                PaddingLeft = UDim.new(0.04, 0),
                PaddingRight = UDim.new(0.04, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Image = ClanWarUtils.CLAN_WAR_LOGO,
                ScaleType = Enum.ScaleType.Fit
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.7, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.03, 0)
                }),
                Title = src.createElement("TextLabel", {
                    Text = "<b>CLAN WAR</b>",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.45),
                    TextColor3 = Theme.textPrimary
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                }),
                WarDates = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    TextTransparency = 0.3,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.25),
                    Text = os.date("%x %I:%M %p", ClanWarUtils.clanWarResetTime:getNextWeeklyResetTime() - 604800) .. " - " .. os.date("%x %I:%M %p", ClanWarUtils.clanWarResetTime:getNextWeeklyResetTime()),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                }),
                WarCountdown = src.createElement(Countdown, {
                    PreText = "<font transparency=\".3\">Ends In:</font> ",
                    EndTime = ClanWarUtils.clanWarResetTime:getNextWeeklyResetTime(),
                    TextLabel = {
                        TextScaled = true,
                        RichText = true,
                        TextXAlignment = "Left",
                        TextYAlignment = "Center",
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(1, 0.3),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = ColorUtil.WHITE
                    }
                })
            })
        })
    })
end

return {
    ClanWarActiveBanner = src2.new(src)(v1)
}
