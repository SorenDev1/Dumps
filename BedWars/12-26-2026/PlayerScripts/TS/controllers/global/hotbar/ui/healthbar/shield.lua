-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local Healthbar = RuntimeLib.import(script, script.Parent, "healthbar").Healthbar
local getShieldColor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-util").getShieldColor
local v1 = Color3.fromRGB(240, 240, 240)

local function v2(p1, p2) -- line: 12
    -- upvalues: WatchCharacter (copy), Maid (copy), src (copy), Players (copy), EntityUtil (copy), Healthbar (copy), getShieldColor (copy)
    local useState, _, useEffect = p2.useState, p2.useMemo, p2.useEffect
    local v3, v4 = useState(0)

    useEffect(function() -- line: 17
        -- upvalues: p1 (copy), v4 (copy), WatchCharacter (copy), Maid (copy), Players (copy), EntityUtil (copy)
        local v5 = EntityUtil:getLocalPlayerEntity()

        if v5 ~= nil then
            v5 = v5:getShield(p1.ShieldType)
        end

        if v5 == nil then
            v5 = 0
        end

        v4(v5)

        local v6 = true
        local v7 = Maid.new()

        v7:GiveTask(WatchCharacter(function(p3, _) -- line: 31
            -- upvalues: v6 (ref), v7 (copy), p1 (copy), v4 (copy), Players (copy), EntityUtil (copy)
            local v8, v9, v10, v11

            if p3 == Players.LocalPlayer then
                v8 = EntityUtil:getLocalPlayerEntity()

                if v8 and v6 then
                    v9 = v4
                    v10 = v8:getShield(p1.ShieldType)

                    if v10 == nil then
                        v10 = 0
                    end

                    v11 = false
                else
                    v11 = true
                end
            else
                v11 = true
            end

            if v11 then
                return
            end

            v9(v10)
            v7:GiveTask(v8:onShieldChanged(p1.ShieldType):Connect(function() -- line: 42
                -- upvalues: v8 (ref), p1 (copy), v4 (copy)
                local v13 = v8

                if v8 ~= nil then
                    v13 = v8:getShield(p1.ShieldType)
                end

                if v13 == nil then
                    v13 = 0
                end

                v4(v13)
            end))
        end))

        return function() -- line: 57
            -- upvalues: v6 (ref), v7 (copy)
            v6 = false
            v7:DoCleaning()
        end
    end, { p1.ShieldType })

    local v14 = EntityUtil:getLocalPlayerEntity()
    local v15 = getShieldColor(p1.ShieldType)
    local v16 = math.max(v3, 0)
    local _UDim2 = UDim2
    local _math = math

    if v14 ~= nil then
        v14 = v14:getMaxHealth()
    end

    if v14 == nil then
        v14 = 100
    end

    local fromScale = _UDim2.fromScale
    local v17 = v16 / (v14 + v16)
    local t1 = {
        Size = fromScale(_math.min(1, v17), 1),
        FillRatio = 1,
        FillColor = v15,
        BackgroundColor = ColorSequence.new(Color3.fromRGB(0, 0, 0)),
        BarTweenSpeed = 0.01
    }

    return src.createElement(Healthbar, t1)
end

return {
    HEALTHBAR_SHIELD_COLOR = v1,
    Shield = src2.new(src)(v2)
}
