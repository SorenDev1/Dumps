-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "DefenderPopupController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DefenderPopupController"
    p1.popup = nil
    p1.refundProgressFrame = nil
    p1.refundProgressFill = nil
    p1.refundProgressBlocksText = nil
    p1.refundProgressRewardText = nil
    p1.refundProgressRewardIcon = nil
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.showPopup(p3) -- line: 43
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    if not p3.popup then
        p3.popup = ReplicatedStorage.Assets.Misc.DefenderBlockPopup:Clone()
        p3.popup.Parent = Workspace
    end

    p3.popup.BillboardGui.Enabled = true
end

function self.hidePopup(p4) -- line: 50
    if p4.popup then
        p4.popup.BillboardGui.Enabled = false
    end
end

function self.updatePopup(p5, p6, p7, p8) -- line: 55
    -- upvalues: KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsShop (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot()
    end

    if not Character then
        return nil
    end

    local v3 = KnitClient2.Controllers.DefenderKitController:getBlockCostFromBlock(p6)
    local v4 = not v3

    v4 = v4 and ((if p8 == nil then p8 else p8.price) == nil or p8.currency == nil)

    if v4 then
        return nil
    end

    local v5 = if p8 == nil then p8 else p8.price

    if v5 == nil then
        v5 = v3.price
    end

    local v6 = if p8 == nil then p8 else p8.currency

    if v6 == nil then
        v6 = v3.currency
    end

    if not p5.popup then
        p5.popup = ReplicatedStorage.Assets.Misc.DefenderBlockPopup:Clone()
        p5.popup.Parent = Workspace
    end

    local v7, v8

    if p6 == ItemType.WOOL_WHITE then
        local v9 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)
        local v10 = if v9 then BedwarsShop.getTeamWoolById(v9.id) or ItemType.WOOL_WHITE else p6
        local v11 = (if p8 == nil then p8 else p8.price) == nil

        v11 = v11 and (if p8 == nil then p8 else p8.currency) == nil
        v7 = v11
        v8 = v10
    else
        v8 = p6
        v7 = false
    end

    local v12 = if p8 == nil then p8 else p8.canAfford

    if v12 == nil then
        v12 = InventoryUtil.hasEnough(Players.LocalPlayer, v6, v5)
    end

    local v13 = if p8 == nil then p8 else p8.backgroundColor3

    if v13 == nil then
        v13 = if v12 or v7 then Color3.fromRGB(65, 144, 255) else Color3.fromRGB(200, 44, 55)
    end

    p5.popup.BillboardGui.Cost.BackgroundColor3 = v13

    local v14

    if v7 then
        v14 = "FREE"
    else
        local v15 = if p8 == nil then p8 else p8.pricePrefix

        if v15 == nil then
            v15 = ""
        end

        v14 = v15 .. p5:formatAmount(v5)
    end

    p5.popup.BillboardGui.Cost.Price.Text = v14

    local image

    if v7 then
        image = ""
    else
        image = getItemMeta(v6).image

        if image == nil then
            image = ""
        end
    end

    p5.popup.BillboardGui.Cost.CurrencyIcon.Image = image

    local v16 = if p8 == nil then p8 else p8.refundProgress

    p5.popup.BillboardGui.Cost.Visible = v16 == nil

    local image2 = getItemMeta(v8).image

    if image2 == nil then
        image2 = ""
    end

    p5.popup.BillboardGui.BlockRender.Image = image2

    local displayName = getItemMeta(v8).displayName
    local v17 = if p8 == nil then p8 else p8.blockCount
    local BlockName = p5.popup.BillboardGui.BlockName

    if v17 ~= nil then
        displayName ..= " x" .. tostring(p8.blockCount)
    end

    BlockName.Text = displayName
    p5:updateRefundProgress(if p8 == nil then p8 else p8.refundProgress, {
        amount = v5,
        currency = v6
    })
    p5.popup:PivotTo(CFrame.new(p7))
    p5:showPopup()
