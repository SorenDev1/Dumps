-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ContractSelectComponent = RuntimeLib.import(script, script.Parent, "contract-select-component").ContractSelectComponent

local function v1(p1, p2) -- line: 11
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), ContractSelectComponent (copy)
    local _ = p2.useState

    return src.createFragment({
        ContractSelect = src.createElement("ScreenGui", {}, {
            src.createElement(DarkBackground, {
                AppId = p1.AppId
            }),
            src.createElement(SlideIn, {}, {
                src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.9, 0.9) else UDim2.fromScale(0.7, 0.7)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1.9878640776699028
                    }),
                    src.createElement(ContractSelectComponent, {
                        bloodUpgrades = p1.bloodUpgrades,
                        activeContract = p1.activeContract,
                        availableContracts = p1.availableContracts
                    })
                })
            })
        })
    })
end

local v3 = src2.new(src)(v1)

return {
    ContractSelectApp = src3.connect(function(p3, p4) -- line: 39
        local t5 = {}

        for v4, v5 in p4 do
            t5[v4] = v5
        end

        t5.bloodUpgrades = p3.Kit.bloodUpgrades
        t5.activeContract = p3.Kit.activeContract
        t5.availableContracts = p3.Kit.availableContracts

        return t5
    end)(v3)
}
