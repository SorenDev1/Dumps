-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local IceShard = RuntimeLib.import(script, script.Parent, "ice-shard").IceShard
local shard_frame_1, shard_frame_2, shard_frame_3, shard_frame_4 = images.effects.shards.default.shard_frame_1, images.effects.shards.default.shard_frame_2, images.effects.shards.default.shard_frame_3, images.effects.shards.default.shard_frame_4
local shard_outline = images.effects.shards.default.shard_outline
local IceQueenPassiveBar = src.Component:extend("IceQueenPassiveBar")

function IceQueenPassiveBar.init(_) -- line: 18
end

function IceQueenPassiveBar.render(p2) -- line: 20
    -- upvalues: src (copy), IceShard (copy), shard_frame_1 (copy), shard_frame_2 (copy), shard_frame_3 (copy), shard_frame_4 (copy), shard_outline (copy)
    local t1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0.6, 0, 0.6, 0)
    }
    local shardImages = p2.props.shardImages

    if shardImages ~= nil then
        shardImages = shardImages.shardsOutline
    end

    t1.Image = if shardImages == nil then shard_outline else shardImages

    local t3 = {
        src.createElement("UIGradient", {
            Rotation = -90,
            Color = p2.props.iceShardGradient or ColorSequence.new(Color3.fromRGB(5, 167, 226), Color3.fromRGB(84, 237, 255)),
            Offset = Vector2.new(0, 0.1)
        })
    }
    local v1 = #t3
    local shardImages2 = p2.props.shardImages

    if shardImages2 ~= nil then
        shardImages2 = shardImages2.shard1
    end

    if shardImages2 == nil then
        shardImages2 = shard_frame_1
    end

    local t4 = {
        shard = shardImages2,
        barNumber = 0,
        currentBar = p2.props.bar,
        gradient = p2.props.iceShardGradient
    }

    t3[v1 + 1] = src.createElement(IceShard, t4)

    local shardImages3 = p2.props.shardImages

    if shardImages3 ~= nil then
        shardImages3 = shardImages3.shard2
    end

    if shardImages3 == nil then
        shardImages3 = shard_frame_2
    end

    local t5 = {
        shard = shardImages3,
        barNumber = 1,
        currentBar = p2.props.bar,
        gradient = p2.props.iceShardGradient
    }

    t3[v1 + 2] = src.createElement(IceShard, t5)

    local shardImages4 = p2.props.shardImages

    if shardImages4 ~= nil then
        shardImages4 = shardImages4.shard3
    end

    if shardImages4 == nil then
        shardImages4 = shard_frame_3
    end

    local t6 = {
        shard = shardImages4,
        barNumber = 2,
        currentBar = p2.props.bar,
        gradient = p2.props.iceShardGradient
    }

    t3[v1 + 3] = src.createElement(IceShard, t6)

    local shardImages5 = p2.props.shardImages

    if shardImages5 ~= nil then
        shardImages5 = shardImages5.shard4
    end

    if shardImages5 == nil then
        shardImages5 = shard_frame_4
    end

    local t7 = {
        shard = shardImages5,
        barNumber = 3,
        currentBar = p2.props.bar,
        gradient = p2.props.iceShardGradient
    }

    t3[v1 + 4] = src.createElement(IceShard, t7)

    return src.createFragment({
        IceQueenPassiveBar = src.createElement("ImageLabel", t1, t3)
    })
end

local StackIndicator = src.Component:extend("StackIndicator")

function StackIndicator.init(_) -- line: 108
end

function StackIndicator.render(p4) -- line: 110
    -- upvalues: src (copy)
    return src.createElement("TextLabel", {
        Font = "LuckiestGuy",
        TextScaled = true,
        BackgroundTransparency = 1,
        Text = p4.props.bar:map(function(_) -- line: 112
            -- upvalues: p4 (copy)
            return (tostring(p4.props.bar:getValue()))
        end),
        TextColor3 = p4.props.stackIndicatorColor or Color3.new(0.42, 0.63, 0.95),
        Size = UDim2.fromScale(0.75, 0.25),
        Position = UDim2.fromScale(0.5, 0.3),
        AnchorPoint = Vector2.new(0.5, 1)
    })
end

local function v2(p6, p7) -- line: 125
    -- upvalues: KnitClient (copy), src (copy), Players (copy), BedwarsKitSkinMeta (copy), IceQueenPassiveBar (copy), StackIndicator (copy)
    local _ = p7.useState
    local lastAttackerUserId = p6.lastAttackerUserId
    local PlayerByUserId, v3, v4, v5

    if lastAttackerUserId ~= 0 and lastAttackerUserId == lastAttackerUserId and lastAttackerUserId then
        PlayerByUserId = Players:GetPlayerByUserId(p6.lastAttackerUserId)

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Character
        end

        if PlayerByUserId then
            local freiya = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(PlayerByUserId)].freiya

            v5 = if freiya == nil then freiya else freiya.iceShardGradient
            v3 = if freiya ~= nil then freiya.stackIndicatorColor else freiya
            v4 = if freiya ~= nil then freiya.shardImages else freiya
        end
    end

    return src.createElement("BillboardGui", {
        AlwaysOnTop = false,
        ResetOnSpawn = false,
        ExtentsOffsetWorldSpace = Vector3.new(0, 4.3, 0),
        Adornee = p6.adornee,
        Size = UDim2.fromScale(3, 3)
    }, {
        src.createElement(StackIndicator, {
            bar = p6.bar,
            stackIndicatorColor = v3
        }),
        src.createElement(IceQueenPassiveBar, {
            bar = p6.bar,
            iceShardGradient = v5,
            shardImages = v4
        })
    })
end

return {
    IceQueenPassiveBar = IceQueenPassiveBar,
    StackIndicator = StackIndicator,
    IceQueenPassiveBarWrapper = src2.new(src)(v2)
}
