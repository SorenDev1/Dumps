-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoSizedText, Button, ColorUtil = out.AudioCategory, out.AutoSizedText, out.Button, out.ColorUtil
local DeviceUtil, AudioManager, StringUtil, TooltipContainer = out.DeviceUtil, out.AudioManager, out.StringUtil, out.TooltipContainer
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta")
local ConsumableTypeMeta, getConsumableMeta = v1.ConsumableTypeMeta, v1.getConsumableMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 26
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), StringUtil (copy), TooltipContainer (copy), UILayers (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), ConsumableTypeMeta (copy), getConsumableMeta (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local v3 = src.createRef()
    local v4 = if not DeviceUtil.isHoarceKat() then KnitClient.Controllers.KitRentalController:getEligibleRentalPass(p1.SelectedKit) else nil

    return src.createFragment({
        RentKitButton = src.createElement(Button, {
            Size = p1.Size,
            BackgroundTransparency = 1,
            Selectable = true,
            [src.Ref] = v3,
            OnClick = function() -- OnClick | line: 39
                -- upvalues: p1 (copy), v3 (copy), v4 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), StringUtil (copy), UILayers (copy), BedwarsAppIds (copy), getConsumableMeta (copy), getBedwarsKitMeta (copy), GameSound (copy), Theme (copy)
                local function v5() -- line: 40
                    -- upvalues: p1 (copy), v4 (copy), ColorUtil (copy), StringUtil (copy), getConsumableMeta (copy), getBedwarsKitMeta (copy), Theme (copy)
                    if not v4 then
                        return "You don't have any kit rental passes for " .. getBedwarsKitMeta(p1.SelectedKit).name .. ". You can receive rental passes by opening crates"
                    end

                    local v6 = getConsumableMeta(v4.consumable)
                    local v7 = ColorUtil.richTextColor(Theme.mcAqua)
                    local displayName = v6.displayName
                    local v8 = ColorUtil.richTextColor(Theme.mcAqua)
                    local activeDuration = v6.activeDuration

                    return "Are you sure you want to use <font color=\"" .. v7 .. "\" transparency=\"0\"><b>1 " .. displayName .. "</b></font> to rent this kit for <font color=\"" .. v8 .. "\" transparency=\"0\"><b>" .. (if activeDuration ~= 0 and activeDuration == activeDuration and activeDuration then StringUtil.fromNow(os.time() + 1 + v6.activeDuration, {
                        hideIfZero = true,
                        long = true
                    }) else "7 days") .. "</b></font>?"
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                    Title = "Rent Kit?",
                    Body = v5(),
                    PrimaryBtnProps = {
                        Text = "RENT",
                        BackgroundColor3 = if v4 then Theme.backgroundSuccess else Theme.backgroundError
                    },
                    SecondaryBtnProps = {
                        Text = "CANCEL"
                    },
                    PreviouslySelected = v3:getValue(),
                    OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 65
                        -- upvalues: p1 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                        if p1.RentKit() then
                            AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
                                category = AudioCategory.UI
                            })
                        end
                    end,
                    OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 73
                        -- upvalues: Flamework (copy), UILayers (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                    end
                })
            end,
            LayoutOrder = p1.LayoutOrder
        }, {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(45, 147, 240),
                Thickness = DeviceUtil.isSmallScreen() and 1 or 2,
                Transparency = v4 and 0 or 0.75
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1000, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Image = BedwarsImageId.KIT_RENTAL_PASS_ALL,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.75, 0.75),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                ImageTransparency = v4 and 0 or 0.75
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Rent Kit",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = if v4 then ConsumableTypeMeta[v4.consumable].displayName else "NO PASS FOUND",
                    Font = Enum.Font.SourceSansSemibold,
                    Limits = Vector2.new(300, 500),
                    TextColor3 = Color3.fromRGB(130, 41, 255)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = getBedwarsKitMeta(p1.SelectedKit).name,
                    Font = Enum.Font.SourceSans,
                    Limits = Vector2.new(300, 500)
                })
            })
        })
    })
end

local v14 = src2.new(src)(v2)

return {
    KitShopRentKitButton = src3.connect(function(_, p4) -- line: 125
        local t9 = {}

        for v15, v16 in p4 do
            t9[v15] = v16
        end

        return t9
    end)(v14)
}
