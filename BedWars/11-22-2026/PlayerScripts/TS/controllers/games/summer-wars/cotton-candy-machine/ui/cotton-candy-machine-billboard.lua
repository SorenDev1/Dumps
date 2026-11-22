-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local CottonCandyMachineConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "cotton-candy-machine", "cotton-candy-machine-config").CottonCandyMachineConfig

local function v1(p1, p2) -- line: 9
    -- upvalues: src (copy), TweenService (copy), Workspace (copy), CottonCandyMachineConfig (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 12
        -- upvalues: p1 (copy), v2 (copy), TweenService (copy), Workspace (copy), CottonCandyMachineConfig (copy)
        local v3

        local function v4() -- line: 14
            -- upvalues: v3 (ref), p1 (copy), v2 (copy), TweenService (copy), Workspace (copy), CottonCandyMachineConfig (copy)
            local v5 = v2:getValue()

            if not v5 then
                return nil
            end

            local v6 = v3

            if v6 ~= nil then
                v6:Cancel()
            end

            local Attribute = p1.cottonCandyMachine:GetAttribute(CottonCandyMachineConfig.BLOCK_GIVE_NEXT_TIME_ATTRIBUTE)

            if Attribute == nil then
                v5.Size = UDim2.fromScale(0, 1)

                return nil
            end

            local v8 = math.max(0, Attribute - Workspace:GetServerTimeNow())
            local v10 = math.clamp(1 - v8 / CottonCandyMachineConfig.BLOCK_GIVE_INTERVAL, 0, 1)

            v5.Size = UDim2.fromScale(v10, 1)

            if v8 <= 0 then
                return nil
            end

            v3 = TweenService:Create(v5, TweenInfo.new(v8, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(1, 1)
            })
            v3:Play()
        end

        v4()

        local connection = p1.cottonCandyMachine:GetAttributeChangedSignal(CottonCandyMachineConfig.BLOCK_GIVE_NEXT_TIME_ATTRIBUTE):Connect(v4)

        return function() -- line: 41
            -- upvalues: v3 (ref), connection (copy)
            local v11 = v3

            if v11 ~= nil then
                v11:Cancel()
            end

            connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        CottonCandyMachineBillboard = src.createElement("BillboardGui", {
            AlwaysOnTop = true,
            MaxDistance = 35,
            StudsOffset = Vector3.new(0, 5, 0),
            Adornee = p1.cottonCandyMachine,
            Size = UDim2.fromScale(5, 1)
        }, {
            Container = src.createElement("Frame", {
                BackgroundTransparency = 0.15,
                BorderSizePixel = 0,
                BackgroundColor3 = Color3.fromRGB(36, 24, 38),
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("UIStroke", {
                    Thickness = 1.5,
                    Transparency = 0.15,
                    Color = Color3.fromRGB(255, 208, 84)
                }),
                Title = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextScaled = true,
                    Font = Enum.Font.RobotoMono,
                    Size = UDim2.fromScale(1, 0.48),
                    Text = "<b>x" .. tostring(CottonCandyMachineConfig.BLOCK_GIVE_AMOUNT) .. "</b> blocks",
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                }, {
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.08, 0),
                        PaddingRight = UDim.new(0.08, 0)
                    })
                }),
                BarBackground = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0),
                    BackgroundColor3 = Color3.fromRGB(64, 47, 67),
                    Position = UDim2.fromScale(0.5, 0.56),
                    Size = UDim2.fromScale(0.84, 0.26)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 4)
                    }),
                    BarFill = src.createElement("Frame", {
                        BackgroundColor3 = Color3.fromRGB(255, 126, 205),
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0, 1),
                        [src.Ref] = v2
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0, 4)
                        })
                    })
                })
            })
        })
    })
end

return {
    CottonCandyMachineBillboard = src2.new(src)(v1)
}
