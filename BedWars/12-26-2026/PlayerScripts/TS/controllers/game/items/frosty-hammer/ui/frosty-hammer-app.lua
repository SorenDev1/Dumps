-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local FrostyHammerComponent = RuntimeLib.import(script, script.Parent, "frosty-hammer-component").FrostyHammerComponent
local FrostyHammerUpgradeAppBase = src.Component:extend("FrostyHammerUpgradeAppBase")

function FrostyHammerUpgradeAppBase.init(_) -- line: 16
end

function FrostyHammerUpgradeAppBase.render(p2) -- line: 18
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), Players (copy), InventoryUtil (copy), ItemType (copy), FrostyHammerComponent (copy)
    local v1 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, ItemType.FROSTY_HAMMER)

    if v1 ~= nil then
        v1 = v1.tool
    end

    return src.createElement("ScreenGui", {
        DisplayOrder = 20
    }, {
        src.createElement(DarkBackground, {
            AppId = p2.props.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement("ImageButton", {
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Active = true,
                Modal = true,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.9, 0.9) else UDim2.fromScale(0.7, 0.7)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.7735849056603774
                }),
                src.createElement(FrostyHammerComponent, {
                    tool = v1
                })
            })
        })
    })
end

return {
    FrostyHammerUpgradeApp = src2.connect(function(_, p4) -- line: 51
        return p4
    end)(FrostyHammerUpgradeAppBase)
}
