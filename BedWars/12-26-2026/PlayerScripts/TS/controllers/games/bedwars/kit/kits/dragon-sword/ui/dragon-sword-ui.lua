-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), Workspace (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = useState(Maid.new())
    local v3, v4 = useState("")

    useEffect(function() -- line: 14
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), Workspace (copy)
        if p1.timer == nil then
            return nil
        end

        local v5 = true
        local v6

        v6 = function() -- line: 20
            -- upvalues: v6 (ref), v5 (ref), p1 (copy), v4 (copy), Workspace (copy)
            task.delay(1, function() -- line: 21
                -- upvalues: v6 (ref), v5 (ref), p1 (copy), v4 (copy), Workspace (copy)
                if not v5 then
                    return nil
                end

                if p1.timer == nil or p1.timer == -1 then
                    v4("")

                    return nil
                end

                local v7 = p1.timer - Workspace:GetServerTimeNow()
                local v9 = math.floor(v7 / 60)
                local v10 = v7 - v9 * 60

                v6()

                if v10 ~= 0 or v9 ~= 0 then
                    v4(string.format("%02i", v9) .. ":" .. string.format("%02i", v10))
                else
                    v4("")
                end
            end)
        end

        v6()
        v2:GiveTask(function() -- line: 41
            -- upvalues: v5 (ref)
            v5 = false
        end)

        return function() -- line: 44
            -- upvalues: v5 (ref)
            v5 = false
        end
    end)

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
    local v11 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local icon = p1.icon

    t3.Image = if icon == nil then images.kits.warlock.warlock_staff_image else icon
    t3.BackgroundTransparency = 1
    t2[v11 + 1] = src.createElement("ImageLabel", t3, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t2[v11 + 2] = src.createElement("TextLabel", {
        Font = "LuckiestGuy",
        TextScaled = true,
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Text = tostring(p1.count),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.3
        })
    })
    t2[v11 + 3] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "LuckiestGuy",
        TextYAlignment = "Center",
        Size = UDim2.fromScale(0.8, 0.8),
        Text = v3,
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE
    })

    return src.createElement("Frame", t1, t2)
end

return {
    DragonSwordUIDisplay = src2.new(src)(v1)
}
