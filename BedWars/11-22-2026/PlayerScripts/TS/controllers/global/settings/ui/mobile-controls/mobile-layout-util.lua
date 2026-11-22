-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    ButtonMaxSize = 150,
    ButtonMinSize = 15
}
local t2 = {
    Jump = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png",
    SwordSwing = images.ui.mobile_controls.attack_mobile,
    Sprint = images.ui.mobile_controls.sprint_off_mobile,
    Ping = images.ui.mobile_controls.ping_mobile,
    MoveMountDown = images.ui.mobile_controls.down_mobile,
    MoveMountUp = images.ui.mobile_controls.up_mobile,
    AutoBridge = images.ui.mobile_controls.build_mobile,
    Interact = images.ui.mobile_controls.interact_mobile,
    BlockBreak = images.ui.mobile_controls.block_break_action_icon,
    Consume = images.ui.mobile_controls.consume_mobile,
    FireProjectile = images.weapons.bow.bow_mobile,
    Recall = images.ui.common.home,
    DropItem = images.ui.mobile_controls.up_mobile
}

function t1.getImage(p1) -- line: 26
    -- upvalues: t2 (copy)
    return t2[p1]
end

function t1.getImageRectOffset(p2) -- line: 31
    if p2 == "Jump" then
        return (Vector2.new(1, 146))
    end

    return Vector2.zero
end

function t1.getImageRectSize(p3) -- line: 35
    if p3 == "Jump" then
        return (Vector2.new(144, 144))
    end

    return Vector2.zero
end

return {
    MobileLayoutUtil = t1
}
