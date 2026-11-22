-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 7
    -- upvalues: src (copy), TweenService (copy), images (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 11
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v5 = TweenService:Create(v3, TweenInfo.new(20, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
            Rotation = 360
        })

        v5:Play()

        return function() -- line: 23
            -- upvalues: v5 (copy)
            v5:Destroy()
        end
    end, {})

    return src.createElement("BillboardGui", {
        AlwaysOnTop = true,
        Size = UDim2.new(8, 8, 8, 8)
    }, {
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            Image = images.kits.slime_tamer.slime_tamer_target_icon,
            ImageColor3 = Color3.fromRGB(148, 232, 143),
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Visible = true,
            ScaleType = Enum.ScaleType.Fit
        })
    })
end

return {
    SlimeTamerTarget = src2.new(src)(v1)
}
