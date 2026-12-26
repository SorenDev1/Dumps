-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, StringUtil = out.ColorUtil, out.DeviceUtil, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KitShopToolbar = src.Component:extend("KitShopToolbar")

function KitShopToolbar.init(p1, _) -- line: 14
    p1.alive = true
    p1:setState({
        time = p1:getTime()
    })
end

function KitShopToolbar.didMount(p3) -- line: 20
    -- upvalues: RuntimeLib (copy)
    RuntimeLib.Promise.defer(function() -- line: 21
        -- upvalues: p3 (copy)
        while true do
            local v1 = task.wait(0.2)

            if v1 ~= 0 and v1 == v1 then
                v1 = v1 and p3.alive
            end

            if v1 ~= 0 and v1 == v1 and v1 then
                p3:setState({
                    time = p3:getTime()
                })
                continue
            end

            break
        end
    end)
end

function KitShopToolbar.willUnmount(p4) -- line: 36
    p4.alive = false
end

function KitShopToolbar.getTime(_) -- line: 39
    -- upvalues: DeviceUtil (copy), StringUtil (copy), KnitClient (copy), ClanUtil (copy), PlaceUtil (copy)
    local v3 = math.max(0, (if DeviceUtil.isHoarceKat() then os.time() + 604800 elseif PlaceUtil.isLobbyServer() then KnitClient.Controllers.LobbyUpdateCountdownController:getUpdateTime() else ClanUtil.resetTime:getNextWeeklyResetTime()) - os.time())

    return StringUtil.formatCountdownTime(v3, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

function KitShopToolbar.render(p6) -- line: 48
    -- upvalues: ColorUtil (copy), src (copy)
    local v4 = "Next free rotation: <font face=\"Roboto\"><b>" .. p6.state.time .. "</b></font>"

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = p6.props.Size,
        BackgroundColor3 = ColorUtil.hexColor(3092550)
    }, {
        src.createElement("TextLabel", {
            Text = "Kit Shop",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            TextXAlignment = "Left",
            Size = UDim2.fromScale(0.3, 0.5),
            Position = UDim2.fromScale(0.03, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Font = "Roboto",
            TextScaled = true,
            RichText = true,
            TextXAlignment = "Right",
            Text = v4,
            Size = UDim2.fromScale(0.97, 0.4),
            Position = UDim2.fromScale(0.95, 0.5),
            AnchorPoint = Vector2.new(1, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    KitShopToolbar = KitShopToolbar
}
