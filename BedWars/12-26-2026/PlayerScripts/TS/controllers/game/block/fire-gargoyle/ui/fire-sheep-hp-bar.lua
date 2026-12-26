-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

local function v2(p1, p2) -- line: 10
    -- upvalues: src (copy), TweenService (copy), default (copy), Theme (copy), v1 (copy)
    local useEffect = p2.useEffect
    local v3 = src.createRef()
    local v4 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), TweenService (copy), default (copy), v1 (copy)
        default.Client:WaitFor("FireSheepHpUpdate"):expect():Connect(function(p3) -- line: 16
            -- upvalues: p1 (copy), v3 (copy), v4 (copy), TweenService (copy), v1 (copy)
            if p3.statue ~= p1.statue then
                return nil
            end

            local v5 = v3:getValue()
            local v6 = v4:getValue()

            if not v5 or not v6 then
                return nil
            end

            local v7 = p3.currentHp / p3.maxHp

            v6.Size = UDim2.fromScale(v7, 1)
            TweenService:Create(v5, v1, {
                Size = UDim2.fromScale(v7, 1)
            }):Play()
        end)
    end, {})

    return src.createFragment({
        SheepHpBillboard = src.createElement("BillboardGui", {
            AlwaysOnTop = true,
            StudsOffset = Vector3.new(0, 7, 0),
            MaxDistance = 35,
            Adornee = p1.statue,
            Size = UDim2.fromScale(6.5, 0.5)
        }, {
            InnerBar = src.createElement("Frame", {
                BackgroundTransparency = 0.8,
                BorderSizePixel = 0,
                ZIndex = 8,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }),
            MiddleBar = src.createElement("Frame", {
                [src.Ref] = v3,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BorderSizePixel = 0,
                ZIndex = 9
            }),
            OuterBar = src.createElement("Frame", {
                [src.Ref] = v4,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Theme.mcGreen,
                BorderSizePixel = 0,
                ZIndex = 10
            })
        })
    })
end

return {
    FireSheepHpBar = src2.new(src)(v2)
}
