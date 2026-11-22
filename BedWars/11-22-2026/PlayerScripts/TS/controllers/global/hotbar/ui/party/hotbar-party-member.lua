-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local PlayerRender = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local HotbarPartyMember = src.Component:extend("HotbarPartyMember")

function HotbarPartyMember.init(_) -- line: 10
end

function HotbarPartyMember.render(p2) -- line: 12
    -- upvalues: Flamework (copy), PlayerRender (copy), src (copy), BedwarsAppIds (copy)
    return src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ImageTransparency = 1,
        LayoutOrder = p2.props.LayoutOrder,
        [src.Event.MouseButton1Click] = function() -- line: 20
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PARTY, {})
        end
    }, {
        src.createElement(PlayerRender, {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            PlayerUserId = p2.props.Member.userId,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    })
end

return {
    HotbarPartyMember = HotbarPartyMember
}
