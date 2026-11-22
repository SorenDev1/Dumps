-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 7
    -- upvalues: Maid (copy), src (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local StaffCharge = p1.staff:GetAttribute("StaffCharge")

    if StaffCharge == nil then
        StaffCharge = 0
    end

    local v2, v3 = useState(StaffCharge)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy), Maid (copy)
        local v4 = Maid.new()

        v4:GiveTask(p1.staff:GetAttributeChangedSignal("StaffCharge"):Connect(function() -- line: 17
            -- upvalues: p1 (copy), v3 (copy)
            local StaffCharge = p1.staff:GetAttribute("StaffCharge")

            if StaffCharge == nil then
                StaffCharge = 0
            end

            v3(StaffCharge)
        end))

        return function() -- line: 25
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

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
    local v5 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local icon = p1.icon

    t3.Image = if icon == nil then images.kits.warlock.warlock_staff_image else icon
    t3.BackgroundTransparency = 1
    t2[v5 + 1] = src.createElement("ImageLabel", t3, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t2[v5 + 2] = src.createElement("TextLabel", {
        Font = "LuckiestGuy",
        TextScaled = true,
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Text = tostring(v2) .. "%",
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.3
        })
    })

    return src.createElement("Frame", t1, t2)
end

return {
    MendingStaffChargeApp = src2.new(src)(v1)
}
