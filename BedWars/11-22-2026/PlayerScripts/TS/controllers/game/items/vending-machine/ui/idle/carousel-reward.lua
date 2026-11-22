-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local VendingMachineRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward-meta").VendingMachineRewardMeta

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), TweenService (copy), ItemViewport (copy), VendingMachineRewardMeta (copy)
    local _, useMemo, useEffect = p2.useState, p2.useMemo, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v2 (copy), TweenService (copy)
        local v3 = true

        task.spawn(function() -- line: 16
            -- upvalues: v3 (ref), p1 (copy), v2 (copy), TweenService (copy)
            local v4 = v2:getValue()

            if v4 ~= nil then
                local v5 = p1.Position.X.Scale + p1.totalRewardCount / 2
                local v6 = TweenService:Create(v4, TweenInfo.new(v5 * 2, Enum.EasingStyle.Linear), {
                    Position = UDim2.fromScale(-p1.totalRewardCount / 2, 0.5)
                })

                v6:Play()
                v6.Completed:Wait()

                while true do
                    if v3 then
                        local v7 = v2:getValue()

                        if v7 == nil then
                            break
                        end

                        v7.Position = UDim2.fromScale(p1.totalRewardCount / 2, 0.5);
                        (function() -- line: 33
                            -- upvalues: v7 (copy), p1 (copy), TweenService (copy)
                            local v9 = TweenService:Create(v7, TweenInfo.new(2 * p1.totalRewardCount, Enum.EasingStyle.Linear), {
                                Position = UDim2.fromScale(-p1.totalRewardCount / 2, 0.5)
                            })

                            v9:Play()
                            v9.Completed:Wait()
                        end)()
                        continue
                    end

                    return
                end
            end

            return nil
        end)

        return function() -- line: 43
            -- upvalues: v3 (ref)
            v3 = false
        end
    end, {})

    local v10 = VendingMachineRewardMeta[p1.rewardId]

    return useMemo(function() -- line: 48
        -- upvalues: p1 (copy), v2 (copy), v10 (copy), src (copy), ItemViewport (copy)
        local t1 = {
            [src.Ref] = v2,
            Position = p1.Position,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local t2 = {}
        local v11 = #t2
        local v12 = v10.item ~= nil and src.createElement(ItemViewport, {
            ImageTransparency = 0,
            Size = UDim2.fromScale(0.85, 0.85),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ItemType = v10.item.itemType
        })

        if v12 then
            t2[v11 + 1] = v12
        end

        local v13 = #t2
        local v14 = v10.custom ~= nil and src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ImageTransparency = 0,
            Image = v10.custom.image,
            Size = UDim2.fromScale(0.85, 0.85),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })

        if v14 then
            t2[v13 + 1] = v14
        end

        return src.createElement("Frame", t1, t2)
    end)
end

return {
    CarouselReward = src2.new(src)(v1)
}
