-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BloodAssassinContracts = RuntimeLib.import(script, script.Parent, "blood-assassin-contracts").BloodAssassinContracts
local BloodAssassinFrame = RuntimeLib.import(script, script.Parent, "blood-assassin-frame").BloodAssassinFrame
local BloodAssassinLearningList = RuntimeLib.import(script, script.Parent, "blood-assassin-learning-list").BloodAssassinLearningList

local function v1(p1, p2) -- line: 9
    -- upvalues: Maid (copy), src (copy), BloodAssassinContracts (copy), BloodAssassinFrame (copy), BloodAssassinLearningList (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState(20)

    useEffect(function() -- line: 14
        -- upvalues: v2 (copy), v4 (copy), Maid (copy)
        local v5 = Maid.new()
        local v6 = v2:getValue()

        if v6 then
            v4(v6.AbsoluteSize.Y * 0.09101941747572816)
            v5:GiveTask((v6:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 19
                -- upvalues: v6 (copy), v4 (copy)
                v4(v6.AbsoluteSize.Y * 0.09101941747572816)
            end)))
        end

        return function() -- line: 24
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    return src.createFragment({
        src.createElement("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            BackgroundTransparency = 1,
            [src.Ref] = v2
        }, {
            src.createElement(BloodAssassinFrame, {
                Title = "DARK LEARNINGS",
                Size = UDim2.fromScale(0.34798534798534797, 0.6553398058252428),
                HeaderSizePixels = v3
            }, {
                src.createElement(BloodAssassinLearningList, {
                    bloodUpgrades = p1.bloodUpgrades
                })
            }),
            src.createElement(BloodAssassinFrame, {
                Title = "CONTRACTS",
                Size = UDim2.fromScale(0.6111111111111112, 0.9902912621359223),
                HeaderSizePixels = v3,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0)
            }, {
                src.createElement(BloodAssassinContracts, {
                    activeContract = p1.activeContract,
                    availableContracts = p1.availableContracts
                })
            })
        })
    })
end

return {
    ContractSelectComponent = src2.new(src)(v1)
}
