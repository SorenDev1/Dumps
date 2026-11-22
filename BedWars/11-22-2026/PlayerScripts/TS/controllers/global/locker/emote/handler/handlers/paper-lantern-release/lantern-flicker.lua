-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(_, p2) -- line: 7
    -- upvalues: Maid (copy), src (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 11
        -- upvalues: v2 (copy), Maid (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = Maid.new()
        local n1 = 0.5

        v4:GiveTask(task.spawn(function() -- line: 18
            -- upvalues: v3 (copy), n1 (ref)
            while true do
                local v5 = task.wait(0.05)

                if v5 == 0 or v5 ~= v5 or not v5 then
                    break
                end

                n1 += if math.random() - 0.5 < 0 then 0.05 else -0.05
                n1 = math.clamp(n1, 0.4, 0.6)
                v3.ImageTransparency = n1
            end
        end))

        return function() -- line: 29
            -- upvalues: v4 (copy)
            v4:Destroy()
        end
    end, {})

    return src.createElement("BillboardGui", {
        Size = UDim2.fromScale(10, 10)
    }, {
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            ImageColor3 = Color3.fromRGB(255, 204, 153),
            ImageTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.SOLID_BLURRED_CIRCLE,
            BackgroundTransparency = 1
        })
    })
end

return {
    LanternFlicker = src2.new(src)(v1)
}
