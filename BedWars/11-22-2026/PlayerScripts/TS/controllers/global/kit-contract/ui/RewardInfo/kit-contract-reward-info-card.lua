-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, AudioManager = out.ColorUtil, out.DeviceUtil, out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "purchase-button").PurchaseButton
local BedCoinProductList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-product-list").BedCoinProductList
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v2(p1, p2) -- line: 18
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), PurchaseButton (copy), BedCoinProductList (copy), KitContractUtils (copy), default (copy), RewardUtils (copy), GameSound (copy)
    p2.useEffect(function() -- line: 20
        -- upvalues: DeviceUtil (copy), KnitClient (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("KitContractPurchaseSuccess"):Connect(function(p3) -- line: 24
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.KitContractController:getKitContractProfile(p3.kit, true)
        end)

        return function() -- line: 27
            -- upvalues: connection (copy)
            if not connection.Connected then
                return nil
            end

            connection:Disconnect()
        end
    end, {})

    local function v3(p4, p5, p6) -- line: 34
        -- upvalues: ColorUtil (copy), src (copy)
        return src.createFragment({
            ["KitContractInfoPill" .. p5] = src.createElement("Frame", {
                LayoutOrder = 0,
                BackgroundTransparency = 0.5,
                Size = UDim2.fromScale(0.375, 1),
                BackgroundColor3 = p6 or Color3.fromRGB(103, 103, 103)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Size = UDim2.fromScale(0.8, 0.75),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = p4,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    end

    local v5 = "<font transparency=\".3\">Unlocks at </font>"
    local v6

    v6 = function(p7) -- line: 62
        -- upvalues: v6 (ref), p1 (copy), v5 (ref), ColorUtil (copy), v1 (copy)
        if type(p7) ~= "table" then
            return nil
        end

        local v7 = v1.entries(p7)

        local function v8(p8, p9) -- line: 67
            -- upvalues: p7 (copy), v6 (ref), p1 (copy), v5 (ref), ColorUtil (copy), v1 (copy)
            local v9 = p8[1]
            local v10 = p8[2]
            local v11 = tostring(v9)

            if type(v10) == "table" then
                v6(v10)

                return nil
            end

            local v14 = if string.sub(v11, #v11, #v11) ~= "s" or v10 ~= 1 then v11 else string.sub(v11, 0, #v11 - 1)

            if p9 + 1 <= #v1.keys(p7) and p9 ~= 0 then
                v5 ..= "<font transparency=\".3\">& </font>"
            end

            local v16 = p1.KitStats[v11]

            if v16 == nil then
                v16 = 0
            end

            local v17 = v10 <= v16

            v5 ..= "<font color=\"" .. ColorUtil.richTextColor(if v17 then Color3.fromRGB(237, 199, 89) else Color3.fromRGB(103, 103, 103)) .. "\"><b>" .. tostring(v10) .. " " .. v14 .. "</b></font> "
        end

        for v19, v20 in v7 do
            v8(v20, v19 - 1, v7)
        end
    end

    v6(p1.Reward.task)

    local purchasedUnlock = p1.KitContractProfile.purchasedUnlock
    local t3 = {}

    for v21, v22 in p1 do
        t3[v21] = v22
    end

    t3.Reward = nil
    t3.SelectedKit = nil
    t3.KitContractProfile = nil
    t3.KitStats = nil

    local t4 = {}

    for v23, v24 in t3 do
        t4[v23] = v24
    end

    local t5 = {}
    local v25 = #t5
    local t6 = {
        Size = UDim2.fromScale(0.85, 0.85),
        Position = UDim2.fromScale(0, 0.48),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v26 = #t7
    local t8 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.07)
    }
    local t9 = {}
    local v27 = #t9
    local v28 = p1.Reward.requiresPurchaseUnlock and src.createElement("TextLabel", {
        BackgroundTransparency = 0.7,
        TextScaled = true,
        Text = "REQUIRES PASS",
        Size = UDim2.fromScale(0.775, 1),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = KitContractUtils.ProgressColor,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    })

    if v28 then
        t9[v27 + 1] = v28
    end

    t7.KitContractInfoTopPill = src.createElement(Empty, t8, t9)
    t7[v26 + 1] = src.createElement(Empty, {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.015)
    })

    local v29 = RewardUtils.getRewardType(p1.Reward)

    if v29 ~= nil then
        v29 = string.upper(v29)
    end

    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.07)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.025, 0)
        })
    }

    t11[#t11 + 1] = v3(tostring(v29), "RewardType")
    t11[#t11 + 1] = v3("TIER " .. tostring(p1.Reward.tier), "RewardTier", if KitContractUtils.isTierUnlocked(p1.Reward.tier, p1.SelectedKit, p1.KitStats) then Color3.fromRGB(237, 199, 89) else nil)
    t7.KitContractInfoPills = src.createElement(Empty, t10, t11)
    t7[v26 + 2] = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.015)
    })

    local t12 = {
        LayoutOrder = 4,
        BackgroundTransparency = 1,
        TextScaled = true,
        Size = UDim2.fromScale(1, 0.2)
    }
    local v31 = RewardUtils.getRewardName(p1.Reward)

    t12.Text = if v31 ~= nil then string.upper(v31) else v31
    t12.TextColor3 = ColorUtil.WHITE
    t12.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t12.TextXAlignment = Enum.TextXAlignment.Left
    t12.TextYAlignment = Enum.TextYAlignment.Center
    t7.KitContractInfoRewardTitle = src.createElement("TextLabel", t12, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 42 or 58
        })
    })
    t7.KitContractInfoRewardRequirements = src.createElement("TextLabel", {
        LayoutOrder = 5,
        BackgroundTransparency = 1,
        RichText = true,
        TextScaled = true,
        Size = UDim2.fromScale(1, 0.15),
        Text = v5,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto"),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 24 or 34,
            MinTextSize = DeviceUtil.isSmallScreen() and 12 or 18
        })
    })
    t5.KitContractInfoCard = src.createElement(Empty, t6, t7)

    local v32 = not purchasedUnlock

    v32 = v32 and src.createFragment({
        KitContractPurchaseButtons = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.125),
            Position = UDim2.fromScale(0, 0.96),
            AnchorPoint = Vector2.new(0, 1)
        }, {
            src.createElement(PurchaseButton, {
                LayoutOrder = 0,
                Title = "PURCHASE PASS",
                Selectable = true,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(0.5, 1),
                Cost = {
                    {
                        robux = 149
                    }
                },
                OnClick = function() -- OnClick | line: 246
                    -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)
                    KnitClient.Controllers.KitContractController:promptPurchaseToContract(p1.SelectedKit)
                end
            }),
            src.createElement(PurchaseButton, {
                LayoutOrder = 1,
                Title = "PURCHASE PASS",
                Selectable = true,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0.55, 0),
                Size = UDim2.fromScale(0.5, 1),
                Cost = {
                    {
                        bedcoin = BedCoinProductList.getProductInfo(58).cost
                    }
                },
                BackgroundColor3 = Color3.fromRGB(255, 224, 107),
                OnClick = function() -- OnClick | line: 262
                    -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)
                    KnitClient.Controllers.BedCoinProductPurchaseController:purchase({
                        productId = 58,
                        selectedKit = p1.SelectedKit
                    }, function() -- line: 269
                        -- upvalues: p1 (copy), KnitClient (copy)
                        KnitClient.Controllers.KitContractController:getKitContractProfile(p1.SelectedKit, true)
                    end)
                end
            })
        })
    })

    if v32 then
        t5[v25 + 1] = v32
    end

    return src.createFragment({
        KitContractRewardInfoCard = src.createElement(Empty, t4, t5)
    })
end

return {
    KitContractRewardInfoCard = src2.new(src)(v2)
}
