-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ImageId, StringUtil = out.ColorUtil, out.DeviceUtil, out.ImageId, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, _) -- line: 10
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ImageId (copy), StringUtil (copy), src (copy)
    local function v2() -- line: 12
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy)
        return src.createFragment({
            MissionDescription = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 20,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.6, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = "<b>" .. p1.Mission.description .. "</b>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        })
    end

    local function v3() -- line: 28
        -- upvalues: p1 (copy), ColorUtil (copy), DeviceUtil (copy), ImageId (copy), StringUtil (copy), src (copy)
        local t1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.4, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }
        local t2 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v4 = #t2
        local reward = p1.Mission.reward

        if reward ~= nil then
            reward = reward.icon
        end

        if reward == nil then
            reward = ImageId.TICKET
        end

        local t3 = {
            Image = reward,
            Size = UDim2.fromOffset(20, 20),
            ScaleType = "Fit",
            BackgroundTransparency = 1
        }

        t2[v4 + 1] = src.createElement("ImageLabel", t3)
        t2.MissionReward = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            RichText = true,
            TextSize = 20,
            Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 38 or 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = "<b>" .. StringUtil.formatNumberWithCommas(p1.Mission.rewardAmount) .. "</b>",
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        })

        return src.createFragment({
            MissionRewardWrapper = src.createElement("Frame", t1, t2)
        })
    end

    return src.createFragment({
        MissionDescriptionWrapper = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(v2),
            src.createElement(v3)
        })
    })
end

return {
    MissionDescriptionRow = src2.new(src)(v1)
}
