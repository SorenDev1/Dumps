-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GatherBotBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "steam-engineer", "gather-bot-constants").GatherBotBalance
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), GatherBotBalance (copy), images (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.667
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 2)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = images.kits.steam_engineer.steam_engineer_resource_icon
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.8)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 0)
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 0.3)
            }),
            src.createElement("TextLabel", {
                Font = "LuckiestGuy",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.7, 0.7),
                Text = tostring(p1.gatherBotBasicAmount) .. "/" .. tostring(GatherBotBalance.GATHER_BOT_MAX_AMOUNT),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3
                })
            }),
            src.createElement("TextLabel", {
                Font = "LuckiestGuy",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.7, 0.7),
                Text = tostring(p1.gatherBotProAmount) .. "/" .. tostring(GatherBotBalance.GATHER_BOT_MAX_AMOUNT),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3
                })
            })
        })
    })
end

return {
    SteamEngineerDisplay = src2.new(src)(v1)
}
