-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), Workspace (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect

    local function getRemainingTime() -- line: 10
        -- upvalues: p1 (copy), Workspace (copy)
        return (math.floor(p1.closeTime - Workspace:GetServerTimeNow()))
    end

    local v4, v5 = useState((math.floor(p1.closeTime - Workspace:GetServerTimeNow())))

    useEffect(function() -- line: 14
        -- upvalues: p1 (copy), v5 (copy), Workspace (copy)
        local v6 = true

        task.spawn(function() -- line: 16
            -- upvalues: v6 (ref), p1 (copy), v5 (copy), Workspace (copy)
            while true do
                local v7 = task.wait(1)

                if v7 ~= 0 and v7 == v7 then
                    v7 = v7 and v6
                end

                if v7 ~= 0 and v7 == v7 and v7 then
                    v5((math.floor(p1.closeTime - Workspace:GetServerTimeNow())))
                    continue
                end

                break
            end
        end)

        return function() -- line: 28
            -- upvalues: v6 (ref)
            v6 = false
        end
    end, {})

    return src.createFragment({
        VoidPortalTag = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 4, 0),
            AlwaysOnTop = true,
            MaxDistance = 150,
            ResetOnSpawn = false,
            AutoLocalize = false,
            Size = UDim2.fromScale(6, 1)
        }, {
            TagContainer = src.createElement("Frame", {
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.75, 0.75),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.01, 0)
                }),
                Stroke = src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }),
                Tag = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    RichText = true,
                    AutoLocalize = false,
                    TextYAlignment = "Center",
                    LayoutOrder = 2,
                    Text = p1.getTag(v4),
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = Theme.mcPink,
                    Font = Enum.Font.ArialBold
                })
            })
        })
    })
end

return {
    VoidPortalTag = src2.new(src)(v1)
}