end

function self.formatAmount(_, p10) -- line: 194
    if p10 % 1 == 0 then
        return (tostring(p10))
    end

    return string.format("%.2f", p10)
end

function self.updateRefundProgress(p11, p12, p13) -- line: 200
    -- upvalues: getItemMeta (copy)
    if not p12 then
        if p11.refundProgressFrame then
            p11.refundProgressFrame.Visible = false
        end

        return nil
    end

    p11:getRefundProgressFrame().Visible = true

    if p11.refundProgressFill then
        p11.refundProgressFill.Size = UDim2.fromScale(math.clamp(p12.progress, 0, 1), 1)
    end

    if p11.refundProgressBlocksText then
        local refundProgressBlocksText = p11.refundProgressBlocksText

        if p12.blocksUntilNextRefund <= 1 then
            refundProgressBlocksText.Text = "Next block"
        else
            refundProgressBlocksText.Text = tostring(p12.blocksUntilNextRefund) .. " blocks left"
        end
    end

    if p11.refundProgressRewardText then
        p11.refundProgressRewardText.Text = "+" .. p11:formatAmount(p13.amount)
    end

    if p11.refundProgressRewardIcon then
        local image = getItemMeta(p13.currency).image

        if image == nil then
            image = ""
        end

        p11.refundProgressRewardIcon.Image = image
    end
end

function self.getRefundProgressFrame(p14) -- line: 226
    -- upvalues: make (copy)
    if p14.refundProgressFrame then
        return p14.refundProgressFrame
    end

    local v18 = make("Frame", {
        Name = "RefundProgress",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 5,
        Parent = p14.popup.BillboardGui,
        Size = UDim2.fromScale(0.62, 0.13),
        Position = UDim2.fromScale(0.5, 0.92),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = Color3.fromRGB(18, 25, 30)
    })

    make("UICorner", {
        Parent = v18,
        CornerRadius = UDim.new(0, 4)
    })
    make("UIStroke", {
        Transparency = 0.35,
        Thickness = 1,
        Parent = v18,
        Color = Color3.fromRGB(235, 255, 238)
    })
    p14.refundProgressFill = make("Frame", {
        Name = "Fill",
        BorderSizePixel = 0,
        ZIndex = 6,
        Parent = v18,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3.fromRGB(68, 190, 108)
    })
    make("UICorner", {
        Parent = p14.refundProgressFill,
        CornerRadius = UDim.new(0, 4)
    })

    local v19 = make("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = v18,
        Size = UDim2.fromScale(0.82, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    make("UIListLayout", {
        Parent = v19,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.04, 0)
    })
    p14.refundProgressBlocksText = make("TextLabel", {
        Name = "BlocksText",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        RichText = false,
        TextScaled = true,
        TextStrokeTransparency = 0.65,
        ZIndex = 7,
        Parent = v19,
        Size = UDim2.fromScale(0.6, 1),
        Font = Enum.Font.Roboto,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Right
    })

    local v20 = make("Frame", {
        Name = "Reward",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        ZIndex = 7,
        Parent = v19,
        Size = UDim2.fromScale(0.3, 1)
    })

    p14.refundProgressRewardText = make("TextLabel", {
        Name = "RewardText",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        RichText = false,
        TextScaled = true,
        TextStrokeTransparency = 0.65,
        ZIndex = 8,
        Parent = v20,
        Size = UDim2.fromScale(0.5, 0.9),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        Font = Enum.Font.Roboto,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Right
    })
    p14.refundProgressRewardIcon = make("ImageLabel", {
        Name = "RewardIcon",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 8,
        Parent = v20,
        Size = UDim2.fromScale(0.48, 0.9),
        Position = UDim2.fromScale(0.72, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit
    })
    p14.refundProgressFrame = v18

    return v18
end

KnitClient.CreateController(self.new())

return nil
