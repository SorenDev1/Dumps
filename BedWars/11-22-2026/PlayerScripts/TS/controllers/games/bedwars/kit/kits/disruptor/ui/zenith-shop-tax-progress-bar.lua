-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local DisruptorBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "disruptor-balance").DisruptorBalance
local v1 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(73, 203, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 218, 82))
})
local v2 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(105, 111, 121)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 160, 170))
})

local function v3() -- line: 14
    -- upvalues: Players (copy), Workspace (copy), DisruptorBalance (copy)
    local DisruptorActivation = Players.LocalPlayer:GetAttribute("DisruptorActivation")

    if DisruptorActivation == nil then
        DisruptorActivation = false
    end

    local DisruptorShopTaxMaxChargeSeconds = Players.LocalPlayer:GetAttribute("DisruptorShopTaxMaxChargeSeconds")

    if DisruptorShopTaxMaxChargeSeconds == nil then
        DisruptorShopTaxMaxChargeSeconds = DisruptorBalance.SHOP_TAX_ACTIVE_DURATION_SECONDS
    end

    local DisruptorShopTaxChargeSeconds = Players.LocalPlayer:GetAttribute("DisruptorShopTaxChargeSeconds")

    if DisruptorShopTaxChargeSeconds == nil then
        DisruptorShopTaxChargeSeconds = DisruptorShopTaxMaxChargeSeconds
    end

    local DisruptorShopTaxChargeUpdatedAt = Players.LocalPlayer:GetAttribute("DisruptorShopTaxChargeUpdatedAt")

    if DisruptorShopTaxChargeUpdatedAt == nil then
        DisruptorShopTaxChargeUpdatedAt = Workspace:GetServerTimeNow()
    end

    local v5 = math.max(0, Workspace:GetServerTimeNow() - DisruptorShopTaxChargeUpdatedAt)

    return (math.clamp((if DisruptorActivation then math.max(0, DisruptorShopTaxChargeSeconds - v5) else math.min(DisruptorShopTaxMaxChargeSeconds, DisruptorShopTaxChargeSeconds + v5)) / DisruptorShopTaxMaxChargeSeconds, 0, 1))
end

local function v10() -- line: 39
    -- upvalues: CollectionService (copy), Players (copy)
    local Tagged = CollectionService:GetTagged("satellite-dish")

    local function v11(p1) -- line: 41
        -- upvalues: Players (copy)
        return p1:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    local v12

    for v13, v14 in Tagged do
        local _ = v13 - 1

        if v14:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    if v12 ~= nil then
        v12 = v12:GetAttribute("DisabledEndTime")
    end

    return v12 ~= nil and os.time() <= v12
end

local function v15(_, p3) -- line: 61
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), v1 (copy), v2 (copy), v3 (copy), v10 (copy)
    local useEffect, useState = p3.useEffect, p3.useState
    local v16, v17 = useState(1)
    local v18, v19 = useState(false)
    local v20 = src.createRef()

    useEffect(function() -- line: 67
        -- upvalues: v17 (copy), v19 (copy), Maid (copy), v3 (copy), v10 (copy)
        local v21 = Maid.new()
        local v22 = true

        v21:GiveTask(function() -- line: 70
            -- upvalues: v22 (ref)
            v22 = false
        end)
        task.spawn(function() -- line: 73
            -- upvalues: v22 (ref), v17 (copy), v19 (copy), v3 (copy), v10 (copy)
            while v22 do
                v17((v3()))
                v19((v10()))
                task.wait(0.1)
            end
        end)

        return function() -- line: 80
            -- upvalues: v21 (copy)
            return v21:DoCleaning()
        end
    end, {})

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            AcceptZero = true,
            GradientRotation = 0,
            Progress = v16,
            BarRef = v20,
            BarGradient = if v18 then v2 else v1,
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    ZenithShopTaxProgressBar = src2.new(src)(v15)
}
