-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local FalconHealthbar = src.Component:extend("FalconHealthbar")

function FalconHealthbar.init(p1, _) -- line: 15
    -- upvalues: Maid (copy), src (copy)
    p1.progressFrame = src.createRef()
    p1.maid = Maid.new()
    p1.characterMaid = Maid.new()
    p1:setState({
        health = 100
    })
end

function FalconHealthbar.didMount(p3) -- line: 23
    p3:hookCharacter(p3.props.instance)
end

function FalconHealthbar.hookCharacter(p4, p5) -- line: 36
    -- upvalues: TweenService (copy)
    if not p5 then
        return nil
    end

    p4.maid:DoCleaning()

    local Health = p5:GetAttribute("Health")
    local MaxHealth = p5:GetAttribute("MaxHealth")

    local function v1(p6, p7) -- line: 43
        -- upvalues: p4 (copy), Health (ref), MaxHealth (ref), TweenService (copy)
        p4:setState({
            health = math.max(0, p6)
        })

        local v3 = math.clamp(p6 / p7, 0, 1)

        TweenService:Create(p4.progressFrame:getValue(), TweenInfo.new(0.3), {
            Size = UDim2.fromScale(v3, 1)
        }):Play()
        Health = p6
        MaxHealth = p7
    end

    local v4 = Health

    if v4 == nil then
        v4 = 1
    end

    local v5 = MaxHealth

    if v5 == nil then
        v5 = 1
    end

    v1(v4, v5)
    p4.maid:GiveTask(p5:GetAttributeChangedSignal("Health"):Connect(function() -- line: 63
        -- upvalues: p5 (copy), MaxHealth (ref), v1 (copy)
        v1(p5:GetAttribute("Health"), MaxHealth)
    end))
    p4.maid:GiveTask(p5:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 66
        -- upvalues: p5 (copy), Health (ref), v1 (copy)
        v1(Health, p5:GetAttribute("MaxHealth"))
    end))
end

function FalconHealthbar.render(p8) -- line: 70
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v6 = EntityUtil:getLocalPlayerEntity()
    local _ = p8.state.health

    if v6 ~= nil then
        v6:getMaxHealth()
    end

    local v7 = Color3.fromHex("#EC8D2F")

    if v6 ~= nil then
        v6 = v6:getInstance()
    end

    if v6 and StatusEffectUtil:isActive(v6, StatusEffectType.DECAY) then
        v7 = ColorUtil.hexColor(13970113)
    end

    return src.createFragment({
        FalconHealthbarContainer = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.6, 0.18),
            Position = UDim2.fromScale(0.5, -0.45),
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = ColorUtil.hexColor(2700097)
        }, {
            FalconHealthbarProgressWrapper = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("Frame", {
                    [src.Ref] = p8.progressFrame,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v7,
                    BorderSizePixel = 0,
                    LayoutOrder = 0
                })
            })
        })
    })
end

function FalconHealthbar.willUnmount(p9) -- line: 114
    p9.characterMaid:DoCleaning()
    p9.maid:DoCleaning()
end

return {
    FalconHealthbar = FalconHealthbar
}
