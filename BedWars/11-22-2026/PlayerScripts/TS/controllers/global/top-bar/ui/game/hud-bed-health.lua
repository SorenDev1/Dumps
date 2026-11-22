-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager = out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 21
    -- upvalues: DeviceUtil (copy), AudioManager (copy), src (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), BedPlatingUtil (copy), BedwarsImageId (copy), GamePlayerUtil (copy), GameSound (copy), TopBarCard (copy), TopBarTheme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    src.createRef()

    local v3 = src.createRef()
    local v4 = p1.BedStatus == BedPlatingUtil.BedStatus.BED_BROKEN
    local v5 = p1.BedStatus == BedPlatingUtil.BedStatus.BED_PLATING_ACTIVE
    local v6 = if v4 then 0 else p1.BedHealth / p1.MaxBedHealth
    local v8 = math.floor(v6 * 100)
    local _ = p1.PlatingHealth / p1.MaxPlatingHealth
    local v9 = if v6 <= 0.5 then Color3.fromRGB(255, 30, 30):Lerp(Color3.fromRGB(255, 255, 30), v6 * 2) else Color3.fromRGB(255, 255, 30):Lerp(Color3.fromRGB(30, 255, 30), v6 * 2)

    useEffect(function() -- line: 34
        -- upvalues: v3 (copy), DeviceUtil (copy), AudioManager (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), GamePlayerUtil (copy), GameSound (copy)
        local v10 = TweenService:Create(v3:getValue(), TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 16.8, 0, 16.8)
        })
        local v11 = TweenService:Create(v3:getValue(), TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 21, 0, 21)
        })

        if not DeviceUtil.isHoarceKat() then
            ClientSyncEvents.BedDamaged:connect(function(p3) -- line: 42
                -- upvalues: v10 (copy), v11 (copy), AudioManager (copy), Players (copy), GamePlayerUtil (copy), GameSound (copy)
                local v12 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

                if p3.teamId ~= v12 or p3.platingDamaged then
                    return
                end

                v10:Cancel()
                v11:Cancel()
                v10:Play()
                v10.Completed:Once(function() -- line: 49
                    -- upvalues: v11 (copy)
                    v11:Play()
                end)
                AudioManager:playAudio(GameSound.BED_DAMAGED_ALERT)
                AudioManager:playAudio(GameSound.BED_DAMAGED_ALERT_OVERLAY)
            end)
        end
    end, {})

    return src.createElement(TopBarCard, {
        [src.Ref] = v2,
        Visible = not v4,
        Inline = p1.Inline
    }, {
        src.createElement("ImageLabel", {
            [src.Ref] = v3,
            Image = if v5 then BedwarsImageId.BED_PLATING_ACTIVE_ICON else BedwarsImageId.BED_ALIVE_ICON,
            Size = UDim2.new(0, 21, 0, 21),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            BackgroundTransparency = 1,
            BorderSizePixel = 0
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            Text = tostring(v8) .. "%",
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = TopBarTheme.fontFace,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = v9
        })
    })
end

local v13 = src2.new(src)(v1)

return {
    HudBedHealth = src3.connect(function(p4, p5) -- line: 86
        -- upvalues: DeviceUtil (copy), Players (copy), getItemMeta (copy), ItemType (copy), GamePlayerUtil (copy)
        local v14

        if DeviceUtil.isHoarceKat() then
            v14 = "1"
        else
            v14 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

            if v14 == nil then
                v14 = ""
            end
        end

        local v15 = p4.Bedwars.bedHealth[v14]
        local v16 = p4.Bedwars.bedPlatingHealth[v14]
        local v17 = p4.Bedwars.teamBedStatus[v14]
        local t3 = {}

        for v18, v19 in p5 do
            t3[v18] = v19
        end

        t3.BedStatus = v17

        local v20 = if v15 == nil then v15 else v15.maxHealth

        if v20 ~= nil then
            t3.MaxBedHealth = v20
        else
            local block = getItemMeta(ItemType.BED).block

            if block ~= nil then
                block = block.health
            end

            t3.MaxBedHealth = if block == nil then 24 else block
        end

        if v15 ~= nil then
            v15 = v15.health
        end

        if v15 ~= nil then
            t3.BedHealth = v15
        else
            local block = getItemMeta(ItemType.BED).block

            if block ~= nil then
                block = block.health
            end

            t3.BedHealth = if block == nil then 24 else block
        end

        local v21 = if v16 == nil then v16 else v16.maxHealth

        t3.MaxPlatingHealth = if v21 == nil then 0 else v21

        if v16 ~= nil then
            v16 = v16.health
        end

        t3.PlatingHealth = if v16 == nil then 0 else v16

        return t3
    end)(v13)
}
