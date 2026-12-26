-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 12
    -- upvalues: Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), BedwarsImageId (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(UDim2.fromScale(0.5, 0.5))
    local v4, v5 = useState(0)
    local v6, v7 = useState(UDim2.fromScale(0.5, 0.5))
    local v8 = Maid.new()
    local v9

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v8 (copy), v9 (ref), Players (copy), RunService (copy), Workspace (copy)
        v8:GiveTask((RunService.Heartbeat:Connect(function(_) -- line: 21
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (ref), Players (copy), Workspace (copy)
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.Character

                if LocalPlayer ~= nil then
                    LocalPlayer = LocalPlayer.PrimaryPart

                    if LocalPlayer ~= nil then
                        LocalPlayer = LocalPlayer.Position
                    end
                end
            end

            if LocalPlayer then
                v3(v9(LocalPlayer))

                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.CFrame

                    if CurrentCamera ~= nil then
                        CurrentCamera = CurrentCamera.LookVector
                    end
                end

                if CurrentCamera then
                    v5((math.deg((math.atan2(CurrentCamera.X, -CurrentCamera.Z)))))
                end
            end

            if p1.TreasureModel then
                local Position = p1.TreasureModel:GetPivot().Position

                v7(v9(Position))
            end
        end)))

        return function() -- line: 57
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    v9 = function(p4) -- line: 61
        -- upvalues: p1 (copy)
        local v14 = p1.CenterWorldPosition + Vector3.new(-p1.WorldSize.X / 2, 0, -p1.WorldSize.Z / 2)
        local v16 = math.clamp((p4.X - v14.X) / p1.WorldSize.X, 0, 1)
        local v18 = math.clamp((p4.Z - v14.Z) / p1.WorldSize.Z, 0, 1)

        return UDim2.fromScale(v16, v18)
    end

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 0.5,
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Size = UDim2.fromOffset(p1.MinimapWidth, p1.MinimapWidth)
    }
    local t4 = {
        src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 0.5,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        PlayerPositionIndicator = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 155,
            Position = v2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(87, 209, 64),
            Size = UDim2.fromScale(0.2, 0.2)
        }, {
            PlayerPositionIndicatorImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.1,
                ZIndex = 156,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = images.ui.maps.map_zone_marker,
                ImageColor3 = Color3.fromRGB(87, 209, 64),
                Rotation = v4
            })
        })
    }
    local v19 = #t4
    local v20 = p1.TreasureModel ~= nil and src.createFragment({
        TreasureMapIndicator = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 150,
            Position = v6,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(224, 209, 43),
            Size = UDim2.fromScale(0.1, 0.1)
        }, {
            TreasurePositionIndicatorImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.1,
                ZIndex = 151,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.X,
                ImageColor3 = Color3.fromRGB(255, 0, 0)
            })
        })
    })

    if v20 then
        t4[v19 + 1] = v20
    end

    t2.Background = src.createElement("Frame", t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    Summer2025TreasureMapGUI = src2.new(src)(v1)
}
