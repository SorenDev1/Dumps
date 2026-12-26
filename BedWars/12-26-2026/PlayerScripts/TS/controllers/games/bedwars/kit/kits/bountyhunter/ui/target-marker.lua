-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AvatarUpper = RuntimeLib.import(script, script.Parent, "avatar-upper").AvatarUpper
local TargetMarker = src.Component:extend("TargetMarker")

function TargetMarker.init(_) -- line: 10
end

function TargetMarker.render(p2) -- line: 12
    -- upvalues: src (copy), BedwarsImageId (copy), Theme (copy), AvatarUpper (copy)
    return src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ScaleType = "Fit",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        ImageColor3 = Theme.backgroundPrimary,
        Size = UDim2.new(1, 0, 1, 0),
        Image = BedwarsImageId.BOUNTY_HUNTER_MARKER
    }, {
        src.createElement(AvatarUpper, {
            store = p2.props.store,
            player = p2.props.player,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.2),
            Size = UDim2.fromScale(0.3, 0.3),
            BackgroundColor3 = Theme.backgroundSecondary
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1,
                DominantAxis = "Width"
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    })
end

function TargetMarker.shouldUpdate(p3, p4) -- line: 40
    return p3.props.store.Kit.bountyHunterTarget ~= p4.store.Kit.bountyHunterTarget
end

return {
    TargetMarkerWrapper = function(p5) -- TargetMarkerWrapper | line: 44
        -- upvalues: src (copy), TargetMarker (copy)
        return src.createElement("BillboardGui", {
            ExtentsOffsetWorldSpace = Vector3.new(0, 3, 0),
            ResetOnSpawn = false,
            Size = UDim2.fromOffset(100, 100),
            SizeOffset = Vector2.new(0, 1),
            Adornee = p5.adornee
        }, {
            src.createElement(TargetMarker, {
                store = p5.store,
                player = p5.player
            })
        })
    end,
    TargetMarker = TargetMarker
}
