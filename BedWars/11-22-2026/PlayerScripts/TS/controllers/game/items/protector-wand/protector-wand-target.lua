-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 10
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v5 = TweenService:Create(v3, TweenInfo.new(8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Rotation = 360
        })

        v5:Play()

        return function() -- line: 22
            -- upvalues: v5 (copy)
            v5:Destroy()
        end
    end, {})

    return src.createElement("BillboardGui", {
        AlwaysOnTop = true,
        Size = p1.iconSize
    }, {
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            Image = p1.icon,
            ImageColor3 = p1.iconColor,
            ImageTransparency = p1.hideIconFirstPerson == true and 1 or 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Visible = true,
            ScaleType = Enum.ScaleType.Fit
        })
    })
end

return {
    ProtectorWandTarget = src2.new(src)(v1)
}
