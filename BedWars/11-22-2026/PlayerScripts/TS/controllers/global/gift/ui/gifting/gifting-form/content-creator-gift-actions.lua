-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil = out.ButtonComponent, out.ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

return {
    ContentCreatorGiftActions = function(p1) -- ContentCreatorGiftActions | line: 8
        -- upvalues: ButtonComponent (copy), ColorUtil (copy), src (copy), Theme (copy)
        local Submitting = p1.Submitting

        if not Submitting then
            Submitting = not p1.PendingRetry

            if Submitting then
                Submitting = not p1.TokenState.eligible

                if not Submitting then
                    Submitting = p1.GiftPrice >= p1.TokenState.maxGiftPriceExclusive or p1.TokenState.remaining <= 0
                end
            end
        end

        local v1

        if p1.ConfirmingTokenGift then
            local t1 = {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 32),
                Size = UDim2.new(1, 0, 0, 32)
            }
            local t2 = {}
            local _ = #t2
            local t3 = {}

            if p1.PendingRetry then
                local GiftName, RecipientName = p1.GiftName, p1.RecipientName

                if RecipientName == nil then
                    RecipientName = "this player"
                end

                t3.Text = "Retry the pending " .. GiftName .. " gift to " .. RecipientName .. "? This will not use another token."
            else
                local remaining = p1.TokenState.remaining
                local GiftName, RecipientName = p1.GiftName, p1.RecipientName

                if RecipientName == nil then
                    RecipientName = "this player"
                end

                t3.Text = "Use 1 of " .. tostring(remaining) .. " tokens to gift " .. GiftName .. " to " .. RecipientName .. "?"
            end

            t3.Size = UDim2.new(0.48, -4, 1, 0)
            t3.TextXAlignment = Enum.TextXAlignment.Left
            t3.TextColor3 = ColorUtil.WHITE
            t3.TextSize = 12
            t3.TextWrapped = true
            t3.Font = Enum.Font.Roboto
            t3.BackgroundTransparency = 1
            t2.ConfirmationText = src.createElement("TextLabel", t3)
            t2.CancelTokenGift = src.createElement(ButtonComponent, {
                Text = "CANCEL",
                TextSize = 13,
                OnClick = p1.OnCancelTokenGift,
                Position = UDim2.new(0.48, 4, 0, 0),
                Size = UDim2.new(0.25, -4, 1, 0),
                BackgroundColor3 = Theme.backgroundError,
                Disabled = p1.Submitting
            })
            t2.ConfirmTokenGift = src.createElement(ButtonComponent, {
                Text = "CONFIRM",
                TextSize = 13,
                OnClick = p1.OnConfirmTokenGift,
                Position = UDim2.new(0.73, 4, 0, 0),
                Size = UDim2.new(0.27, -4, 1, 0),
                Disabled = p1.Submitting,
                Loading = p1.Submitting
            })
            v1 = src.createFragment({
                TokenConfirmation = src.createElement("Frame", t1, t2)
            })
        else
            v1 = src.createFragment({
                PaymentButtons = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(0, 32),
                    Size = UDim2.new(1, 0, 0, 32)
                }, {
                    GiftWithToken = src.createElement(ButtonComponent, {
                        TextSize = 13,
                        Text = if p1.PendingRetry then "RETRY PENDING GIFT"
                            elseif not p1.TokenState.eligible then "TOKEN ACCESS UNAVAILABLE"
                            elseif p1.GiftPrice >= p1.TokenState.maxGiftPriceExclusive then "TOKEN LIMIT: " .. tostring(p1.TokenState.maxGiftPriceExclusive - 1) .. " ROBUX"
                            elseif p1.TokenState.remaining <= 0 then "NO TOKENS LEFT"
                            else "USE TOKEN",
                        OnClick = p1.OnRequestTokenGift,
                        Size = UDim2.new(0.5, -4, 1, 0),
                        Disabled = Submitting
                    }),
                    GiftNormally = src.createElement(ButtonComponent, {
                        Text = "GIFT NORMALLY",
                        TextSize = 15,
                        OnClick = p1.OnStandardGift,
                        Position = UDim2.new(0.5, 4, 0, 0),
                        Size = UDim2.new(0.5, -4, 1, 0),
                        Disabled = p1.Submitting,
                        Loading = p1.Submitting
                    })
                })
            })
        end

        local t8 = {
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            Size = UDim2.new(1, 0, 0, 64)
        }
        local t9 = {
            ContentCreatorGiftBanner = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 28),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                }),
                src.createElement("UIStroke", {
                    Transparency = 0.45,
                    Thickness = 1,
                    Color = Theme.mcAqua
                }),
                Title = src.createElement("TextLabel", {
                    Text = "CONTENT CREATOR GIFT TOKENS",
                    TextSize = 12,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(6, 2),
                    Size = UDim2.new(0.7, -6, 0, 13),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                }),
                Balance = src.createElement("TextLabel", {
                    TextSize = 12,
                    BackgroundTransparency = 1,
                    Text = tostring(p1.TokenState.remaining) .. "/" .. tostring(p1.TokenState.monthlyAllowance) .. " LEFT",
                    Position = UDim2.new(0.7, 0, 0, 2),
                    Size = UDim2.new(0.3, -6, 0, 13),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextColor3 = Theme.mcAqua,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                }),
                Rules = src.createElement("TextLabel", {
                    TextTransparency = 0.25,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Text = "MAX " .. tostring(p1.TokenState.maxGiftPriceExclusive - 1) .. " ROBUX  |  ONE/RECIPIENT/MONTH  |  RESETS " .. DateTime.fromUnixTimestamp(p1.TokenState.nextResetTime):FormatUniversalTime("MMM D", "en-us") .. " UTC",
                    Position = UDim2.fromOffset(6, 15),
                    Size = UDim2.new(1, -12, 0, 11),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.Roboto
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MinTextSize = 8,
                        MaxTextSize = 10
                    })
                })
            })
        }

        t9[#t9 + 1] = v1

        return src.createFragment({
            ContentCreatorGiftActions = src.createElement("Frame", t8, t9)
        })
    end
}
