-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ContractCard = RuntimeLib.import(script, script.Parent, "contract-card").ContractCard

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), Maid (copy), src (copy), ContractCard (copy)
    local useEffect = p2.useEffect
    local v2, v3 = p2.useState(30)
    local v4 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), v4 (copy), Maid (copy)
        local v5 = Maid.new()
        local v6 = v4:getValue()

        if v6 then
            v6:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 19
                -- upvalues: v6 (copy), v3 (copy)
                v3((math.round(v6.AbsoluteSize.Y / 172 * 30)))
            end)
            v3((math.round(v6.AbsoluteSize.Y / 172 * 30)))
        end

        return function() -- line: 24
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    local v9 = if p1.activeContract then 2 elseif p1.availableContracts then 3 - #p1.availableContracts else 3
    local t1 = {}
    local n1 = 0
    local v10 = false

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if n1 < v9 then
            table.insert(t1, (src.createElement("Frame", {
                LayoutOrder = 4,
                BackgroundTransparency = 0.4,
                Size = UDim2.fromScale(0.9936708860759493, 0.284),
                BackgroundColor3 = ColorUtil.BLACK
            })))
            continue
        end

        break
    end

    local t2 = {
        Size = UDim2.fromScale(0.948, 0.9513513513513514),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }),
        src.createElement("TextLabel", {
            Size = UDim2.fromScale(0.9472573839662447, 0.24431818181818182),
            [src.Ref] = v4,
            TextSize = v2,
            Text = "Your decay will strengthen through the completion of contracts. Tougher opponents will unlock greater powers.",
            BackgroundColor3 = ColorUtil.BLACK,
            TextColor3 = ColorUtil.hexColor(13290186),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            LayoutOrder = 0
        })
    }
    local v12 = #t3
    local t4 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.7102272727272727)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            RichText = true,
            LayoutOrder = 0,
            Text = if p1.activeContract ~= nil then "ACTIVE CONTRACT" elseif #p1.availableContracts == 0 then "AWAITING MORE CONTRACTS..." else "CONTRACTS <font color=\"rgb(173, 173, 173)\">(PICK ONE)</font>",
            Size = UDim2.fromScale(1, 0.08),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = ColorUtil.hexColor(16729156),
            Font = Enum.Font.ArialBold
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0.048)
        })
    }
    local v14 = #t6
    local v15 = p1.activeContract ~= nil and src.createElement(ContractCard, {
        LayoutOrder = 2,
        ActiveContract = true,
        ContractInfo = p1.activeContract,
        Size = UDim2.fromScale(0.9936708860759493, 0.284),
        DescriptionTextSize = math.round(v2 * 0.75)
    })

    if v15 then
        t6[v14 + 1] = v15
    end

    local v17 = #t6
    local v18 = p1.activeContract == nil

    if v18 then
        local availableContracts = p1.availableContracts

        local function v19(p3, p4) -- line: 125
            -- upvalues: v2 (copy), src (copy), ContractCard (copy)
            return src.createElement(ContractCard, {
                ActiveContract = false,
                ContractInfo = p3,
                Size = UDim2.fromScale(0.9936708860759493, 0.284),
                LayoutOrder = 2 + p4,
                DescriptionTextSize = math.round(v2 * 0.75)
            })
        end

        v18 = table.create(#availableContracts)

        for v22, v23 in availableContracts do
            v18[v22] = v19(v23, v22 - 1, availableContracts)
        end
    end

    if v18 then
        for v24, v25 in v18 do
            t6[v17 + v24] = v25
        end
    end

    local v26 = #t6

    for v27, v28 in t1 do
        t6[v26 + v27] = v28
    end

    t3[v12 + 1] = src.createElement(Empty, t4, t6)

    return src.createElement(Empty, t2, t3)
end

return {
    BloodAssassinContracts = src2.new(src)(v1)
}
