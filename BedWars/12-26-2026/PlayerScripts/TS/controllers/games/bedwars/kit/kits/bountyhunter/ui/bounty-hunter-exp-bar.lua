-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BountyHunterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "bountyhunter", "bounty-hunter-util").BountyHunterUtil

local function v1(_, p2) -- line: 9
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), BountyHunterUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local BountyHunterExp = Players.LocalPlayer:GetAttribute("BountyHunterExp")

    if BountyHunterExp == nil then
        BountyHunterExp = 0
    end

    local v2, v3 = useState(BountyHunterExp)
    local v4, v5 = useState(BountyHunterUtil.getRequirementToNextLevel(Players.LocalPlayer))
    local v6, v7 = useState(0.01)
    local v8, v9 = useState(BountyHunterUtil.getBountyHunterLevel(Players.LocalPlayer) + 1)
    local v10 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy), v5 (copy), v9 (copy), Maid (copy), Players (copy), BountyHunterUtil (copy)
        local v11 = Maid.new()

        v11:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BountyHunterExp"):Connect(function() -- line: 23
            -- upvalues: v3 (copy), v5 (copy), Players (copy), BountyHunterUtil (copy)
            local BountyHunterExp = Players.LocalPlayer:GetAttribute("BountyHunterExp")

            if BountyHunterExp == nil then
                BountyHunterExp = 0
            end

            v5((BountyHunterUtil.getRequirementToNextLevel(Players.LocalPlayer)))
            v3(BountyHunterExp)
        end))
        v11:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BountyHunterLevel"):Connect(function() -- line: 33
            -- upvalues: v9 (copy), Players (copy), BountyHunterUtil (copy)
            v9(BountyHunterUtil.getBountyHunterLevel(Players.LocalPlayer) + 1)
        end))

        return function() -- line: 37
            -- upvalues: v11 (copy)
            return v11:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 41
        -- upvalues: v2 (copy), v7 (copy), Players (copy), BountyHunterUtil (copy)
        local v14 = BountyHunterUtil.getRequirementToNextLevel(Players.LocalPlayer)

        if BountyHunterUtil.getBountyHunterLevel(Players.LocalPlayer) >= #BountyHunterUtil.UPGRADE_REQUIREMENT then
            v7(1)
        else
            print(v2 / v14)
            v7(v2 / v14)
        end
    end, { v2, v8 })

    local t1 = {}
    local n1 = 1
    local v15 = false

    while true do
        if v15 then
            n1 += 1
        else
            v15 = true
        end

        if n1 < v4 then
            table.insert(t1, (src.createFragment({
                ["Divider_" .. tostring(n1)] = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    AnchorPoint = Vector2.new(0.5, 0.1),
                    Position = UDim2.new(n1 / v4, 0, 0, 0),
                    Size = UDim2.new(0, 3, 0.9, 0),
                    BackgroundColor3 = Color3.fromRGB(84, 84, 84)
                })
            })))
            continue
        end

        break
    end

    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("TextLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            TextScaled = true,
            Font = "LuckiestGuy",
            ZIndex = 11,
            Text = if v8 >= 5 then "Maxed" else "Lv " .. tostring(v8),
            Size = UDim2.fromScale(0.3, 0.9),
            Position = UDim2.fromScale(0.5, -0.8),
            AnchorPoint = Vector2.new(0.5, 0.35),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local v18 = #t4

    for v19, v20 in t1 do
        t4[v18 + v19] = v20
    end

    t4[#t4 + 1] = src.createElement(ProgressBar, {
        LayoutOrder = 1,
        AcceptZero = true,
        Progress = v6,
        BarRef = v10,
        BarColor = Color3.fromRGB(250, 255, 0),
        Size = UDim2.fromScale(1, 1),
        ChangingBarColor = {
            MinBarColor = Color3.fromRGB(250, 255, 0),
            MaxBarColor = Color3.fromRGB(255, 61, 61)
        }
    })

    return src.createElement("Frame", t2, t4)
end

return {
    BountyExpBar = src2.new(src)(v1)
}
