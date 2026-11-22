-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local VendingMachineRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward").VendingMachineRewardId
local VendingMachineRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward-meta").VendingMachineRewardMeta
local VendingMachineFloater = RuntimeLib.import(script, script.Parent.Parent, "vending-machine-floater").VendingMachineFloater
local CarouselReward = RuntimeLib.import(script, script.Parent, "carousel-reward").CarouselReward

local function v2(_, p2) -- line: 11
    -- upvalues: Empty (copy), v1 (copy), src (copy), VendingMachineRewardId (copy), VendingMachineRewardMeta (copy), VendingMachineFloater (copy), CarouselReward (copy)
    local _ = p2.useState
    local t1 = {}
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < 4 then
            table.insert(t1, (src.createElement(VendingMachineFloater)))
            continue
        end

        break
    end

    local t2 = {}
    local n2 = 0
    local v5 = false

    while true do
        if v5 then
            n2 += 1
        else
            v5 = true
        end

        if n2 < 10 then
            local v6 = v1.values(VendingMachineRewardMeta)

            local function v7(p3) -- line: 51
                -- upvalues: VendingMachineRewardId (copy)
                if p3.id == VendingMachineRewardId.NONE then
                    return false
                end

                return not p3.disabled
            end

            local t3 = {}
            local n3 = 0

            for v8, v9 in v6 do
                local _ = v8 - 1

                if (v9.id ~= VendingMachineRewardId.NONE and not v9.disabled) == true then
                    n3 += 1
                    t3[n3] = v9
                end
            end

            local v10 = n2 % #t3

            table.insert(t2, (src.createElement(CarouselReward, {
                totalRewardCount = 10,
                rewardId = t3[v10 + 1].id,
                Position = UDim2.fromScale(n2 - 5, 0.5)
            })))
            continue
        end

        break
    end

    local t4 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0)
    }
    local t5 = {}
    local v12 = #t5

    for v13, v14 in t1 do
        t5[v12 + v13] = v14
    end

    local v15 = #t5
    local t6 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.45),
        Position = UDim2.fromScale(0.5, 0.47),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t7 = {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0)),
            Transparency = NumberSequence.new(0.6, 0.35)
        })
    }
    local v16 = #t7
    local t8 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t9 = {}
    local v17 = #t9

    for v18, v19 in t2 do
        t9[v17 + v18] = v19
    end

    t7[v16 + 1] = src.createElement(Empty, t8, t9)
    t5[v15 + 1] = src.createElement("Frame", t6, t7)

    return src.createElement(Empty, t4, t5)
end

return {
    VendingMachineIdle = src2.new(src)(v2)
}
