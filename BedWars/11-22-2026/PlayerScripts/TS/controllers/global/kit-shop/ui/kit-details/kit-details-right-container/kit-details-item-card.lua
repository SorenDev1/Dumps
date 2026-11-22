-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 5
    -- upvalues: src (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Image = nil
    t1.Id = nil
    t1.OnClick = nil
    t1.OnHover = nil
    t1[src.Children] = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    t2.Text = ""

    t2[src.Event.Activated] = function() -- line: 22
        -- upvalues: p1 (copy)
        return p1.OnClick and p1.OnClick(p1.Id)
    end

    t2[src.Event.MouseEnter] = function() -- line: 25
        -- upvalues: p1 (copy)
        return p1.OnHover and p1.OnHover(p1.Id)
    end

    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = p1.Image,
            ScaleType = Enum.ScaleType.Fit
        })
    }
    local v6 = #t3
    local v7 = p1[src.Children]

    if v7 then
        for v8, v9 in v7 do
            if type(v8) == "number" then
                t3[v6 + v8] = v9
            else
                t3[v8] = v9
            end
        end
    end

    return src.createElement("TextButton", t2, t3)
end

return {
    KitDetailsItemCard = src2.new(src)(v1)
}
