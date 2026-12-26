-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: Empty (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)

    useEffect(function() -- line: 10
        -- upvalues: p1 (copy), v2 (copy)
        if v2 and p1.OnHover then
            p1.OnHover()
        end
    end, { v2 })

    local t1 = {
        Size = UDim2.fromScale(1, 1),
        [src.Event.MouseEnter] = function() -- line: 17
            -- upvalues: v3 (copy)
            return v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 20
            -- upvalues: v3 (copy)
            return v3(false)
        end
    }
    local t2 = {}
    local v4 = #t2
    local v5 = p1[src.Children]

    if v5 then
        for v6, v7 in v5 do
            if type(v6) == "number" then
                t2[v4 + v6] = v7
            else
                t2[v6] = v7
            end
        end
    end

    local v8 = #t2
    local v9 = v2 and src.createElement("UIStroke", {
        Transparency = 0,
        Thickness = 3,
        Color = Color3.fromRGB(255, 240, 69)
    }, {
        src.createElement("UIGradient", {
            Rotation = -90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 0.75)
            })
        })
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    return src.createElement(Empty, t1, t2)
end

return {
    KitPoolFrameHighlight = src2.new(src)(v1)
}
