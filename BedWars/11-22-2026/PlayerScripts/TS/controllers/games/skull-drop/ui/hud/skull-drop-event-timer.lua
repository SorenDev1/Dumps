-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, DeviceUtil = out.ColorUtil, out.Countdown, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Countdown (copy), DeviceUtil (copy), src (copy), default (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("SkullDropEventTimer"):Connect(function(p3) -- line: 19
            -- upvalues: v3 (copy)
            v3(p3)
        end)

        return function() -- line: 22
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 0.15,
        LayoutOrder = 2,
        Size = p1.Size or UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.35, 0)
        })
    }
    local v4 = #t2
    local v5 = v2 ~= nil and src.createElement(Countdown, {
        PostText = "s</font></b>",
        PreText = v2.name .. ": <b><font color=\"" .. ColorUtil.richTextColor(Theme.mcYellow) .. "\">",
        EndTime = v2.startTime,
        CountdownConfig = {
            days = false,
            hours = false,
            minutes = false,
            seconds = true
        },
        TextLabel = {
            BackgroundTransparency = 1,
            RichText = true,
            TextScaled = true,
            Size = UDim2.fromScale(0.9, 0.6),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE
        }
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    return src.createFragment({
        SkullDropEventTimer = src.createElement("Frame", t1, t2)
    })
end

return {
    SkullDropEventTimer = src2.new(src)(v1)
}
