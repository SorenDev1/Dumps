-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local shop_disruption_header_border = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images").ui.shop.shop_disruption_header_border
local ShopDisruptionTop = src.Component:extend("ShopDisruptionTop")

function ShopDisruptionTop.init(p1) -- line: 18
    -- upvalues: src (copy)
    p1.disruptionHeader = src.createRef()
end

function ShopDisruptionTop.didMount(p2) -- line: 21
    -- upvalues: TweenService (copy)
    local v1 = p2.disruptionHeader:getValue()

    if v1 then
        TweenService:Create(v1, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Size = UDim2.fromScale(1, 0.55)
        }):Play()
    end
end

function ShopDisruptionTop.render(p3) -- line: 29
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), shop_disruption_header_border (copy)
    local v2 = not DeviceUtil.isHoarceKat()

    if v2 then
        local DisruptionPriceIncrease = Players.LocalPlayer:GetAttribute("DisruptionPriceIncrease")

        if DisruptionPriceIncrease == 0 then
            DisruptionPriceIncrease = false
        elseif DisruptionPriceIncrease ~= DisruptionPriceIncrease or DisruptionPriceIncrease == "" then
            DisruptionPriceIncrease = false
        end

        v2 = not DisruptionPriceIncrease
    end

    if v2 then
        return nil
    end

    local v3

    if DeviceUtil.isHoarceKat() then
        v3 = "blue"
    else
        v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.name
        end
    end

    local t1 = {}

    if not DeviceUtil.isHoarceKat() then
        for _, player in Players:GetPlayers() do
            local DisruptorActivation = player:GetAttribute("DisruptorActivation")

            if DisruptorActivation ~= 0 and DisruptorActivation == DisruptorActivation and DisruptorActivation ~= "" then
                DisruptorActivation = DisruptorActivation and player:GetAttribute("DisruptorTarget") == v3
            end

            if DisruptorActivation ~= 0 and DisruptorActivation == DisruptorActivation and DisruptorActivation ~= "" and DisruptorActivation then
                table.insert(t1, player)
            end

            if #t1 >= 3 then
                break
            end
        end
    end

    local t2 = {
        Size = p3.props.Size
    }
    local t3 = {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = shop_disruption_header_border
        })
    }
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 4,
        Size = UDim2.fromScale(1, 1),
        BorderMode = Enum.BorderMode.Inset
    }
    local t5 = {
        src.createElement("TextLabel", {
            Text = "<b>▲ YOUR SHOP IS BEING DISRUPTED ▲</b>",
            [src.Ref] = p3.disruptionHeader,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.25),
            Size = UDim2.fromScale(1, 0.5),
            TextScaled = true,
            RichText = true,
            Font = Enum.Font.RobotoMono,
            TextColor3 = ColorUtil.hexColor(15423319),
            BackgroundTransparency = 1
        })
    }
    local v4 = #t5
    local t6 = {}
    local v6 = table.create(#t1)

    for v7, v8 in t1 do
        local _ = v7 - 1

        v6[v7] = p3:getNameString(v8)
    end

    t6.Text = "Eliminate <b>" .. table.concat(v6, ", ") .. "</b> to restore prices."
    t6.AnchorPoint = Vector2.new(0.5, 0.5)
    t6.Position = UDim2.fromScale(0.5, 0.75)
    t6.Size = UDim2.fromScale(1, 0.5)
    t6.TextScaled = true
    t6.RichText = true
    t6.Font = Enum.Font.RobotoMono
    t6.TextColor3 = ColorUtil.hexColor(15423319)
    t6.BackgroundTransparency = 1
    t6.AutoLocalize = false
    t5[v4 + 1] = src.createElement("TextLabel", t6)
    t3.DisruptionHeader = src.createElement("Frame", t4, t5)

    return src.createElement(Empty, t2, t3)
end

function ShopDisruptionTop.getNameString(_, p5) -- line: 121
    -- upvalues: GamePlayerUtil (copy)
    return "<font color=\"rgb(" .. tostring((math.round(p5.TeamColor.r * 255))) .. "," .. tostring((math.round(p5.TeamColor.g * 255))) .. "," .. tostring((math.round(p5.TeamColor.b * 255))) .. ")\">■</font> " .. GamePlayerUtil.getGamePlayer(p5):getDisplayName()
end

return {
    ShopDisruptionTop = ShopDisruptionTop
}
