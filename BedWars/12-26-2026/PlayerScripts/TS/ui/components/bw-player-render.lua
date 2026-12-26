-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local PlayerRender = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").PlayerRender
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local getPrimaryActiveKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPrimaryActiveKit
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = 0
t1[0] = "DEFAULT"
self.NONE = 1
t1[1] = "NONE"
self.KIT = 2
t1[2] = "KIT"

local function v2(p1, p2) -- line: 26
    -- upvalues: PlayerRender (copy), KnitClient (copy), src (copy), Players (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), GamePlayerUtil (copy), Theme (copy), getPrimaryActiveKit (copy), self (copy)
    local _ = p2.useState
    local PlayerByUserId = Players:GetPlayerByUserId(p1.PlayerUserId)
    local t4 = {}

    for v3, v4 in p1 do
        t4[v3] = v4
    end

    t4.FallbackMode = nil
    t4.PlayerThumbnail = nil

    if PlayerByUserId then
        local v5 = GamePlayerUtil.getGamePlayer(PlayerByUserId):isInStreamerMode()
        local v6 = KnitClient.Controllers.StreamerModeController:inStreamerMode()

        if v5 or v6 then
            if p1.FallbackMode == self.KIT or p1.FallbackMode == self.NONE then
                local v7 = if p1.FallbackMode == self.KIT then getPrimaryActiveKit(PlayerByUserId) else nil
                local t5 = {
                    Size = p1.Size or UDim2.new(1, 0, 1, 0),
                    Position = p1.Position,
                    AnchorPoint = p1.AnchorPoint
                }
                local BorderSizePixel = p1.BorderSizePixel

                t5.BorderSizePixel = if BorderSizePixel == nil then 0 else BorderSizePixel

                local BackgroundTransparency = p1.BackgroundTransparency

                t5.BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency
                t5.BackgroundColor3 = p1.BackgroundColor3 or Theme.backgroundPrimary
                t5.SizeConstraint = p1.SizeConstraint

                local ClipsDescendants = p1.ClipsDescendants

                t5.ClipsDescendants = ClipsDescendants == nil or ClipsDescendants

                local LayoutOrder = p1.LayoutOrder

                t5.LayoutOrder = if LayoutOrder == nil then 1 else LayoutOrder
                t5.ZIndex = p1.ZIndex

                return src.createFragment({
                    PlayerKitFrame = src.createElement("Frame", t5, {
                        if v7 then src.createFragment({
                            PlayerKitImage = src.createElement("ImageLabel", {
                                BorderSizePixel = 0,
                                ScaleType = "Crop",
                                BackgroundTransparency = 1,
                                Image = BedwarsKitMeta[v7].renderImage,
                                Size = UDim2.fromScale(1.25, 1.25),
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.fromScale(0.5, 0),
                                ZIndex = p1.ZIndex
                            })
                        }) else src.createFragment({
                            NoKitImage = src.createElement("ImageLabel", {
                                ImageTransparency = 0.3,
                                BorderSizePixel = 0,
                                ScaleType = "Crop",
                                BackgroundTransparency = 1,
                                Image = BedwarsImageId.X,
                                Size = UDim2.fromScale(0.8, 0.8),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                ZIndex = p1.ZIndex
                            })
                        })
                    })
                })
            end

            local t8 = {}

            for v8, v9 in t4 do
                t8[v8] = v9
            end

            t8.PlayerUserId = nil

            return src.createElement(PlayerRender, t8)
        end
    end

    local t9 = {}

    for v10, v11 in t4 do
        t9[v10] = v11
    end

    t9.Thumbnail = p1.PlayerThumbnail

    return src.createElement(PlayerRender, t9)
end

return {
    PlayerRenderFallbackMode = self,
    BWPlayerRender = src2.new(src)(v2)
}
