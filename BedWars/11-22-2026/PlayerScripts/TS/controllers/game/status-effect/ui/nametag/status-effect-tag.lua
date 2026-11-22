-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), getItemMeta (copy), StatusEffectMeta (copy), StatusEffectUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = StatusEffectMeta[p1.ActiveStatusEffect.statusEffect]
    local v3, v4 = useState(p1.ActiveStatusEffect.stacks)
    local v5 = if v2.item then getItemMeta(v2.item) else nil
    local v6 = not not v2.showOnTagList

    useEffect(function() -- line: 23
        -- upvalues: p1 (copy), v4 (copy), Maid (copy), StatusEffectUtil (copy)
        local v7 = Maid.new()

        v7:GiveTask(p1.EntityInstance:GetAttributeChangedSignal(StatusEffectUtil:getAttributeName(p1.ActiveStatusEffect.statusEffect) .. "_stacks"):Connect(function() -- line: 25
            -- upvalues: p1 (copy), v4 (copy), StatusEffectUtil (copy)
            local Attribute = p1.EntityInstance:GetAttribute(StatusEffectUtil:getAttributeName(p1.ActiveStatusEffect.statusEffect) .. "_stacks")

            if Attribute == nil then
                Attribute = 0
            end

            v4(Attribute)
        end))

        return function() -- line: 33
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local t1 = {
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1),
        Image = if v6 then v2.image elseif v5 == nil then v5 else v5.image
    }

    t1.BackgroundTransparency = 1

    local t2 = {}
    local v8 = #t2
    local v9 = v3 > 0 and v6 and src.createFragment({
        StatusEffectStacks = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            TextYAlignment = "Top",
            TextScaled = true,
            TextStrokeTransparency = 0,
            Position = UDim2.fromScale(0.5, -0.25),
            Size = UDim2.fromScale(0.75, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            Text = tostring(v3),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
        })
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    return src.createFragment({
        StatusEffectTag = src.createElement("ImageLabel", t1, t2)
    })
end

return {
    StatusEffectTag = src2.new(src)(v1)
}
