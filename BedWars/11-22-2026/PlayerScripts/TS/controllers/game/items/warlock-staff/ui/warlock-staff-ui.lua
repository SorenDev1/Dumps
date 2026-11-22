-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), images (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 1)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.667
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 2)
        })
    }
    local v2 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local icon = p1.icon

    t3.Image = if icon == nil then images.kits.warlock.warlock_staff_image else icon
    t3.BackgroundTransparency = 1
    t2[v2 + 1] = src.createElement("ImageLabel", t3, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t2[v2 + 2] = src.createElement("TextLabel", {
        Font = "LuckiestGuy",
        TextScaled = true,
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Text = tostring(p1.energyStacks),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.3
        })
    })

    return src.createElement("Frame", t1, t2)
end

return {
    WarlockStaffDisplay = src2.new(src)(v1)
}
