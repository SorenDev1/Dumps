-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local GoldenGooseConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golden-goose", "golden-goose-constants").GoldenGooseConstants
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), ProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), GoldenGooseConstants (copy), Theme (copy), images (copy)
    local useEffect, useState, useBinding = p2.useEffect, p2.useState, p2.useBinding
    local v3, v4 = useState((math.clamp((p1.despawnTime - Workspace:GetServerTimeNow()) / GoldenGooseConstants.GOLDEN_GOOSE_LIFETIME_SEC, 0, 1)))
    local v5, v6 = useBinding(0)

    local function applyTransparentPercent(p3, p4) -- line: 25
        return p3 + (1 - p3) * p4
    end

    useEffect(function() -- line: 28
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), Maid (copy), RunService (copy), Workspace (copy), GoldenGooseConstants (copy)
        local v7 = Maid.new()

        v7:GiveTask(RunService.Heartbeat:Connect(function() -- line: 30
            -- upvalues: p1 (copy), v4 (copy), v6 (copy), Workspace (copy), GoldenGooseConstants (copy)
            if Workspace.CurrentCamera and p1.billboardAdornee then
                v6((math.clamp((300 - (Workspace.CurrentCamera.CFrame.Position - p1.billboardAdornee.Position).Magnitude) / 300, 0, 0.65)))
            end

            v4((math.clamp((p1.despawnTime - Workspace:GetServerTimeNow()) / GoldenGooseConstants.GOLDEN_GOOSE_LIFETIME_SEC, 0, 1)))
        end))

        return function() -- line: 41
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local gooseHolderTeamId = p1.gooseHolderTeamId
    local v10, t1, v11, t2

    if gooseHolderTeamId ~= "" and gooseHolderTeamId then
        v10 = KnitClient.Controllers.TeamController:getTeamById(p1.gooseHolderTeamId)

        if v10 then
            t1 = {
                name = v10.name,
                color = v10.color
            }
            t2 = t1
            v11 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v11 ~= nil then
                v11 = v11.id
            end

            t1.localTeam = v11 == v10.id
        end
    end

    return src.createElement("BillboardGui", {
        StudsOffsetWorldSpace = Vector3.new(0, 3, 0),
        AlwaysOnTop = true,
        Size = UDim2.new(1, 60, 0.5, 40),
        SizeOffset = Vector2.new(0, 0.7)
    }, {
        src.createElement("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = v5:map(function(p5) -- line: 71
                return 0.3 + 0.7 * p5
            end),
            BackgroundColor3 = Color3.fromRGB(6, 11, 18)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 2
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = images.match_mechanics.golden_goose.golden_goose_world_indicator,
                Size = UDim2.fromScale(1, 2),
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageTransparency = v5:map(function(p6) -- line: 88
                    return 0 + 1 * p6
                end)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.7, 1),
                Position = UDim2.fromScale(0.95, 0.5),
                AnchorPoint = Vector2.new(1, 0.5)
            }, {
                src.createElement("TextLabel", {
                    Text = "Golden Goose",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0.3),
                    Position = UDim2.fromScale(0, 0.05),
                    TextColor3 = Color3.fromRGB(252, 228, 196),
                    FontFace = Font.new("Inter", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Text = if t2 then ColorUtil.richTextColorWrap(t2.color, t2.name) .. " " .. ColorUtil.richTextColorWrap(if t2.localTeam then Theme.mcGreen else Theme.mcRed, t2.localTeam and "(YOU)" or "(ENEMY)") else "Available",
                    Size = UDim2.fromScale(1, 0.25),
                    Position = UDim2.fromScale(0, 0.35),
                    TextColor3 = ColorUtil.hexColor(15461613),
                    FontFace = Font.new("Inter", Enum.FontWeight.SemiBold),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement(ProgressBar, {
                    Progress = v3,
                    Size = UDim2.fromScale(1, 0.1),
                    Position = UDim2.fromScale(0, 0.95),
                    AnchorPoint = Vector2.new(0, 1),
                    BarColor = Color3.fromRGB(237, 253, 255)
                })
            })
        })
    })
end

return {
    GooseWorldIndicatorComponent = src2.new(src)(v1)
}
