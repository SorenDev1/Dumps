-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local useCardUiTheme = RuntimeLib.import(script, script.Parent, "use-card-ui-theme").useCardUiTheme
local card_target_icon = images.kits.card.card_target_icon

local function v1(_, p2) -- line: 10
    -- upvalues: ColorUtil (copy), src (copy), TweenService (copy), useCardUiTheme (copy), card_target_icon (copy)
    local useEffect = p2.useEffect
    local v2 = useCardUiTheme(p2)
    local v3 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), TweenService (copy)
        local v4 = v3:getValue()

        if not v4 then
            return nil
        end

        local v6 = TweenService:Create(v4, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Rotation = 360
        })

        v6:Play()

        return function() -- line: 27
            -- upvalues: v6 (copy)
            v6:Destroy()
        end
    end, {})

    local t1 = {
        AlwaysOnTop = true,
        Size = UDim2.new(10, 10, 10, 10)
    }
    local t2 = {}
    local v7 = #t2
    local t3 = {
        [src.Ref] = v3,
        Image = card_target_icon
    }

    if v2 ~= nil then
        v2 = v2.artTint
    end

    t3.ImageColor3 = if v2 == nil then ColorUtil.WHITE else v2
    t3.BackgroundTransparency = 1
    t3.Size = UDim2.fromScale(1, 1)
    t3.Visible = true
    t3.ScaleType = Enum.ScaleType.Fit
    t2[v7 + 1] = src.createElement("ImageLabel", t3)

    return src.createElement("BillboardGui", t1, t2)
end

return {
    CardTarget = src2.new(src)(v1)
}
