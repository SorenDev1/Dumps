-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UIGlitchEffectInstance = RuntimeLib.import(script, script.Parent, "ui-glitch-effect-instance").UIGlitchEffectInstance

local function v2(p1) -- line: 8
    -- upvalues: Empty (copy), v1 (copy), src (copy), UIGlitchEffectInstance (copy)
    local v3 = p1.GlitchColors or {
        Color3.fromHex("#0ffbf9"),
        Color3.fromHex("#ff0d23")
    }
    local v4 = p1.Disabled or p1[src.Children] == nil

    if not v4 then
        local v5 = p1[src.Children]

        if v5 ~= nil then
            v5 = next(v5) == nil
        end

        v4 = v5
    end

    if v4 then
        local t1 = {}
        local v6 = #t1
        local v7 = p1[src.Children]

        if v7 then
            for v8, v9 in v7 do
                if type(v8) == "number" then
                    t1[v6 + v8] = v9
                else
                    t1[v8] = v9
                end
            end
        end

        return src.createFragment(t1)
    end

    local t2 = {
        Size = UDim2.fromScale(1, 1)
    }
    local ContainerProps = p1.ContainerProps

    if ContainerProps then
        for v10, v11 in ContainerProps do
            t2[v10] = v11
        end
    end

    local v12 = v1.values(p1[src.Children])

    local function v13(p2) -- line: 43
        -- upvalues: p1 (copy), v3 (copy), Empty (copy), v1 (copy), src (copy), UIGlitchEffectInstance (copy)
        local v14 = Instance.new(p2.component)
        local GuiObject = v14:IsA("GuiObject")
        local TextLabel = v14:IsA("TextLabel")
        local ImageLabel = v14:IsA("ImageLabel")

        v14:Destroy()

        if not GuiObject then
            return p2
        end

        local props = p2.props
        local Size = props.Size

        props.Size = UDim2.fromScale(1, 1)
        props.ZIndex = 2

        local v15 = v1.deepCopy(p2)
        local v16 = v1.deepCopy(p2)

        if TextLabel then
            v15.props.TextColor3 = v3[1]
            v16.props.TextColor3 = v3[2]
        elseif ImageLabel then
            v15.props.ImageColor3 = v3[1]
            v16.props.ImageColor3 = v3[2]
        end

        if props.BackgroundTransparency ~= 1 then
            v15.props.BackgroundColor3 = v3[1]
            v16.props.BackgroundColor3 = v3[2]
        end

        v15.props.ZIndex = 1
        v16.props.ZIndex = 1

        return src.createElement(Empty, {
            Position = props.Position,
            AnchorPoint = props.AnchorPoint,
            Size = Size
        }, {
            src.createElement(UIGlitchEffectInstance, {
                Element = p2,
                AnimationConfig = {
                    DisableRandomMovement = true,
                    DisableRandomTransparency = true,
                    DisableRandomSpaz = true
                }
            }),
            src.createElement(UIGlitchEffectInstance, {
                Element = v15,
                AnimationConfig = p1.AnimationConfig
            }),
            src.createElement(UIGlitchEffectInstance, {
                Element = v16,
                AnimationConfig = p1.AnimationConfig
            })
        })
    end

    local t3 = {}
    local n1 = 0

    for v17, v18 in v12 do
        local v19 = v13(v18, v17 - 1, v12)

        if v19 ~= nil then
            n1 += 1
            t3[n1] = v19
        end
    end

    local t4 = {}
    local v20 = #t4

    for v21, v22 in t3 do
        t4[v20 + v21] = v22
    end

    return src.createElement(Empty, t2, t4)
end

return {
    UIGlitchEffect = src2.new(src)(v2)
}
