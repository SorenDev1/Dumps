-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MobileButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ShieldMobileUI = src.Component:extend("ShieldMobileUI")

function ShieldMobileUI.init(p1, _) -- line: 10
    p1:setState({
        raised = false
    })
end

function ShieldMobileUI.render(p3) -- line: 15
    -- upvalues: MobileButton (copy), src (copy), BedwarsUI (copy), BedwarsImageId (copy)
    return src.createElement(MobileButton, {
        Image = if p3.state.raised then BedwarsImageId.SHIELD_ON_MOBILE else BedwarsImageId.SHIELD_OFF_MOBILE,
        Position = BedwarsUI:getActionMobileButtonPosition(),
        OnClick = function() -- OnClick | line: 19
            -- upvalues: p3 (copy)
            local v1 = not p3.state.raised

            p3:setState({
                raised = v1
            })
            p3.props.OnChange(v1)
        end
    })
end

return {
    ShieldMobileUI = ShieldMobileUI
}
