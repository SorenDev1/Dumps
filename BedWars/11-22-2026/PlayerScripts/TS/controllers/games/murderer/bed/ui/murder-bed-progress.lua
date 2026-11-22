-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, Empty, ProgressBar, TimedProgressBar = out.Countdown, out.Empty, out.ProgressBar, out.TimedProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants")
local MurderBedState, MurderGameConstants = v1.MurderBedState, v1.MurderGameConstants
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local billboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images").ui.common.billboard

local function v2(p1, p2) -- line: 17
    -- upvalues: Countdown (copy), Empty (copy), ProgressBar (copy), TimedProgressBar (copy), src (copy), Workspace (copy), MurderBedState (copy), MurderGameConstants (copy), getItemMeta (copy), billboard (copy)
    local _ = p2.useState
    local v3 = MurderGameConstants:getBedStageInfo(p1.BedStage)
    local t1 = {
        StudsOffsetWorldSpace = Vector3.new(0, 4.5, 1.5),
        ResetOnSpawn = false,
        MaxDistance = 200,
        Adornee = p1.Adornee,
        Size = UDim2.fromScale(6, 3.5)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = billboard,
        ImageColor3 = Color3.fromRGB(255, 18, 87)
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.6),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.68)
    }
    local t6 = {
        if p1.BedStage > #MurderGameConstants.BED_REPAIR_STAGES then src.createFragment({
            Title = src.createElement("TextLabel", {
                Text = "<b>BED REPAIRED!</b>",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                RichText = true,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.25),
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }) else src.createFragment({
            Title = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                RichText = true,
                TextScaled = true,
                Text = "<b>Repair Bed (Stage " .. tostring(p1.BedStage) .. " of " .. tostring(#MurderGameConstants.BED_REPAIR_STAGES) .. ")</b>",
                Size = UDim2.fromScale(1, 0.25),
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local _ = #t6
    local t9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.75),
        Position = UDim2.fromScale(0, 0.35)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        })
    }
    local v6 = #t10
    local v7 = p1.BedState == MurderBedState.IDLE and v3 and src.createFragment({
        src.createElement(ProgressBar, {
            AcceptZero = true,
            Size = UDim2.fromScale(1, 0.3),
            Progress = p1.Progress / v3.cost,
            BarColor = Color3.fromRGB(255, 179, 64)
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.6)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.2, 0.8),
                Image = getItemMeta(v3.currency).image
            }),
            ProgressText = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                RichText = true,
                TextScaled = true,
                LayoutOrder = 3,
                Text = "<b>(" .. tostring(p1.Progress) .. "/" .. tostring(v3.cost) .. ") " .. getItemMeta(v3.currency).displayName .. "</b>",
                Size = UDim2.fromScale(0.77, 0.8),
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })

    if v7 then
        t10[v6 + 1] = v7
    end

    local v10 = #t10
    local v11 = p1.BedState == MurderBedState.REPAIRING and v3 and src.createFragment({
        src.createElement(TimedProgressBar, {
            Size = UDim2.fromScale(1, 0.35),
            EndTime = Workspace:GetServerTimeNow() + v3.repairDuration
        }),
        src.createElement(Countdown, {
            PreText = "Repairing ",
            PostText = "s",
            EndTime = Workspace:GetServerTimeNow() + v3.repairDuration,
            CountdownConfig = {
                days = false,
                hours = false,
                minutes = false
            },
            TextLabel = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                RichText = true,
                TextScaled = true,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.3),
                Font = Enum.Font.RobotoMono,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }
        })
    })

    if v11 then
        t10[v10 + 1] = v11
    end

    t6.Body = src.createElement("Frame", t9, t10)
    t4.UsableArea = src.createElement("Frame", t5, t6)
    t2.BillboardFrame = src.createElement("ImageLabel", t3, t4)

    return src.createElement("BillboardGui", t1, t2)
end

return {
    MurderBed = src2.new(src)(v2)
}
