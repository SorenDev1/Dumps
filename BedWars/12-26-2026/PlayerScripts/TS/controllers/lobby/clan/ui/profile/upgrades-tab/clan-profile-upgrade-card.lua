-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-meta")
local ClanUpgradeMeta, ClanUpgradeTypeMeta = v1.ClanUpgradeMeta, v1.ClanUpgradeTypeMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), AudioManager (copy), Maid (copy), src (copy), TweenService (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local v3 = ClanUpgradeTypeMeta[p1.UpgradeType]
    local v4 = if p1.UpgradeTier then ClanUpgradeMeta[p1.UpgradeTier] else ClanUpgradeMeta[v3.firstUpgrade]
    local v5 = Maid.new()
    local v6 = p1.SelectedUpgrade == p1.UpgradeTier

    return src.createFragment({
        UpgradeCard = src.createElement("ImageButton", {
            Size = UDim2.new(1, 0, 0, 40),
            BackgroundColor3 = Theme.backgroundPrimary,
            BorderSizePixel = 1,
            BorderColor3 = if v6 then Theme.textPrimary else Theme.backgroundPrimary,
            BorderMode = "Inset",
            LayoutOrder = 1,
            AutoButtonColor = false,
            [src.Event.Activated] = function(p3) -- line: 30
                -- upvalues: p1 (copy), v5 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
                p1.OnClick(p1.UpgradeTier)
                AudioManager:playAudio(GameSound.UI_CLICK)
                v5:DoCleaning()

                local v7 = TweenService:Create(p3, TweenInfo.new(0.12), {
                    BackgroundTransparency = 0
                })

                v7:Play()
                v5:GiveTask(function() -- line: 38
                    -- upvalues: v7 (copy)
                    v7:Cancel()
                end)
            end,
            [src.Event.MouseEnter] = function(p4) -- line: 42
                -- upvalues: v5 (copy), v6 (copy), TweenService (copy)
                if v6 then
                    return nil
                end

                v5:DoCleaning()

                local v8 = TweenService:Create(p4, TweenInfo.new(0.12), {
                    BackgroundTransparency = 0.3
                })

                v8:Play()
                v5:GiveTask(function() -- line: 51
                    -- upvalues: v8 (copy)
                    v8:Cancel()
                end)
            end,
            [src.Event.MouseLeave] = function(p5) -- line: 55
                -- upvalues: v5 (copy), v6 (copy), TweenService (copy)
                if v6 then
                    return nil
                end

                v5:DoCleaning()

                local v9 = TweenService:Create(p5, TweenInfo.new(0.12), {
                    BackgroundTransparency = 0
                })

                v9:Play()
                v5:GiveTask(function() -- line: 64
                    -- upvalues: v9 (copy)
                    v9:Cancel()
                end)
            end
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center"
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 6),
                PaddingBottom = UDim.new(0, 6),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.8, 1),
                Text = "<b>" .. v3.name .. "</b>",
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 20
                })
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Right",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.2, 1),
                Text = "<b>Lv. " .. tostring(v4.level) .. "</b>",
                TextColor3 = Theme.mcYellow
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 20
                })
            })
        })
    })
end

return {
    ClanProfileUpgradeCard = src2.new(src)(v2)
}
