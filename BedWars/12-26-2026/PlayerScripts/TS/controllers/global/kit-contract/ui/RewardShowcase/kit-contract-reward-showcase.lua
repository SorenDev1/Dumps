-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "reward", "ui", "reward-showcase").RewardShowcase
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 10
    -- upvalues: Empty (copy), Maid (copy), src (copy), RunService (copy), RewardShowcase (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v2 (copy), v3 (copy), Maid (copy), RunService (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()

        if not v4 or not v5 then
            return nil
        end

        local v6 = Maid.new()

        v6:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 22
            -- upvalues: v4 (copy), v5 (copy)
            v4.Rotation += 10 * p3
            v5.Rotation -= 5 * p3
        end))

        return function() -- line: 26
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local t1 = {}

    for v7, v8 in p1 do
        t1[v7] = v8
    end

    t1.Reward = nil

    local t2 = {}

    for v9, v10 in t1 do
        t2[v9] = v10
    end

    return src.createFragment({
        KitContractRewardShowcase = src.createElement(Empty, t2, {
            BackgroundEffectsContainer = src.createElement(Empty, {
                Size = UDim2.fromScale(1.3, 1.3),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.5,
                    ZIndex = 0,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(0.6666666666666666, 0.6666666666666666),
                    Image = BedwarsImageId.SOLID_BLURRED_CIRCLE
                }),
                src.createElement("ImageLabel", {
                    [src.Ref] = v2,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.SOLID_BLURRED_12_POINT_STAR,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.5,
                    ZIndex = 0
                }),
                src.createElement("ImageLabel", {
                    [src.Ref] = v3,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.SOLID_BLURRED_7_POINT_STAR,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.5,
                    ZIndex = 0
                })
            }),
            KitContractBodyCenterRewardShowcase = src.createElement(RewardShowcase, {
                Reward = p1.Reward,
                Size = UDim2.fromScale(0.9, 0.9),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        })
    })
end

return {
    KitContractRewardShowcase = src2.new(src)(v1)
}
